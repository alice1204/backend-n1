using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace QuanLyNuocHoa.Models
{
    [Table("DonHang")]
    public class DonHang
    {
        [Key]
        [DatabaseGenerated(DatabaseGeneratedOption.Identity)]
        public int MaDonHang { get; set; }

        public int? MaKhachHang { get; set; }

        [Required]
        [MaxLength(150)]
        public string TenNguoiNhan { get; set; } = string.Empty;

        [MaxLength(20)]
        public string? SoDienThoai { get; set; }

        [MaxLength(500)]
        public string? DiaChiGiaoHang { get; set; }

        public DateTime NgayDatHang { get; set; } = DateTime.Now;

        [Column(TypeName = "decimal(15,2)")]
        public decimal TongTien { get; set; }

        [MaxLength(50)]
        public string? PhuongThucThanhToan { get; set; } = "cod";

        [MaxLength(50)]
        public string TrangThaiDonHang { get; set; } = "cho-xac-nhan";

        [MaxLength(500)]
        public string? GhiChu { get; set; }

        // Navigation
        [ForeignKey("MaKhachHang")]
        public virtual KhachHang? KhachHang { get; set; }

        public virtual ICollection<ChiTietDonHang> ChiTietDonHangs { get; set; } = new List<ChiTietDonHang>();
    }
}
