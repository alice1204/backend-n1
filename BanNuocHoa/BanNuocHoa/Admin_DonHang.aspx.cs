using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace BanNuocHoa
{
    public partial class Admin_DonHang : System.Web.UI.Page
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
                LoadDonHang();
            }
        }

        private void LoadDonHang()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT * FROM DonHang ORDER BY NgayDatHang DESC";
                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvAdminDonHang.DataSource = dt;
                gvAdminDonHang.DataBind();
            }
        }

        protected void gvAdminDonHang_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int maDonHang = Convert.ToInt32(gvAdminDonHang.DataKeys[e.RowIndex].Value);
            GridViewRow row = gvAdminDonHang.Rows[e.RowIndex];
            DropDownList ddl = (DropDownList)row.FindControl("ddlTrangThai");
            string trangThaiMoi = ddl.SelectedValue;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "UPDATE DonHang SET TrangThaiDonHang = @Status WHERE MaDonHang = @MaDH";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@Status", trangThaiMoi);
                cmd.Parameters.AddWithValue("@MaDH", maDonHang);

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            lblThongBao.Text = "Đã cập nhật trạng thái đơn hàng #" + maDonHang + " thành: " + trangThaiMoi;
            LoadDonHang();
        }
    }
}
