using System;
using System.Configuration;
using System.Data.SqlClient;

namespace BanNuocHoa
{
    public partial class Admin_SuaSanPham : System.Web.UI.Page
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
                LoadThongTinSP();
            }
        }

        private void LoadThongTinSP()
        {
            string maSP = Request.QueryString["MaSP"];
            if (string.IsNullOrEmpty(maSP))
            {
                lblThongBao.Text = "Không tìm thấy mã sản phẩm!";
                btnLuu.Enabled = false;
                return;
            }

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT * FROM SanPham WHERE MaSanPham = @MaSP";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@MaSP", maSP);
                conn.Open();
                SqlDataReader r = cmd.ExecuteReader();
                if (r.Read())
                {
                    txtMaSP.Text = r["MaSanPham"].ToString();
                    txtTenSP.Text = r["TenSanPham"].ToString();
                    txtThuongHieu.Text = r["ThuongHieu"].ToString();
                    ddlGioiTinh.SelectedValue = r["GioiTinh"].ToString();
                    txtDungTich.Text = r["DungTich"].ToString();
                    txtNongDo.Text = r["NongDo"].ToString();
                    txtGiaBan.Text = Convert.ToDecimal(r["GiaBan"]).ToString("0");
                    txtSoLuongTon.Text = r["SoLuongTon"].ToString();
                    txtMoTa.Text = r["MoTa"].ToString();

                    string hinhAnh = r["HinhAnh"] != DBNull.Value ? r["HinhAnh"].ToString() : "sp_chanel.jpg";
                    if (string.IsNullOrEmpty(hinhAnh)) hinhAnh = "sp_chanel.jpg";
                    hfHinhAnhHienTai.Value = hinhAnh;
                    lblTenFileHienTai.Text = hinhAnh;
                    imgHienTai.ImageUrl = "Images/" + hinhAnh;
                }
                else
                {
                    lblThongBao.Text = "Không tìm thấy sản phẩm cần sửa!";
                    btnLuu.Enabled = false;
                }
                r.Close();
            }
        }

        protected void btnLuu_Click(object sender, EventArgs e)
        {
            string maSP = txtMaSP.Text.Trim();
            string tenSP = txtTenSP.Text.Trim();
            string thuongHieu = txtThuongHieu.Text.Trim();
            string gioiTinh = ddlGioiTinh.SelectedValue;
            string nongDo = txtNongDo.Text.Trim();
            string moTa = txtMoTa.Text.Trim();

            decimal giaBan;
            int dungTich, tonKho;

            if (tenSP == "" || thuongHieu == "")
            {
                lblThongBao.Text = "Vui lòng nhập đầy đủ tên sản phẩm và thương hiệu!";
                return;
            }

            if (!decimal.TryParse(txtGiaBan.Text.Trim(), out giaBan) || giaBan < 0)
            {
                lblThongBao.Text = "Giá bán phải là số hợp lệ và lớn hơn hoặc bằng 0!";
                return;
            }

            if (!int.TryParse(txtSoLuongTon.Text.Trim(), out tonKho) || tonKho < 0)
            {
                lblThongBao.Text = "Số lượng tồn kho không được âm!";
                return;
            }

            int.TryParse(txtDungTich.Text.Trim(), out dungTich);

            string hinhAnh = hfHinhAnhHienTai.Value;
            if (string.IsNullOrEmpty(hinhAnh)) hinhAnh = "sp_chanel.jpg";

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
                string sql = @"UPDATE SanPham 
                               SET TenSanPham = @TenSP,
                                   ThuongHieu = @TH,
                                   GioiTinh = @GT,
                                   DungTich = @DT,
                                   NongDo = @ND,
                                   GiaBan = @Gia,
                                   SoLuongTon = @Ton,
                                   MoTa = @MoTa,
                                   HinhAnh = @HinhAnh
                               WHERE MaSanPham = @MaSP";

                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@MaSP", maSP);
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
                int result = cmd.ExecuteNonQuery();
                if (result > 0)
                {
                    Response.Redirect("Admin_SanPham.aspx?updated=" + maSP + "#sp-" + maSP);
                }
                else
                {
                    lblThongBao.Text = "Không cập nhật được thông tin sản phẩm!";
                }
            }
        }
    }
}
