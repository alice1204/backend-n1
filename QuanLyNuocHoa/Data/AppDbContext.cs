using Microsoft.EntityFrameworkCore;
using QuanLyNuocHoa.Models;
using System;
using System.Collections.Generic;
using System.Threading.Tasks;

namespace QuanLyNuocHoa.Data
{
    public class AppDbContext : DbContext
    {
        public AppDbContext(DbContextOptions<AppDbContext> options) : base(options)
        {
        }

        public DbSet<SanPham> SanPhams => Set<SanPham>();
        public DbSet<NguoiDung> NguoiDungs => Set<NguoiDung>();
        public DbSet<KhachHang> KhachHangs => Set<KhachHang>();
        public DbSet<DonHang> DonHangs => Set<DonHang>();
        public DbSet<ChiTietDonHang> ChiTietDonHangs => Set<ChiTietDonHang>();

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            base.OnModelCreating(modelBuilder);

            // Cấu hình bảng ChiTietDonHang có khóa chính ghép
            modelBuilder.Entity<ChiTietDonHang>()
                .HasKey(ct => new { ct.MaDonHang, ct.MaSanPham });

            modelBuilder.Entity<ChiTietDonHang>()
                .HasOne(ct => ct.DonHang)
                .WithMany(d => d.ChiTietDonHangs)
                .HasForeignKey(ct => ct.MaDonHang)
                .OnDelete(DeleteBehavior.Cascade);

            modelBuilder.Entity<ChiTietDonHang>()
                .HasOne(ct => ct.SanPham)
                .WithMany()
                .HasForeignKey(ct => ct.MaSanPham)
                .OnDelete(DeleteBehavior.Restrict);

            // Cấu hình quan hệ 1-1 NguoiDung - KhachHang
            modelBuilder.Entity<KhachHang>()
                .HasOne(k => k.NguoiDung)
                .WithOne(u => u.KhachHang)
                .HasForeignKey<KhachHang>(k => k.MaNguoiDung)
                .OnDelete(DeleteBehavior.SetNull);

            // Cấu hình quan hệ 1-N KhachHang - DonHang
            modelBuilder.Entity<DonHang>()
                .HasOne(d => d.KhachHang)
                .WithMany(k => k.DonHangs)
                .HasForeignKey(d => d.MaKhachHang)
                .OnDelete(DeleteBehavior.SetNull);

            // Đảm bảo tên đăng nhập và email là duy nhất
            modelBuilder.Entity<NguoiDung>()
                .HasIndex(u => u.TenDangNhap)
                .IsUnique();

            modelBuilder.Entity<NguoiDung>()
                .HasIndex(u => u.Email)
                .IsUnique();
        }

