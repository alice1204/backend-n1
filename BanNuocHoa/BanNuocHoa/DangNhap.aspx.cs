using System;
using System.Configuration;
using System.Data.SqlClient;
using YourProjectName;

namespace BanNuocHoa
{
    public partial class DangNhap : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["QLNuocHoa"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnDangNhap_Click(object sender, EventArgs e)
        {
            string tenDN = txtTenDangNhap.Text.Trim();
            string matKhau = txtMatKhau.Text.Trim();

            if (tenDN == "" || matKhau == "")
            {
                lblThongBao.Text = "Vui lòng nhập tên đăng nhập và mật khẩu!";
                return;
            }

            string hashedPass = SecurityHelper.HashPassword(matKhau);

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"SELECT nd.MaNguoiDung, nd.TenDangNhap, nd.VaiTro, nd.TrangThai, kh.MaKhachHang
                               FROM NguoiDung nd
                               LEFT JOIN KhachHang kh ON nd.MaNguoiDung = kh.MaNguoiDung
                               WHERE (nd.TenDangNhap = @TenDN OR nd.Email = @TenDN) AND nd.MatKhau = @Pass";

                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@TenDN", tenDN);
                cmd.Parameters.AddWithValue("@Pass", hashedPass);

                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    bool trangThai = Convert.ToBoolean(reader["TrangThai"]);
                    if (!trangThai)
                    {
                        lblThongBao.Text = "Tài khoản của bạn đã bị khóa!";
                        return;
                    }

                    // Lưu trạng thái phiên làm việc vào Session
                    Session["MaNguoiDung"] = reader["MaNguoiDung"].ToString();
                    Session["TenDangNhap"] = reader["TenDangNhap"].ToString();
                    Session["VaiTro"] = reader["VaiTro"].ToString();
                    if (reader["MaKhachHang"] != DBNull.Value)
                    {
                        Session["MaKhachHang"] = reader["MaKhachHang"].ToString();
                    }

                    reader.Close();

                    // Điều hướng theo quyền
                    if (Session["VaiTro"].ToString() == "Admin")
                    {
                        Response.Redirect("Admin_SanPham.aspx");
                    }
                    else
                    {
                        Response.Redirect("Default.aspx");
                    }
                }
                else
                {
                    lblThongBao.Text = "Tên đăng nhập hoặc mật khẩu không chính xác!";
                }
            }
        }
    }
}
