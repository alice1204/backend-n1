using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace BanNuocHoa
{
    public partial class ChiTietSanPham : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["QLNuocHoa"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string maSP = Request.QueryString["MaSP"];
                if (string.IsNullOrEmpty(maSP))
                {
                    Response.Redirect("SanPham.aspx");
                    return;
                }

                LoadChiTiet(maSP);
            }
        }

        private void LoadChiTiet(string maSP)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT * FROM SanPham WHERE MaSanPham = @MaSP AND TrangThai = 1";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@MaSP", maSP);
                conn.Open();
                SqlDataReader r = cmd.ExecuteReader();
                if (r.Read())
                {
                    string tenSP = r["TenSanPham"].ToString();
                    string thuongHieu = r["ThuongHieu"].ToString();
                    string gioiTinh = r["GioiTinh"].ToString();
                    decimal giaBan = Convert.ToDecimal(r["GiaBan"]);
                    int dungTich = Convert.ToInt32(r["DungTich"]);
                    string nongDo = r["NongDo"].ToString();
                    int tonKho = Convert.ToInt32(r["SoLuongTon"]);
                    string hinhAnh = r["HinhAnh"] != DBNull.Value ? r["HinhAnh"].ToString() : "hero_purple.jpg";
                    if (string.IsNullOrEmpty(hinhAnh)) hinhAnh = "hero_purple.jpg";

                    string moTa = r["MoTa"] != DBNull.Value ? r["MoTa"].ToString() : "Đang cập nhật mô tả...";
                    string huongDau = r["HuongDau"] != DBNull.Value ? r["HuongDau"].ToString() : "Cam Bergamot, Hoa tươi thanh mát";
                    string huongGiua = r["HuongGiua"] != DBNull.Value ? r["HuongGiua"].ToString() : "Hoa nhài, Hoa hồng, Hương gia vị cay ấm";
                    string huongCuoi = r["HuongCuoi"] != DBNull.Value ? r["HuongCuoi"].ToString() : "Gỗ đàn hương, Xạ hương trắng, Hổ phách";
                    string doLuuHuong = r["DoLuuHuong"] != DBNull.Value ? r["DoLuuHuong"].ToString() : "8 - 12 giờ";
                    string doToaHuong = r["DoToaHuong"] != DBNull.Value ? r["DoToaHuong"].ToString() : "Bán kính 1 - 2 mét";
                    string phongCach = r["PhongCach"] != DBNull.Value ? r["PhongCach"].ToString() : "Sang trọng, Quyến rũ, Đẳng cấp";
                    string xuatXu = r["XuatXu"] != DBNull.Value ? r["XuatXu"].ToString() : "Pháp / Châu Âu";

                    // Gán vào giao diện
                    Page.Title = tenSP + " - Haute Parfumerie";
                    lblBreadcrumbBrand.Text = thuongHieu;
                    lblBreadcrumbName.Text = tenSP;

                    imgMain.ImageUrl = "Images/" + hinhAnh;
                    imgThumb1.ImageUrl = "Images/" + hinhAnh;

                    lblBrandTop.Text = thuongHieu;
                    lblTitle.Text = tenSP;
                    lblGioiTinh.Text = gioiTinh;
                    lblMaSP.Text = maSP;
                    lblTonKho.Text = tonKho.ToString();
                    lblGiaBan.Text = giaBan.ToString("N0");

                    // Bảng thông số 6 ô
                    lblSpecBrand.Text = thuongHieu;
                    lblSpecNongDo.Text = nongDo;
                    lblSpecLuuHuong.Text = doLuuHuong;
                    lblSpecToaHuong.Text = doToaHuong;
                    lblSpecGioiTinh.Text = gioiTinh;
                    lblSpecDungTich.Text = dungTich.ToString();

                    // Mô tả chi tiết
                    lblTenSPHeading.Text = tenSP;
                    lblMoTa.Text = moTa;
                    lblHuongDau.Text = huongDau;
                    lblHuongGiua.Text = huongGiua;
                    lblHuongCuoi.Text = huongCuoi;
                    lblPhongCach.Text = phongCach;
                    lblXuatXu.Text = xuatXu;

                    r.Close();
                    LoadSanPhamLienQuan(maSP, thuongHieu, gioiTinh);
                }
                else
                {
                    r.Close();
                    Response.Redirect("SanPham.aspx");
                }
            }
        }

        public string ResolveImage(object imgObj)
        {
            if (imgObj == null || imgObj == DBNull.Value) return "sp_chanel.jpg";
            string img = imgObj.ToString().Trim();
            if (string.IsNullOrEmpty(img)) return "sp_chanel.jpg";
            return img;
        }

        private void LoadSanPhamLienQuan(string maSP, string thuongHieu, string gioiTinh)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                // 1. Sản phẩm cùng thương hiệu
                string sqlBrand = @"SELECT TOP 10 * FROM SanPham 
                                    WHERE ThuongHieu = @TH AND MaSanPham != @MaSP AND TrangThai = 1 
                                    ORDER BY MaSanPham DESC";
                SqlCommand cmdBrand = new SqlCommand(sqlBrand, conn);
                cmdBrand.Parameters.AddWithValue("@TH", thuongHieu);
                cmdBrand.Parameters.AddWithValue("@MaSP", maSP);
                SqlDataAdapter daBrand = new SqlDataAdapter(cmdBrand);
                DataTable dtBrand = new DataTable();
                daBrand.Fill(dtBrand);

                if (dtBrand.Rows.Count > 0)
                {
                    pnlCungThuongHieu.Visible = true;
                    lblRelatedBrandTitle.Text = thuongHieu;
                    rptCungThuongHieu.DataSource = dtBrand;
                    rptCungThuongHieu.DataBind();
                }
                else
                {
                    pnlCungThuongHieu.Visible = false;
                }

                // 2. Sản phẩm cùng danh mục / phong cách mùi hương
                string sqlCat = @"SELECT TOP 10 * FROM SanPham 
                                  WHERE GioiTinh = @GT AND MaSanPham != @MaSP AND ThuongHieu != @TH AND TrangThai = 1 
                                  ORDER BY MaSanPham DESC";
                SqlCommand cmdCat = new SqlCommand(sqlCat, conn);
                cmdCat.Parameters.AddWithValue("@GT", gioiTinh);
                cmdCat.Parameters.AddWithValue("@MaSP", maSP);
                cmdCat.Parameters.AddWithValue("@TH", thuongHieu);
                SqlDataAdapter daCat = new SqlDataAdapter(cmdCat);
                DataTable dtCat = new DataTable();
                daCat.Fill(dtCat);

                if (dtCat.Rows.Count < 4)
                {
                    string sqlFallback = @"SELECT TOP 10 * FROM SanPham 
                                           WHERE MaSanPham != @MaSP AND TrangThai = 1 
                                           ORDER BY MaSanPham DESC";
                    SqlCommand cmdFallback = new SqlCommand(sqlFallback, conn);
                    cmdFallback.Parameters.AddWithValue("@MaSP", maSP);
                    SqlDataAdapter daFallback = new SqlDataAdapter(cmdFallback);
                    dtCat.Clear();
                    daFallback.Fill(dtCat);
                }

                if (dtCat.Rows.Count > 0)
                {
                    pnlCungDanhMuc.Visible = true;
                    lblRelatedCatTitle.Text = "NƯỚC HOA CÓ CÙNG PHONG CÁCH & MÙI HƯƠNG (" + gioiTinh.ToUpper() + ")";
                    rptCungDanhMuc.DataSource = dtCat;
                    rptCungDanhMuc.DataBind();
                }
                else
                {
                    pnlCungDanhMuc.Visible = false;
                }
            }
        }

        protected void btnMuaNgay_Click(object sender, EventArgs e)
        {
            string maSP = Request.QueryString["MaSP"];
            Response.Redirect("DatHang.aspx?MaSP=" + maSP);
        }
    }
}
