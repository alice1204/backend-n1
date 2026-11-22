using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace BanNuocHoa
{
    public partial class DonHangCuaToi : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["QLNuocHoa"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["MaKhachHang"] == null)
            {
                Response.Redirect("DangNhap.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadDanhSachDon();
            }
        }

        public string GetStatusClass(string status)
        {
            if (status == "Chờ xác nhận") return "status-cho-xac-nhan";
            if (status == "Đang xử lý") return "status-dang-xu-ly";
            if (status == "Đang giao") return "status-dang-giao";
            if (status == "Đã giao") return "status-da-giao";
            if (status == "Đã hủy") return "status-da-huy";
            return "status-cho-xac-nhan";
        }

        public string GetStatusIcon(string status)
        {
            if (status == "Chờ xác nhận") return "<i class='bi bi-hourglass-split'></i>";
            if (status == "Đang xử lý") return "<i class='bi bi-box-seam'></i>";
            if (status == "Đang giao") return "<i class='bi bi-truck'></i>";
            if (status == "Đã giao") return "<i class='bi bi-check-circle-fill'></i>";
            if (status == "Đã hủy") return "<i class='bi bi-x-circle'></i>";
            return "<i class='bi bi-info-circle'></i>";
        }

        private void LoadDanhSachDon()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"
                    SELECT 
                        d.MaDonHang,
                        d.NgayDatHang,
                        d.TenNguoiNhan,
                        d.SoDienThoai,
                        d.DiaChiGiaoHang,
                        d.TongTien,
                        d.PhuongThucThanhToan,
                        d.TrangThaiDonHang,
                        d.GhiChu,
                        (SELECT COUNT(*) FROM ChiTietDonHang ct WHERE ct.MaDonHang = d.MaDonHang) AS TongSoLoaiSP,
                        (SELECT ISNULL(SUM(ct.SoLuong), 0) FROM ChiTietDonHang ct WHERE ct.MaDonHang = d.MaDonHang) AS TongSoLuongChai,
                        firstSp.MaSanPham AS FirstMaSP,
                        firstSp.TenSanPham AS FirstTenSP,
                        firstSp.ThuongHieu AS FirstThuongHieu,
                        firstSp.HinhAnh AS FirstHinhAnh,
                        firstSp.DungTich AS FirstDungTich,
                        firstSp.NongDo AS FirstNongDo,
                        firstCt.SoLuong AS FirstSoLuong,
                        firstCt.DonGia AS FirstDonGia
                    FROM DonHang d
                    OUTER APPLY (
                        SELECT TOP 1 ct.MaSanPham, ct.SoLuong, ct.DonGia
                        FROM ChiTietDonHang ct
                        WHERE ct.MaDonHang = d.MaDonHang
                        ORDER BY ct.MaSanPham ASC
                    ) firstCt
                    LEFT JOIN SanPham firstSp ON firstCt.MaSanPham = firstSp.MaSanPham
                    WHERE d.MaKhachHang = @MaKH
                    ORDER BY d.NgayDatHang DESC";

                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@MaKH", Session["MaKhachHang"].ToString());

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                if (dt.Rows.Count == 0)
                {
                    pnlEmpty.Visible = true;
                    rptDonHang.Visible = false;
                }
                else
                {
                    pnlEmpty.Visible = false;
                    rptDonHang.Visible = true;
                    rptDonHang.DataSource = dt;
                    rptDonHang.DataBind();
                }
            }
        }

        protected void rptDonHang_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "HuyDon")
            {
                int maDonHang = Convert.ToInt32(e.CommandArgument);

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    SqlTransaction trans = conn.BeginTransaction();

                    try
                    {
                        // 1. Kiểm tra trạng thái đơn
                        string sqlCheck = "SELECT TrangThaiDonHang FROM DonHang WHERE MaDonHang = @MaDH AND MaKhachHang = @MaKH";
                        SqlCommand cmdCheck = new SqlCommand(sqlCheck, conn, trans);
                        cmdCheck.Parameters.AddWithValue("@MaDH", maDonHang);
                        cmdCheck.Parameters.AddWithValue("@MaKH", Session["MaKhachHang"].ToString());
                        string status = cmdCheck.ExecuteScalar()?.ToString();

                        if (status != "Chờ xác nhận")
                        {
                            lblThongBao.CssClass = "lbl-error";
                            lblThongBao.Text = "Chỉ có thể hủy đơn hàng khi ở trạng thái 'Chờ xác nhận'!";
                            trans.Rollback();
                            return;
                        }

                        // 2. Cập nhật trạng thái đơn thành 'Đã hủy'
                        string sqlHuy = "UPDATE DonHang SET TrangThaiDonHang = N'Đã hủy' WHERE MaDonHang = @MaDH";
                        SqlCommand cmdHuy = new SqlCommand(sqlHuy, conn, trans);
                        cmdHuy.Parameters.AddWithValue("@MaDH", maDonHang);
                        cmdHuy.ExecuteNonQuery();

                        // 3. Hoàn lại số lượng tồn kho cho bảng SanPham
                        string sqlHoanTon = @"UPDATE sp
                                              SET sp.SoLuongTon = sp.SoLuongTon + ct.SoLuong
                                              FROM SanPham sp
                                              INNER JOIN ChiTietDonHang ct ON sp.MaSanPham = ct.MaSanPham
                                              WHERE ct.MaDonHang = @MaDH";
                        SqlCommand cmdHoanTon = new SqlCommand(sqlHoanTon, conn, trans);
                        cmdHoanTon.Parameters.AddWithValue("@MaDH", maDonHang);
                        cmdHoanTon.ExecuteNonQuery();

                        trans.Commit();
                        lblThongBao.CssClass = "lbl-success";
                        lblThongBao.Text = "Đã hủy đơn hàng #" + maDonHang + " thành công và hoàn trả số lượng tồn kho!";
                        LoadDanhSachDon();
                    }
                    catch (Exception ex)
                    {
                        trans.Rollback();
                        lblThongBao.CssClass = "lbl-error";
                        lblThongBao.Text = "Lỗi khi hủy đơn hàng: " + ex.Message;
                    }
                }
            }
        }
    }
}
