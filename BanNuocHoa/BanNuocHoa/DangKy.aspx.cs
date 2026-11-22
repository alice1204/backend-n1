using System;
using System.Configuration;
using System.Data.SqlClient;
using YourProjectName;

namespace BanNuocHoa
{
    public partial class DangKy : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["QLNuocHoa"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnDangKy_Click(object sender, EventArgs e)
        {
            string hoTen = txtHoTen.Text.Trim();
            string tenDN = txtTenDangNhap.Text.Trim();
            string email = txtEmail.Text.Trim();
            string sdt = txtSoDienThoai.Text.Trim();
            string matKhau = txtMatKhau.Text.Trim();
            string xacNhanMK = txtXacNhanMK.Text.Trim();
            string diaChi = txtDiaChi.Text.Trim();

            // 1. Kiểm tra dữ liệu hợp lệ phía Server
            if (hoTen == "" || tenDN == "" || email == "" || sdt == "" || matKhau == "")
            {
                lblThongBao.Text = "Vui lòng nhập đầy đủ các trường có dấu (*)!";
                return;
            }
            if (!email.Contains("@") || !email.Contains("."))
            {
                lblThongBao.Text = "Địa chỉ email không đúng định dạng!";
                return;
            }
            if (matKhau != xacNhanMK)
            {
                lblThongBao.Text = "Mật khẩu và xác nhận mật khẩu không khớp nhau!";
                return;
            }

            // 2. Tiến hành lưu CSDL bằng ADO.NET
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                // Kiểm tra trùng Tên đăng nhập, Email hoặc SĐT
                string checkSql = "SELECT COUNT(*) FROM NguoiDung WHERE TenDangNhap = @TenDN OR Email = @Email";
                SqlCommand cmdCheck = new SqlCommand(checkSql, conn);
                cmdCheck.Parameters.AddWithValue("@TenDN", tenDN);
                cmdCheck.Parameters.AddWithValue("@Email", email);
                int count = (int)cmdCheck.ExecuteScalar();
                if (count > 0)
                {
                    lblThongBao.Text = "Tên đăng nhập hoặc Email đã tồn tại trên hệ thống!";
                    return;
                }

                // Thực hiện Transaction để ghi 2 bảng: NguoiDung và KhachHang
                SqlTransaction trans = conn.BeginTransaction();
                try
                {
                    // Mã hóa mật khẩu một chiều SHA-256
                    string hashedPass = SecurityHelper.HashPassword(matKhau);

                    // Thêm vào bảng NguoiDung và lấy ID vừa sinh
                    string sqlUser = @"INSERT INTO NguoiDung (TenDangNhap, MatKhau, Email, VaiTro, TrangThai)
                                       VALUES (@TenDN, @Pass, @Email, N'Khách hàng', 1);
                                       SELECT SCOPE_IDENTITY();";
                    SqlCommand cmdUser = new SqlCommand(sqlUser, conn, trans);
                    cmdUser.Parameters.AddWithValue("@TenDN", tenDN);
                    cmdUser.Parameters.AddWithValue("@Pass", hashedPass);
                    cmdUser.Parameters.AddWithValue("@Email", email);
                    int maNguoiDung = Convert.ToInt32(cmdUser.ExecuteScalar());

                    // Thêm vào bảng KhachHang
                    string sqlKH = @"INSERT INTO KhachHang (HoTen, MaNguoiDung, SoDienThoai, DiaChi)
                                     VALUES (@HoTen, @MaND, @SDT, @DiaChi)";
                    SqlCommand cmdKH = new SqlCommand(sqlKH, conn, trans);
                    cmdKH.Parameters.AddWithValue("@HoTen", hoTen);
                    cmdKH.Parameters.AddWithValue("@MaND", maNguoiDung);
                    cmdKH.Parameters.AddWithValue("@SDT", sdt);
                    cmdKH.Parameters.AddWithValue("@DiaChi", diaChi);
                    cmdKH.ExecuteNonQuery();

                    trans.Commit();
                    Response.Write("<script>alert('Đăng ký tài khoản thành công! Mời bạn đăng nhập.');window.location='DangNhap.aspx';</script>");
                }
                catch (Exception ex)
                {
                    trans.Rollback();
                    lblThongBao.Text = "Lỗi khi đăng ký: " + ex.Message;
                }
            }
        }
    }
}
