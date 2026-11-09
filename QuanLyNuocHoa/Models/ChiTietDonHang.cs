using System.ComponentModel.DataAnnotations.Schema;

namespace QuanLyNuocHoa.Models
{
    [Table("ChiTietDonHang")]
    public class ChiTietDonHang
    {
        public int MaDonHang { get; set; }

        public int MaSanPham { get; set; }

        public int SoLuong { get; set; } = 1;

        [Column(TypeName = "decimal(15,2)")]
        public decimal DonGia { get; set; }

        // Navigation
        [ForeignKey("MaDonHang")]
        public virtual DonHang? DonHang { get; set; }

        [ForeignKey("MaSanPham")]
        public virtual SanPham? SanPham { get; set; }
    }
}
