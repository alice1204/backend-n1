using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace BanNuocHoa
{
    public partial class Admin_SanPham : System.Web.UI.Page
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
                LoadData();
                if (!string.IsNullOrEmpty(Request.QueryString["updated"]))
                {
                    string updatedId = Request.QueryString["updated"];
                    lblThongBao.CssClass = "lbl-success";
                    lblThongBao.Text = "<span style='display:inline-flex;align-items:center;gap:6px;'><i class=\"bi bi-check-circle-fill\"></i> Đã cập nhật thành công sản phẩm #" + updatedId + "!</span>";
                }
            }
        }

        protected void gvAdminSP_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                DataRowView rowView = e.Row.DataItem as DataRowView;
                if (rowView != null)
                {
                    string maSP = rowView["MaSanPham"].ToString();
                    e.Row.Attributes["id"] = "sp-" + maSP;
                    e.Row.Attributes["data-sp-id"] = maSP;
                }
            }
        }

        public string ResolveProductImg(object imgObj)
        {
            if (imgObj == null || imgObj == DBNull.Value) return "Images/sp_chanel.jpg";
            string img = imgObj.ToString().Trim();
            if (string.IsNullOrEmpty(img)) return "Images/sp_chanel.jpg";
            if (img.StartsWith("http://", StringComparison.OrdinalIgnoreCase) || img.StartsWith("https://", StringComparison.OrdinalIgnoreCase))
                return img;
            if (img.StartsWith("~/"))
                return ResolveUrl(img);
            if (img.StartsWith("Images/", StringComparison.OrdinalIgnoreCase))
                return img;
            return "Images/" + img;
        }

        public string GetKinhDoanhBadge(object status)
        {
            if (status == null || status == DBNull.Value) return "";
            bool st = Convert.ToBoolean(status);
            return st 
                ? "<span style='display:inline-flex;align-items:center;gap:4px;background:#ecfdf5;color:#059669;padding:4px 12px;border-radius:15px;font-size:12px;font-weight:700;'><i class=\"bi bi-check-circle-fill\"></i> Đang bán</span>" 
                : "<span style='display:inline-flex;align-items:center;gap:4px;background:#fef2f2;color:#dc2626;padding:4px 12px;border-radius:15px;font-size:12px;font-weight:700;'><i class=\"bi bi-dash-circle-fill\"></i> Ngừng bán</span>";
        }

        private void LoadData()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT * FROM SanPham ORDER BY MaSanPham DESC";
                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvAdminSP.DataSource = dt;
                gvAdminSP.DataBind();
            }
        }

        protected void btnThemMoi_Click(object sender, EventArgs e)
        {
            Response.Redirect("Admin_ThemSanPham.aspx");
        }

        protected void gvAdminSP_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "XoaSP")
            {
                int maSP = Convert.ToInt32(e.CommandArgument);
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    // Kiểm tra xem sản phẩm đã có trong đơn hàng nào chưa
                    string sqlCheck = "SELECT COUNT(*) FROM ChiTietDonHang WHERE MaSanPham = @MaSP";
                    SqlCommand cmdCheck = new SqlCommand(sqlCheck, conn);
                    cmdCheck.Parameters.AddWithValue("@MaSP", maSP);
                    int count = (int)cmdCheck.ExecuteScalar();

                    if (count > 0)
                    {
                        // Đã có trong đơn -> Xóa mềm
                        string sqlSoftDelete = "UPDATE SanPham SET TrangThai = 0 WHERE MaSanPham = @MaSP";
                        SqlCommand cmdDel = new SqlCommand(sqlSoftDelete, conn);
                        cmdDel.Parameters.AddWithValue("@MaSP", maSP);
                        cmdDel.ExecuteNonQuery();
                        lblThongBao.CssClass = "lbl-error";
                        lblThongBao.Text = "Sản phẩm đã có lịch sử đơn hàng nên hệ thống chuyển trạng thái ngừng kinh doanh!";
                    }
                    else
                    {
                        // Chưa có trong đơn -> Xóa vĩnh viễn
                        string sqlHardDelete = "DELETE FROM SanPham WHERE MaSanPham = @MaSP";
                        SqlCommand cmdDel = new SqlCommand(sqlHardDelete, conn);
                        cmdDel.Parameters.AddWithValue("@MaSP", maSP);
                        cmdDel.ExecuteNonQuery();
                        lblThongBao.CssClass = "lbl-success";
                        lblThongBao.Text = "Đã xóa sản phẩm thành công!";
                    }
                    LoadData();
                }
            }
        }
    }
}
