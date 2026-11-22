using System;

namespace BanNuocHoa.Models
{
    public class KhachHang
    {
        public int MaKhachHang { get; set; }
        public string HoTen { get; set; }
        public int MaNguoiDung { get; set; }
        public string SoDienThoai { get; set; }
        public string GioiTinh { get; set; }
        public DateTime? NgaySinh { get; set; }
        public string DiaChi { get; set; }
        public string AnhDaiDien { get; set; }
        public bool TrangThai { get; set; }
        public DateTime NgayDangKy { get; set; }
    }
}
