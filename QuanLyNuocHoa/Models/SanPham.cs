using System;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace QuanLyNuocHoa.Models
{
    [Table("SanPham")]
    public class SanPham
    {
        [Key]
        [DatabaseGenerated(DatabaseGeneratedOption.Identity)]
        public int MaSanPham { get; set; }

        [Required]
        [MaxLength(200)]
        public string TenSanPham { get; set; } = string.Empty;

        [MaxLength(100)]
        public string? ThuongHieu { get; set; }

        [MaxLength(20)]
        public string? GioiTinh { get; set; }

        public int DungTich { get; set; } = 100;

        [MaxLength(50)]
        public string? NongDo { get; set; } = "EDP";

        [Column(TypeName = "decimal(15,2)")]
        public decimal GiaBan { get; set; }

        public int SoLuongTon { get; set; } = 0;

        public string? MoTa { get; set; }

        [MaxLength(500)]
        public string? HinhAnh { get; set; }

        public bool TrangThai { get; set; } = true;

        public DateTime NgayTao { get; set; } = DateTime.Now;
    }
}