        public async Task EnsureDatabaseAndSeedAsync()
        {
            // Tự động kiểm tra và khởi tạo database nếu chưa tồn tại
            await Database.EnsureCreatedAsync();

            // 1. Kiểm tra và nạp dữ liệu mẫu Người dùng & Khách hàng
            if (!await NguoiDungs.AnyAsync())
            {
                var admin = new NguoiDung
                {
                    TenDangNhap = "admin",
                    MatKhau = "admin123",
                    Email = "admin@luxuryperfume.vn",
                    VaiTro = "admin",
                    TrangThai = true,
                    NgayTao = DateTime.Now
                };

                var user1 = new NguoiDung
                {
                    TenDangNhap = "user1",
                    MatKhau = "123456",
                    Email = "user1@gmail.com",
                    VaiTro = "user",
                    TrangThai = true,
                    NgayTao = DateTime.Now
                };

                await NguoiDungs.AddRangeAsync(admin, user1);
                await SaveChangesAsync();

                var khAdmin = new KhachHang
                {
                    HoTen = "Quản Trị Viên",
                    MaNguoiDung = admin.MaNguoiDung,
                    SoDienThoai = "0988888888",
                    GioiTinh = "Nam",
                    DiaChi = "Tòa Nhà Luxury, Hà Nội",
                    TrangThai = true,
                    NgayDangKy = DateTime.Now
                };

                var khUser1 = new KhachHang
                {
                    HoTen = "Nguyễn Văn A",
                    MaNguoiDung = user1.MaNguoiDung,
                    SoDienThoai = "0912345678",
                    GioiTinh = "Nam",
                    DiaChi = "123 Cầu Giấy, Hà Nội",
                    TrangThai = true,
                    NgayDangKy = DateTime.Now
                };

                await KhachHangs.AddRangeAsync(khAdmin, khUser1);
                await SaveChangesAsync();
            }

            // 2. Kiểm tra và nạp dữ liệu mẫu Sản phẩm nước hoa
            if (!await SanPhams.AnyAsync())
            {
                var danhSachSanPham = new List<SanPham>
                {
                    new SanPham
                    {
                        TenSanPham = "Bleu de Chanel Parfum",
                        ThuongHieu = "Chanel",
                        GioiTinh = "nam",
                        DungTich = 100,
                        NongDo = "Parfum",
                        GiaBan = 4200000m,
                        SoLuongTon = 45,
                        MoTa = "Hương thơm gỗ thơm nồng nàn, sang trọng và bí ẩn dành cho quý ông thành đạt.",
                        HinhAnh = "https://images.unsplash.com/photo-1523293182086-7651a899d37f?auto=format&fit=crop&w=600&q=80",
                        TrangThai = true,
                        NgayTao = DateTime.Now
                    },
                    new SanPham
                    {
                        TenSanPham = "Sauvage Elixir",
                        ThuongHieu = "Dior",
                        GioiTinh = "nam",
                        DungTich = 60,
                        NongDo = "Elixir",
                        GiaBan = 4600000m,
                        SoLuongTon = 30,
                        MoTa = "Hương thơm đậm đà, quyền lực với sự kết hợp của gia vị cay nồng và hoa oải hương.",
                        HinhAnh = "https://images.unsplash.com/photo-1594035910387-fea47794261f?auto=format&fit=crop&w=600&q=80",
                        TrangThai = true,
                        NgayTao = DateTime.Now
                    },
                    new SanPham
                    {
                        TenSanPham = "Black Orchid Eau de Parfum",
                        ThuongHieu = "Tom Ford",
                        GioiTinh = "unisex",
                        DungTich = 100,
                        NongDo = "EDP",
                        GiaBan = 5200000m,
                        SoLuongTon = 25,
                        MoTa = "Bí ẩn, quyến rũ và xa hoa với hương hoa phong lan đen và gia vị đậm chất phương Đông.",
                        HinhAnh = "https://images.unsplash.com/photo-1547887537-6158d64c35b3?auto=format&fit=crop&w=600&q=80",
                        TrangThai = true,
                        NgayTao = DateTime.Now
                    },
                    new SanPham
                    {
                        TenSanPham = "Gucci Bloom Eau de Parfum",
                        ThuongHieu = "Gucci",
                        GioiTinh = "nu",
                        DungTich = 100,
                        NongDo = "EDP",
                        GiaBan = 3650000m,
                        SoLuongTon = 50,
                        MoTa = "Khu vườn hoa trắng ngát hương với hoa nhài Sambac và hoa huệ trắng tinh khôi.",
                        HinhAnh = "https://images.unsplash.com/photo-1588405748880-12d1d2a59f75?auto=format&fit=crop&w=600&q=80",
                        TrangThai = true,
                        NgayTao = DateTime.Now
                    },
                    new SanPham
                    {
                        TenSanPham = "Libre Eau de Parfum Intense",
                        ThuongHieu = "YSL",
                        GioiTinh = "nu",
                        DungTich = 90,
                        NongDo = "EDP",
                        GiaBan = 3900000m,
                        SoLuongTon = 40,
                        MoTa = "Tuyên ngôn tự do đầy lôi cuốn với hoa cam Morocco quyện cùng hương vani Madagascar.",
                        HinhAnh = "https://images.unsplash.com/photo-1592945403244-b3fbafd7f539?auto=format&fit=crop&w=600&q=80",
                        TrangThai = true,
                        NgayTao = DateTime.Now
                    },
                    new SanPham
                    {
                        TenSanPham = "Aventus Creed",
                        ThuongHieu = "Creed",
                        GioiTinh = "nam",
                        DungTich = 100,
                        NongDo = "EDP",
                        GiaBan = 8200000m,
                        SoLuongTon = 15,
                        MoTa = "Ông hoàng nước hoa hoàng gia Anh với hương dứa nướng khói huyền thoại.",
                        HinhAnh = "https://images.unsplash.com/photo-1585386959984-a4155224a1ad?auto=format&fit=crop&w=600&q=80",
                        TrangThai = true,
                        NgayTao = DateTime.Now
                    },
                    new SanPham
                    {
                        TenSanPham = "Baccarat Rouge 540 Extrait",
                        ThuongHieu = "Maison Francis Kurkdjian",
                        GioiTinh = "unisex",
                        DungTich = 70,
                        NongDo = "Extrait",
                        GiaBan = 9500000m,
                        SoLuongTon = 12,
                        MoTa = "Mùi hương đỉnh cao xa xỉ tỏa sáng như viên pha lê đỏ với long diên hương và hạnh nhân đắng.",
                        HinhAnh = "https://images.unsplash.com/photo-1616949755610-8c9bbc08f138?auto=format&fit=crop&w=600&q=80",
                        TrangThai = true,
                        NgayTao = DateTime.Now
                    },
                    new SanPham
                    {
                        TenSanPham = "Versace Eros Flame",
                        ThuongHieu = "Versace",
                        GioiTinh = "nam",
                        DungTich = 100,
                        NongDo = "EDP",
                        GiaBan = 2800000m,
                        SoLuongTon = 60,
                        MoTa = "Ngọn lửa đam mê rực cháy với hương cam đỏ Ý kết hợp tiêu đen nồng nhiệt.",
                        HinhAnh = "https://images.unsplash.com/photo-1541643600914-78b084683601?auto=format&fit=crop&w=600&q=80",
                        TrangThai = true,
                        NgayTao = DateTime.Now
                    }
                };

                await SanPhams.AddRangeAsync(danhSachSanPham);
                await SaveChangesAsync();
            }

            // 3. Nạp 1 đơn hàng mẫu nếu chưa có
            if (!await DonHangs.AnyAsync())
            {
                var kh = await KhachHangs.FirstOrDefaultAsync();
                var sp = await SanPhams.FirstOrDefaultAsync();

                if (kh != null && sp != null)
                {
                    var donHangMau = new DonHang
                    {
                        MaKhachHang = kh.MaKhachHang,
                        TenNguoiNhan = kh.HoTen,
                        SoDienThoai = kh.SoDienThoai,
                        DiaChiGiaoHang = kh.DiaChi,
                        TongTien = sp.GiaBan,
                        PhuongThucThanhToan = "cod",
                        TrangThaiDonHang = "cho-xac-nhan",
                        GhiChu = "Đơn hàng mẫu khởi tạo tự động",
                        NgayDatHang = DateTime.Now
                    };

                    await DonHangs.AddAsync(donHangMau);
                    await SaveChangesAsync();

                    var chiTiet = new ChiTietDonHang
                    {
                        MaDonHang = donHangMau.MaDonHang,
                        MaSanPham = sp.MaSanPham,
                        SoLuong = 1,
                        DonGia = sp.GiaBan
                    };

                    await ChiTietDonHangs.AddAsync(chiTiet);
                    await SaveChangesAsync();
                }
            }
        }
    }
}
