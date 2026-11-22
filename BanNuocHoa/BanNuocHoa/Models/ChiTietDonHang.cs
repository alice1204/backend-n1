using System;

namespace BanNuocHoa.Models
{
    public class ChiTietDonHang
    {
        public int MaDonHang { get; set; }
        public int MaSanPham { get; set; }
        public int SoLuong { get; set; }
        public decimal DonGia { get; set; }

        public string TenSanPham { get; set; }
        public decimal ThanhTien
        {
            get { return SoLuong * DonGia; }
        }
    }
}
