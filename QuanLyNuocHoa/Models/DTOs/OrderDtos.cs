using System.Collections.Generic;
using System.Text.Json.Serialization;

namespace QuanLyNuocHoa.Models.DTOs
{
    public class OrderItemDto
    {
        [JsonPropertyName("id")]
        public string? Id { get; set; }

        [JsonPropertyName("rawId")]
        public int? RawId { get; set; }

        [JsonPropertyName("ten")]
        public string? Ten { get; set; }

        [JsonPropertyName("soLuong")]
        public int SoLuong { get; set; } = 1;

        [JsonPropertyName("gia")]
        public decimal Gia { get; set; }

        [JsonPropertyName("donGia")]
        public decimal DonGia => Gia;

        [JsonPropertyName("dungTich")]
        public string DungTich { get; set; } = "100ml | Full Box Chính Hãng";

        [JsonPropertyName("hinhAnh")]
        public string? HinhAnh { get; set; }
    }

    public class DonHangCreateDto
    {
        [JsonPropertyName("hoTen")]
        public string? HoTen { get; set; }

        [JsonPropertyName("sdt")]
        public string? Sdt { get; set; }

        [JsonPropertyName("diaChi")]
        public string? DiaChi { get; set; }

        [JsonPropertyName("ghiChu")]
        public string? GhiChu { get; set; }

        [JsonPropertyName("phuongThuc")]
        public string? PhuongThuc { get; set; } = "cod";

        [JsonPropertyName("phuongThucThanhToan")]
        public string? PhuongThucThanhToan { get; set; }

        [JsonPropertyName("tongTien")]
        public decimal TongTien { get; set; }

        [JsonPropertyName("username")]
        public string? Username { get; set; }

        [JsonPropertyName("maKhachHang")]
        public int? MaKhachHang { get; set; }

        [JsonPropertyName("maNguoiDung")]
        public int? MaNguoiDung { get; set; }

        [JsonPropertyName("khachHang")]
        public KhachHangInfoDto? KhachHang { get; set; }

        [JsonPropertyName("gioHang")]
        public List<OrderItemDto>? GioHang { get; set; } = new List<OrderItemDto>();

        [JsonPropertyName("sanPham")]
        public List<OrderItemDto>? SanPham { get; set; }
    }

    public class DonHangResponseDto
    {
        [JsonPropertyName("id")]
        public string Id { get; set; } = string.Empty;

        [JsonPropertyName("maDon")]
        public string MaDon => Id;

        [JsonPropertyName("rawId")]
        public int RawId { get; set; }

        [JsonPropertyName("maKhachHang")]
        public int? MaKhachHang { get; set; }

        [JsonPropertyName("maNguoiDung")]
        public int? MaNguoiDung { get; set; }

        [JsonPropertyName("ngayDat")]
        public string NgayDat { get; set; } = string.Empty;

        [JsonPropertyName("tongTien")]
        public decimal TongTien { get; set; }

        [JsonPropertyName("tamTinh")]
        public decimal TamTinh => TongTien;

        [JsonPropertyName("phiVanChuyen")]
        public decimal PhiVanChuyen => 0;

        [JsonPropertyName("trangThai")]
        public string TrangThai { get; set; } = "cho-xac-nhan";

        [JsonPropertyName("phuongThuc")]
        public string PhuongThuc { get; set; } = "cod";

        [JsonPropertyName("phuongThucThanhToan")]
        public string PhuongThucThanhToan => PhuongThuc;

        [JsonPropertyName("ghiChu")]
        public string? GhiChu { get; set; }

        [JsonPropertyName("username")]
        public string? Username { get; set; }

        [JsonPropertyName("khachHang")]
        public KhachHangInfoDto? KhachHang { get; set; }

        [JsonPropertyName("sanPham")]
        public List<OrderItemDto>? SanPham { get; set; }
    }

    public class KhachHangInfoDto
    {
        [JsonPropertyName("hoTen")]
        public string? HoTen { get; set; }

        [JsonPropertyName("sdt")]
        public string? Sdt { get; set; }

        [JsonPropertyName("diaChi")]
        public string? DiaChi { get; set; }

        [JsonPropertyName("ghiChu")]
        public string? GhiChu { get; set; }
    }

    public class UpdateTrangThaiDto
    {
        public string? TrangThai { get; set; }
    }
}
