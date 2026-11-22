using System;
using System.Configuration;
using System.Data.SqlClient;

namespace BanNuocHoa
{
    public partial class Admin_ThemSanPham : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["QLNuocHoa"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["VaiTro"] == null || Session["VaiTro"].ToString() != "Admin")
            {
                Response.Redirect("DangNhap.aspx");
            }
        }

        protected void btnLuu_Click(object sender, EventArgs e)
        {
            string tenSP = txtTenSP.Text.Trim();
            string thuongHieu = txtThuongHieu.Text.Trim();
            string gioiTinh = ddlGioiTinh.SelectedValue;
            string nongDo = txtNongDo.Text.Trim();
            string moTa = txtMoTa.Text.Trim();

            decimal giaBan;
            int dungTich, tonKho;

            if (tenSP == "" || thuongHieu == "")
            {
                lblThongBao.Text = "Tên sản phẩm và thương hiệu không được để trống!";
                return;
            }

            if (!decimal.TryParse(txtGiaBan.Text.Trim(), out giaBan) || giaBan < 0)
            {
                lblThongBao.Text = "Giá bán phải là số hợp lệ và lớn hơn hoặc bằng 0!";
                return;
            }

            if (!int.TryParse(txtSoLuongTon.Text.Trim(), out tonKho) || tonKho < 0)
            {
                lblThongBao.Text = "Số lượng tồn kho phải là số nguyên >= 0!";
                return;
            }

            int.TryParse(txtDungTich.Text.Trim(), out dungTich);

            string hinhAnh = "sp_chanel.jpg";
            if (fuHinhAnh.HasFile)
            {
                string ext = System.IO.Path.GetExtension(fuHinhAnh.FileName).ToLower();
                if (ext == ".jpg" || ext == ".jpeg" || ext == ".png" || ext == ".webp")
                {
                    string uniqueFileName = "sp_" + DateTime.Now.ToString("yyyyMMdd_HHmmss") + "_" + System.IO.Path.GetFileName(fuHinhAnh.FileName);
                    string saveDir = Server.MapPath("~/Images/");
                    if (!System.IO.Directory.Exists(saveDir))
                    {
                        System.IO.Directory.CreateDirectory(saveDir);
                    }
                    fuHinhAnh.SaveAs(System.IO.Path.Combine(saveDir, uniqueFileName));
                    hinhAnh = uniqueFileName;
                }
                else
                {
                    lblThongBao.Text = "Định dạng ảnh không hợp lệ (chỉ chấp nhận .jpg, .jpeg, .png, .webp)!";
                    return;
                }
            }

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"INSERT INTO SanPham (TenSanPham, ThuongHieu, GioiTinh, DungTich, NongDo, GiaBan, SoLuongTon, MoTa, HinhAnh, TrangThai)
                               VALUES (@TenSP, @TH, @GT, @DT, @ND, @Gia, @Ton, @MoTa, @HinhAnh, 1)";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@TenSP", tenSP);
                cmd.Parameters.AddWithValue("@TH", thuongHieu);
                cmd.Parameters.AddWithValue("@GT", gioiTinh);
                cmd.Parameters.AddWithValue("@DT", dungTich);
                cmd.Parameters.AddWithValue("@ND", nongDo);
                cmd.Parameters.AddWithValue("@Gia", giaBan);
                cmd.Parameters.AddWithValue("@Ton", tonKho);
                cmd.Parameters.AddWithValue("@MoTa", moTa);
                cmd.Parameters.AddWithValue("@HinhAnh", hinhAnh);

                conn.Open();
                int res = cmd.ExecuteNonQuery();
                if (res > 0)
                {
                    Response.Redirect("Admin_SanPham.aspx");
                }
                else
                {
                    lblThongBao.Text = "Không thể thêm sản phẩm, vui lòng thử lại!";
                }
            }
        }
    }
}
