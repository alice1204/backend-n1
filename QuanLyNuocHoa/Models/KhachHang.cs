using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace QuanLyNuocHoa.Models
{
    [Table("KhachHang")]
    public class KhachHang
    {
        [Key]
        [DatabaseGenerated(DatabaseGeneratedOption.Identity)]
        public int MaKhachHang { get; set; }

        [Required]
        [MaxLength(150)]
        public string HoTen { get; set; } = string.Empty;

        public int? MaNguoiDung { get; set; }

        [MaxLength(20)]
        public string? SoDienThoai { get; set; }

        [MaxLength(20)]
        public string? GioiTinh { get; set; }

        public DateOnly? NgaySinh { get; set; }

        [MaxLength(500)]
        public string? DiaChi { get; set; }

        [MaxLength(500)]
        public string? AnhDaiDien { get; set; }

        public bool TrangThai { get; set; } = true;

        public DateTime NgayDangKy { get; set; } = DateTime.Now;

        // Navigation
        [ForeignKey("MaNguoiDung")]
        public virtual NguoiDung? NguoiDung { get; set; }

        public virtual ICollection<DonHang> DonHangs { get; set; } = new List<DonHang>();
    }
}
