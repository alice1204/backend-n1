using System;

namespace BanNuocHoa.Models
{
    public class SanPham
    {
        public int MaSanPham { get; set; }
        public string TenSanPham { get; set; }
        public string ThuongHieu { get; set; }
        public string GioiTinh { get; set; }
        public int DungTich { get; set; }
        public string NongDo { get; set; }
        public decimal GiaBan { get; set; }
        public int SoLuongTon { get; set; }
        public string MoTa { get; set; }
        public string HinhAnh { get; set; }
        public bool TrangThai { get; set; }
        public DateTime NgayTao { get; set; }

        // Các thuộc tính chi tiết hương thơm
        public string HuongDau { get; set; }
        public string HuongGiua { get; set; }
        public string HuongCuoi { get; set; }
        public string DoLuuHuong { get; set; }
        public string DoToaHuong { get; set; }
        public string PhongCach { get; set; }
        public string XuatXu { get; set; }
    }
}
