using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace BanNuocHoa
{
    public partial class SanPhamPage : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["QLNuocHoa"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string gender = Request.QueryString["gender"];
                if (!string.IsNullOrEmpty(gender))
                {
                    if (gender == "Nam") ddlGioiTinh.SelectedValue = "Nam";
                    else if (gender == "Nu") ddlGioiTinh.SelectedValue = "Nữ";
                    else if (gender == "Unisex") ddlGioiTinh.SelectedValue = "Unisex";
                }

                string brand = Request.QueryString["brand"];
                if (!string.IsNullOrEmpty(brand))
                {
                    ListItem item = ddlThuongHieu.Items.FindByValue(brand);
                    if (item != null)
                    {
                        ddlThuongHieu.ClearSelection();
                        item.Selected = true;
                    }
                }

                LoadDanhSach();
            }
        }

        private void LoadDanhSach()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT * FROM SanPham WHERE TrangThai = 1";

                string kw = txtTimKiem.Text.Trim();
                if (!string.IsNullOrEmpty(kw))
                {
                    sql += " AND (TenSanPham LIKE @KW OR ThuongHieu LIKE @KW)";
                }

                string gioiTinh = ddlGioiTinh.SelectedValue;
                if (!string.IsNullOrEmpty(gioiTinh))
                {
                    sql += " AND GioiTinh = @GT";
                }

                string thuongHieu = ddlThuongHieu.SelectedValue;
                if (!string.IsNullOrEmpty(thuongHieu))
                {
                    sql += " AND ThuongHieu = @TH";
                }

                string mucGia = ddlMucGia.SelectedValue;
                if (mucGia == "under3m")
                {
                    sql += " AND GiaBan < 3000000";
                }
                else if (mucGia == "3mto6m")
                {
                    sql += " AND GiaBan >= 3000000 AND GiaBan <= 6000000";
                }
                else if (mucGia == "above6m")
                {
                    sql += " AND GiaBan > 6000000";
                }

                string sapXep = ddlSapXep.SelectedValue;
                if (sapXep == "price_asc")
                {
                    sql += " ORDER BY GiaBan ASC";
                }
                else if (sapXep == "price_desc")
                {
                    sql += " ORDER BY GiaBan DESC";
                }
                else if (sapXep == "newest")
                {
                    sql += " ORDER BY MaSanPham DESC";
                }
                else
                {
                    sql += " ORDER BY MaSanPham ASC";
                }

                SqlCommand cmd = new SqlCommand(sql, conn);
                if (!string.IsNullOrEmpty(kw))
                {
                    cmd.Parameters.AddWithValue("@KW", "%" + kw + "%");
                }
                if (!string.IsNullOrEmpty(gioiTinh))
                {
                    cmd.Parameters.AddWithValue("@GT", gioiTinh);
                }
                if (!string.IsNullOrEmpty(thuongHieu))
                {
                    cmd.Parameters.AddWithValue("@TH", thuongHieu);
                }

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptSanPham.DataSource = dt;
                rptSanPham.DataBind();

                lblSoLuong.Text = dt.Rows.Count.ToString();
            }
        }

        protected void btnLoc_Click(object sender, EventArgs e)
        {
            LoadDanhSach();
        }

        protected void btnXoaLoc_Click(object sender, EventArgs e)
        {
            txtTimKiem.Text = "";
            ddlGioiTinh.SelectedIndex = 0;
            ddlThuongHieu.SelectedIndex = 0;
            ddlMucGia.SelectedIndex = 0;
            ddlSapXep.SelectedIndex = 0;
            LoadDanhSach();
        }

        protected void ddlSapXep_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadDanhSach();
        }
    }
}
