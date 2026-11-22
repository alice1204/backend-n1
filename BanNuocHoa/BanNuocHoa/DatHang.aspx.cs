using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using Newtonsoft.Json;

namespace BanNuocHoa
{
    public class CartItem
    {
        public int id { get; set; }
        public string name { get; set; }
        public string brand { get; set; }
        public decimal price { get; set; }
        public string img { get; set; }
        public int qty { get; set; }
    }

    public partial class DatHang : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["QLNuocHoa"].ConnectionString;
        static decimal donGiaSP = 0;
        static int tonKhoHienTai = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Bắt buộc phải đăng nhập với vai trò Khách hàng
            if (Session["MaKhachHang"] == null)
            {
                Response.Redirect("DangNhap.aspx");
                return;
            }

            if (!IsPostBack)
            {
                bool isFromCart = Request.QueryString["fromCart"] == "1";

                if (isFromCart)
                {
                    pnlCartOrder.Visible = true;
                    pnlSingleProduct.Visible = false;
                    trSoLuong.Visible = false;
                }
                else
                {
                    pnlCartOrder.Visible = false;
                    pnlSingleProduct.Visible = true;
                    trSoLuong.Visible = true;
                    LoadThongTinSanPham();
                }

                LoadThongTinKhachHang();
            }
        }

        private void LoadThongTinSanPham()
        {
            string maSP = Request.QueryString["MaSP"];
            if (string.IsNullOrEmpty(maSP))
            {
                Response.Redirect("Default.aspx");
                return;
            }

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT * FROM SanPham WHERE MaSanPham = @MaSP AND TrangThai = 1";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@MaSP", maSP);
                conn.Open();
                SqlDataReader r = cmd.ExecuteReader();
                if (r.Read())
                {
                    lblTenSP.Text = r["TenSanPham"].ToString();
                    donGiaSP = Convert.ToDecimal(r["GiaBan"]);
                    lblGiaBan.Text = donGiaSP.ToString("N0");
                    tonKhoHienTai = Convert.ToInt32(r["SoLuongTon"]);
                    lblTonKho.Text = tonKhoHienTai.ToString();
                }
                else
                {
                    Response.Redirect("Default.aspx");
                }
            }
        }

        private void LoadThongTinKhachHang()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT * FROM KhachHang WHERE MaKhachHang = @MaKH";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@MaKH", Session["MaKhachHang"].ToString());
                conn.Open();
                SqlDataReader r = cmd.ExecuteReader();
                if (r.Read())
                {
                    txtTenNguoiNhan.Text = r["HoTen"].ToString();
                    txtSoDienThoai.Text = r["SoDienThoai"].ToString();
                    txtDiaChiGiao.Text = r["DiaChi"].ToString();
                }
            }
        }

        protected void btnDatHang_Click(object sender, EventArgs e)
        {
            string nguoiNhan = txtTenNguoiNhan.Text.Trim();
            string sdt = txtSoDienThoai.Text.Trim();
            string diaChi = txtDiaChiGiao.Text.Trim();
            string pttt = ddlThanhToan.SelectedValue;
            string ghiChu = txtGhiChu.Text.Trim();

            if (string.IsNullOrEmpty(nguoiNhan) || string.IsNullOrEmpty(sdt) || string.IsNullOrEmpty(diaChi))
            {
                lblThongBao.Text = "Vui lòng nhập đầy đủ thông tin giao hàng (Người nhận, SĐT, Địa chỉ)!";
                return;
            }

            bool isFromCart = Request.QueryString["fromCart"] == "1";

            if (isFromCart)
            {
                // XỬ LÝ ĐẶT HÀNG TỪ GIỎ HÀNG (NHIỀU SẢN PHẨM)
                string cartJson = hfCartJson.Value;
                if (string.IsNullOrEmpty(cartJson))
                {
                    lblThongBao.Text = "Không tìm thấy dữ liệu giỏ hàng! Vui lòng chọn lại sản phẩm.";
                    return;
                }

                List<CartItem> cartList = null;
                try
                {
                    cartList = JsonConvert.DeserializeObject<List<CartItem>>(cartJson);
                }
                catch
                {
                    lblThongBao.Text = "Dữ liệu giỏ hàng không hợp lệ!";
                    return;
                }

                if (cartList == null || cartList.Count == 0)
                {
                    lblThongBao.Text = "Giỏ hàng của bạn đang trống!";
                    return;
                }

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    SqlTransaction trans = conn.BeginTransaction();

                    try
                    {
                        decimal tongTien = 0;

                        // 1. Kiểm tra tồn kho & cập nhật trừ tồn cho từng sản phẩm
                        foreach (var item in cartList)
                        {
                            if (item.qty <= 0) item.qty = 1;

                            // Lấy thông tin giá mới nhất & tồn kho từ CSDL
                            string sqlCheck = "SELECT TenSanPham, GiaBan, SoLuongTon FROM SanPham WHERE MaSanPham = @MaSP AND TrangThai = 1";
                            SqlCommand cmdCheck = new SqlCommand(sqlCheck, conn, trans);
                            cmdCheck.Parameters.AddWithValue("@MaSP", item.id);
                            SqlDataReader r = cmdCheck.ExecuteReader();
                            if (!r.Read())
                            {
                                r.Close();
                                trans.Rollback();
                                lblThongBao.Text = "Sản phẩm ID #" + item.id + " không còn tồn tại hoặc đã ngừng kinh doanh!";
                                return;
                            }

                            string dbTenSP = r["TenSanPham"].ToString();
                            decimal dbGiaBan = Convert.ToDecimal(r["GiaBan"]);
                            int dbTonKho = Convert.ToInt32(r["SoLuongTon"]);
                            r.Close();

                            if (item.qty > dbTonKho)
                            {
                                trans.Rollback();
                                lblThongBao.Text = "Sản phẩm \"" + dbTenSP + "\" chỉ còn " + dbTonKho + " chai trong kho, không đủ đáp ứng số lượng bạn đặt (" + item.qty + ")!";
                                return;
                            }

                            // Cập nhật giá theo CSDL để đảm bảo tính toàn vẹn
                            item.price = dbGiaBan;
                            item.name = dbTenSP;
                            tongTien += item.qty * dbGiaBan;

                            // Trừ tồn kho
                            string sqlUpdateTon = @"UPDATE SanPham 
                                                   SET SoLuongTon = SoLuongTon - @SL 
                                                   WHERE MaSanPham = @MaSP AND SoLuongTon >= @SL";
                            SqlCommand cmdTon = new SqlCommand(sqlUpdateTon, conn, trans);
                            cmdTon.Parameters.AddWithValue("@SL", item.qty);
                            cmdTon.Parameters.AddWithValue("@MaSP", item.id);
                            int rowEffect = cmdTon.ExecuteNonQuery();
                            if (rowEffect == 0)
                            {
                                trans.Rollback();
                                lblThongBao.Text = "Sản phẩm \"" + dbTenSP + "\" vừa hết hàng!";
                                return;
                            }
                        }

                        // 2. Tạo bản ghi đơn hàng chung (DonHang)
                        string sqlDonHang = @"INSERT INTO DonHang (MaKhachHang, TenNguoiNhan, SoDienThoai, DiaChiGiaoHang, TongTien, PhuongThucThanhToan, TrangThaiDonHang, GhiChu)
                                             VALUES (@MaKH, @TenNN, @SDT, @DiaChi, @TongTien, @PTTT, N'Chờ xác nhận', @GhiChu);
                                             SELECT SCOPE_IDENTITY();";
                        SqlCommand cmdDH = new SqlCommand(sqlDonHang, conn, trans);
                        cmdDH.Parameters.AddWithValue("@MaKH", Session["MaKhachHang"].ToString());
                        cmdDH.Parameters.AddWithValue("@TenNN", nguoiNhan);
                        cmdDH.Parameters.AddWithValue("@SDT", sdt);
                        cmdDH.Parameters.AddWithValue("@DiaChi", diaChi);
                        cmdDH.Parameters.AddWithValue("@TongTien", tongTien);
                        cmdDH.Parameters.AddWithValue("@PTTT", pttt);
                        cmdDH.Parameters.AddWithValue("@GhiChu", ghiChu);
                        int maDonHang = Convert.ToInt32(cmdDH.ExecuteScalar());

                        // 3. Tạo các bản ghi chi tiết (ChiTietDonHang)
                        foreach (var item in cartList)
                        {
                            string sqlCT = @"INSERT INTO ChiTietDonHang (MaDonHang, MaSanPham, SoLuong, DonGia)
                                             VALUES (@MaDH, @MaSP, @SL, @DonGia)";
                            SqlCommand cmdCT = new SqlCommand(sqlCT, conn, trans);
                            cmdCT.Parameters.AddWithValue("@MaDH", maDonHang);
                            cmdCT.Parameters.AddWithValue("@MaSP", item.id);
                            cmdCT.Parameters.AddWithValue("@SL", item.qty);
                            cmdCT.Parameters.AddWithValue("@DonGia", item.price);
                            cmdCT.ExecuteNonQuery();
                        }

                        trans.Commit();

                        // Xóa giỏ hàng trong localStorage và chuyển hướng
                        string clearScript = "localStorage.removeItem('haute_perfume_cart_v1'); alert('Chúc mừng! Bạn đã đặt thành công đơn hàng #" + maDonHang + " gồm " + cartList.Count + " loại nước hoa. Trạng thái: Chờ xác nhận.'); window.location='DonHangCuaToi.aspx';";
                        ClientScript.RegisterStartupScript(this.GetType(), "ClearCartSuccess", clearScript, true);
                    }
                    catch (Exception ex)
                    {
                        trans.Rollback();
                        lblThongBao.Text = "Lỗi khi xử lý đơn hàng từ giỏ: " + ex.Message;
                    }
                }
            }
            else
            {
                // XỬ LÝ MUA TRỰC TIẾP 1 SẢN PHẨM
                int soLuong;
                if (!int.TryParse(txtSoLuong.Text.Trim(), out soLuong) || soLuong <= 0)
                {
                    lblThongBao.Text = "Số lượng mua phải là số nguyên dương!";
                    return;
                }

                if (soLuong > tonKhoHienTai)
                {
                    lblThongBao.Text = "Số lượng mua vượt quá số lượng tồn kho hiện có!";
                    return;
                }

                string maSP = Request.QueryString["MaSP"];
                if (string.IsNullOrEmpty(maSP))
                {
                    lblThongBao.Text = "Không xác định được sản phẩm đặt mua!";
                    return;
                }

                decimal tongTien = soLuong * donGiaSP;

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    SqlTransaction trans = conn.BeginTransaction();

                    try
                    {
                        // 1. Kiểm tra và Trừ số lượng tồn kho sản phẩm
                        string sqlUpdateTon = @"UPDATE SanPham 
                                               SET SoLuongTon = SoLuongTon - @SL 
                                               WHERE MaSanPham = @MaSP AND SoLuongTon >= @SL";
                        SqlCommand cmdTon = new SqlCommand(sqlUpdateTon, conn, trans);
                        cmdTon.Parameters.AddWithValue("@SL", soLuong);
                        cmdTon.Parameters.AddWithValue("@MaSP", maSP);
                        int rowEffect = cmdTon.ExecuteNonQuery();
                        if (rowEffect == 0)
                        {
                            trans.Rollback();
                            lblThongBao.Text = "Sản phẩm vừa hết hàng hoặc không đủ số lượng tồn!";
                            return;
                        }

                        // 2. Tạo đơn hàng (DonHang)
                        string sqlDonHang = @"INSERT INTO DonHang (MaKhachHang, TenNguoiNhan, SoDienThoai, DiaChiGiaoHang, TongTien, PhuongThucThanhToan, TrangThaiDonHang, GhiChu)
                                             VALUES (@MaKH, @TenNN, @SDT, @DiaChi, @TongTien, @PTTT, N'Chờ xác nhận', @GhiChu);
                                             SELECT SCOPE_IDENTITY();";
                        SqlCommand cmdDH = new SqlCommand(sqlDonHang, conn, trans);
                        cmdDH.Parameters.AddWithValue("@MaKH", Session["MaKhachHang"].ToString());
                        cmdDH.Parameters.AddWithValue("@TenNN", nguoiNhan);
                        cmdDH.Parameters.AddWithValue("@SDT", sdt);
                        cmdDH.Parameters.AddWithValue("@DiaChi", diaChi);
                        cmdDH.Parameters.AddWithValue("@TongTien", tongTien);
                        cmdDH.Parameters.AddWithValue("@PTTT", pttt);
                        cmdDH.Parameters.AddWithValue("@GhiChu", ghiChu);
                        int maDonHang = Convert.ToInt32(cmdDH.ExecuteScalar());

                        // 3. Tạo chi tiết đơn hàng (ChiTietDonHang)
                        string sqlCT = @"INSERT INTO ChiTietDonHang (MaDonHang, MaSanPham, SoLuong, DonGia)
                                         VALUES (@MaDH, @MaSP, @SL, @DonGia)";
                        SqlCommand cmdCT = new SqlCommand(sqlCT, conn, trans);
                        cmdCT.Parameters.AddWithValue("@MaDH", maDonHang);
                        cmdCT.Parameters.AddWithValue("@MaSP", maSP);
                        cmdCT.Parameters.AddWithValue("@SL", soLuong);
                        cmdCT.Parameters.AddWithValue("@DonGia", donGiaSP);
                        cmdCT.ExecuteNonQuery();

                        trans.Commit();
                        ClientScript.RegisterStartupScript(this.GetType(), "OrderSuccess", "alert('Đặt hàng thành công đơn hàng #" + maDonHang + "! Đang chuyển tới lịch sử đơn hàng...'); window.location='DonHangCuaToi.aspx';", true);
                    }
                    catch (Exception ex)
                    {
                        trans.Rollback();
                        lblThongBao.Text = "Lỗi khi đặt hàng: " + ex.Message;
                    }
                }
            }
        }
    }
}
