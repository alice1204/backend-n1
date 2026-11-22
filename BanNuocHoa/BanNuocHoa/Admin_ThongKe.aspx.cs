using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace BanNuocHoa
{
    public partial class Admin_ThongKe : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["QLNuocHoa"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["VaiTro"] == null || Session["VaiTro"].ToString() != "Admin")
            {
                Response.Redirect("DangNhap.aspx");
                return;
            }

            if (!IsPostBack)
            {
                ThongKeSoLieu();
            }
        }

        private void ThongKeSoLieu()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                // 1. Tổng sản phẩm
                SqlCommand cmdSP = new SqlCommand("SELECT COUNT(*) FROM SanPham WHERE TrangThai = 1", conn);
                lblTongSP.Text = cmdSP.ExecuteScalar().ToString();

                // 2. Tổng doanh thu (các đơn Đã giao)
                SqlCommand cmdDT = new SqlCommand("SELECT ISNULL(SUM(TongTien), 0) FROM DonHang WHERE TrangThaiDonHang = N'Đã giao'", conn);
                decimal doanhThu = Convert.ToDecimal(cmdDT.ExecuteScalar());
                lblDoanhThu.Text = doanhThu.ToString("N0");

                // 3. Tổng số đơn hàng
                SqlCommand cmdDH = new SqlCommand("SELECT COUNT(*) FROM DonHang", conn);
                lblTongDon.Text = cmdDH.ExecuteScalar().ToString();

                // 4. Phân nhóm theo trạng thái
                string sqlGroup = @"SELECT TrangThaiDonHang AS [Trạng Thái], COUNT(*) AS [Số Lượng Đơn], 
                                           ISNULL(SUM(TongTien), 0) AS [Tổng Tiền]
                                    FROM DonHang 
                                    GROUP BY TrangThaiDonHang";
                SqlDataAdapter da = new SqlDataAdapter(sqlGroup, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvThongKeTrangThai.DataSource = dt;
                gvThongKeTrangThai.DataBind();
            }
        }
    }
}
