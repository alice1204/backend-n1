using System.Text.Json.Serialization;

namespace QuanLyNuocHoa.Models.DTOs
{
    public class SanPhamResponseDto
    {
        [JsonPropertyName("id")]
        public string Id { get; set; } = string.Empty;

        [JsonPropertyName("rawId")]
        public int RawId { get; set; }

        [JsonPropertyName("ten")]
        public string Ten { get; set; } = string.Empty;

        [JsonPropertyName("danhMuc")]
        public string DanhMuc { get; set; } = "unisex";

        [JsonPropertyName("danhMucTen")]
        public string DanhMucTen { get; set; } = "Nước hoa Unisex";

        [JsonPropertyName("thuongHieu")]
        public string ThuongHieu { get; set; } = "luxury";

        [JsonPropertyName("thuongHieuTen")]
        public string ThuongHieuTen { get; set; } = "Luxury";

        [JsonPropertyName("gia")]
        public decimal Gia { get; set; }

        [JsonPropertyName("dungTich")]
        public string DungTich { get; set; } = "100ml";

        [JsonPropertyName("nongDo")]
        public string NongDo { get; set; } = "EDP";

        [JsonPropertyName("tonKho")]
        public int TonKho { get; set; }

        [JsonPropertyName("hinhAnh")]
        public string? HinhAnh { get; set; }

        [JsonPropertyName("moTa")]
        public string? MoTa { get; set; }

        [JsonPropertyName("trangThai")]
        public int TrangThai { get; set; } = 1;

        [JsonPropertyName("noiBat")]
        public bool NoiBat { get; set; } = true;

        public static SanPhamResponseDto FromEntity(SanPham sp)
        {
            var dm = (sp.GioiTinh ?? "unisex").ToLower();
            string dmTen = "Nước hoa Unisex";
            if (dm == "nam") dmTen = "Nước hoa nam";
            else if (dm == "nu") dmTen = "Nước hoa nữ";
            else if (dm == "khuyen-mai") dmTen = "Ưu Đãi VIP";

            return new SanPhamResponseDto
            {
                Id = "SP" + sp.MaSanPham.ToString("D3"),
                RawId = sp.MaSanPham,
                Ten = sp.TenSanPham,
                DanhMuc = dm,
                DanhMucTen = dmTen,
                ThuongHieu = (sp.ThuongHieu ?? "luxury").ToLower(),
                ThuongHieuTen = sp.ThuongHieu ?? "Luxury",
                Gia = sp.GiaBan,
                DungTich = sp.DungTich + "ml",
                NongDo = sp.NongDo ?? "EDP",
                TonKho = sp.SoLuongTon,
                HinhAnh = !string.IsNullOrEmpty(sp.HinhAnh) ? sp.HinhAnh : "https://images.unsplash.com/photo-1523293182086-7651a899d37f?auto=format&fit=crop&w=600&q=80",
                MoTa = sp.MoTa ?? "",
                TrangThai = sp.TrangThai ? 1 : 0,
                NoiBat = true
            };
        }
    }

    public class SanPhamUpsertDto
    {
        public string? Ten { get; set; }
        public string? TenSanPham { get; set; }
        public string? ThuongHieu { get; set; }
        public string? DanhMuc { get; set; }
        public string? GioiTinh { get; set; }
        public int? DungTich { get; set; }
        public string? NongDo { get; set; }
        public decimal? Gia { get; set; }
        public decimal? GiaBan { get; set; }
        public int? TonKho { get; set; }
        public int? SoLuongTon { get; set; }
        public string? MoTa { get; set; }
        public string? HinhAnh { get; set; }
        public object? TrangThai { get; set; }
    }
}
