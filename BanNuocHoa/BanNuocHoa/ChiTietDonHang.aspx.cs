using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace BanNuocHoa
{
    public partial class ChiTietDonHang : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["QLNuocHoa"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["MaKhachHang"] == null && (Session["VaiTro"] == null || Session["VaiTro"].ToString() != "Admin"))
            {
                Response.Redirect("DangNhap.aspx");
                return;
            }

            string maDH = Request.QueryString["MaDH"];
            if (string.IsNullOrEmpty(maDH))
            {
                Response.Redirect("DonHangCuaToi.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadChiTietDonHang(maDH);
            }
        }

        private void LoadChiTietDonHang(string maDH)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                // 1. LẤY THÔNG TIN ĐƠN HÀNG
                string sqlDonHang = "SELECT * FROM DonHang WHERE MaDonHang = @MaDH";
                SqlCommand cmdDH = new SqlCommand(sqlDonHang, conn);
                cmdDH.Parameters.AddWithValue("@MaDH", maDH);

                SqlDataReader r = cmdDH.ExecuteReader();
                if (!r.Read())
                {
                    r.Close();
                    Response.Redirect("DonHangCuaToi.aspx");
                    return;
                }

                // Kiểm tra quyền sở hữu đơn hàng (Nếu không phải admin thì phải là khách hàng của đơn đó)
                string maKHTrongDon = r["MaKhachHang"].ToString();
                string vaiTro = Session["VaiTro"] != null ? Session["VaiTro"].ToString() : "";
                string maKHHienTai = Session["MaKhachHang"] != null ? Session["MaKhachHang"].ToString() : "";

                if (vaiTro != "Admin" && maKHTrongDon != maKHHienTai)
                {
                    r.Close();
                    Response.Redirect("DonHangCuaToi.aspx");
                    return;
                }

                DateTime ngayDat = Convert.ToDateTime(r["NgayDatHang"]);
                string status = r["TrangThaiDonHang"].ToString();
                decimal tongTien = Convert.ToDecimal(r["TongTien"]);
                string pttt = r["PhuongThucThanhToan"].ToString();

                lblMaDonHangTop.Text = maDH;
                lblMaDonHang.Text = maDH;
                lblNgayDat.Text = ngayDat.ToString("dd/MM/yyyy HH:mm");
                lblNgayDatHero.Text = ngayDat.ToString("dd/MM/yyyy HH:mm");
                lblTenNguoiNhan.Text = r["TenNguoiNhan"].ToString();
                lblSoDienThoai.Text = r["SoDienThoai"].ToString();
                lblDiaChiGiao.Text = r["DiaChiGiaoHang"].ToString();

                string ghiChu = r["GhiChu"] != DBNull.Value ? r["GhiChu"].ToString() : "";
                lblGhiChu.Text = string.IsNullOrEmpty(ghiChu) ? "Không có ghi chú thêm" : ghiChu;

                lblPhuongThuc.Text = (pttt == "COD") ? "Thanh toán khi nhận hàng (COD)" : 
                                    (pttt == "ChuyenKhoan" ? "Chuyển khoản ngân hàng" : pttt);

                lblTamTinh.Text = tongTien.ToString("N0");
                lblTongThanhToan.Text = tongTien.ToString("N0");

                r.Close();

                // 2. GIAO DIỆN HERO BANNER THEO TRẠNG THÁI
                btnHuyDon.Visible = (status == "Chờ xác nhận");

                if (status == "Chờ xác nhận")
                {
                    pnlStatusHero.CssClass = "status-hero-card hero-cho-xac-nhan";
                    litStatusIcon.Text = "<i class='bi bi-hourglass-split'></i>";
                    lblStatusTitle.Text = "ĐƠN HÀNG ĐANG CHỜ XÁC NHẬN";
                    lblStatusDesc.Text = "Đơn hàng đã được ghi nhận vào hệ thống và đang chờ showroom Haute Parfumerie kiểm tra, chuẩn bị xuất kho.";
                }
                else if (status == "Đang xử lý")
                {
                    pnlStatusHero.CssClass = "status-hero-card hero-dang-xu-ly";
                    litStatusIcon.Text = "<i class='bi bi-box-seam'></i>";
                    lblStatusTitle.Text = "ĐƠN HÀNG ĐANG ĐƯỢC ĐÓNG GÓI";
                    lblStatusDesc.Text = "Showroom đang tiến hành kiểm tra mã vạch seal và đóng gói hộp quà nước hoa cẩn thận.";
                }
                else if (status == "Đang giao")
                {
                    pnlStatusHero.CssClass = "status-hero-card hero-dang-giao";
                    litStatusIcon.Text = "<i class='bi bi-truck'></i>";
                    lblStatusTitle.Text = "ĐƠN HÀNG ĐANG ĐƯỢC GIAO HỎA TỐC";
                    lblStatusDesc.Text = "Bưu tá chuyên trách đang chuyển phát đơn hàng tới địa chỉ của bạn. Quý khách vui lòng để ý điện thoại.";
                }
                else if (status == "Đã giao")
                {
                    pnlStatusHero.CssClass = "status-hero-card hero-da-giao";
                    litStatusIcon.Text = "<i class='bi bi-check-circle-fill'></i>";
                    lblStatusTitle.Text = "GIAO HÀNG THÀNH CÔNG";
                    lblStatusDesc.Text = "Kiện hàng đã được giao hoàn tất. Cảm ơn quý khách đã tin tưởng trải nghiệm mùi hương tại Haute Parfumerie!";
                }
                else if (status == "Đã hủy")
                {
                    pnlStatusHero.CssClass = "status-hero-card hero-da-huy";
                    litStatusIcon.Text = "<i class='bi bi-x-circle'></i>";
                    lblStatusTitle.Text = "ĐƠN HÀNG ĐÃ BỊ HỦY";
                    lblStatusDesc.Text = "Đơn hàng này đã được hủy bỏ và toàn bộ số lượng sản phẩm đã được hoàn trả lại kho hàng.";
                }

                // 3. LẤY CHI TIẾT CÁC SẢN PHẨM TRONG ĐƠN
                string sqlChiTiet = @"
                    SELECT 
                        ct.MaSanPham,
                        ct.SoLuong,
                        ct.DonGia,
                        (ct.SoLuong * ct.DonGia) AS ThanhTien,
                        sp.TenSanPham,
                        sp.ThuongHieu,
                        sp.HinhAnh,
                        sp.DungTich,
                        sp.NongDo,
                        sp.GioiTinh
                    FROM ChiTietDonHang ct
                    LEFT JOIN SanPham sp ON ct.MaSanPham = sp.MaSanPham
                    WHERE ct.MaDonHang = @MaDH
                    ORDER BY ct.MaSanPham ASC";

                SqlCommand cmdCT = new SqlCommand(sqlChiTiet, conn);
                cmdCT.Parameters.AddWithValue("@MaDH", maDH);

                SqlDataAdapter da = new SqlDataAdapter(cmdCT);
                DataTable dt = new DataTable();
                da.Fill(dt);

                lblSoLoaiSP.Text = dt.Rows.Count.ToString();

                int tongChai = 0;
                foreach (DataRow row in dt.Rows)
                {
                    tongChai += Convert.ToInt32(row["SoLuong"]);
                }
                lblTongSoLuong.Text = tongChai.ToString();

                rptChiTietSanPham.DataSource = dt;
                rptChiTietSanPham.DataBind();
            }
        }

        protected void btnHuyDon_Click(object sender, EventArgs e)
        {
            string maDH = Request.QueryString["MaDH"];
            if (string.IsNullOrEmpty(maDH)) return;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                SqlTransaction trans = conn.BeginTransaction();

                try
                {
                    // 1. Kiểm tra trạng thái đơn
                    string sqlCheck = "SELECT TrangThaiDonHang FROM DonHang WHERE MaDonHang = @MaDH";
                    SqlCommand cmdCheck = new SqlCommand(sqlCheck, conn, trans);
                    cmdCheck.Parameters.AddWithValue("@MaDH", maDH);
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
                    cmdHuy.Parameters.AddWithValue("@MaDH", maDH);
                    cmdHuy.ExecuteNonQuery();

                    // 3. Hoàn lại số lượng tồn kho cho bảng SanPham
                    string sqlHoanTon = @"UPDATE sp
                                          SET sp.SoLuongTon = sp.SoLuongTon + ct.SoLuong
                                          FROM SanPham sp
                                          INNER JOIN ChiTietDonHang ct ON sp.MaSanPham = ct.MaSanPham
                                          WHERE ct.MaDonHang = @MaDH";
                    SqlCommand cmdHoanTon = new SqlCommand(sqlHoanTon, conn, trans);
                    cmdHoanTon.Parameters.AddWithValue("@MaDH", maDH);
                    cmdHoanTon.ExecuteNonQuery();

                    trans.Commit();
                    lblThongBao.CssClass = "lbl-success";
                    lblThongBao.Text = "Đã hủy đơn hàng #" + maDH + " thành công và hoàn trả số lượng tồn kho!";
                    LoadChiTietDonHang(maDH);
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
