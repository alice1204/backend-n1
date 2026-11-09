using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using QuanLyNuocHoa.Data;
using QuanLyNuocHoa.Models;
using QuanLyNuocHoa.Models.DTOs;
using System;
using System.Threading.Tasks;

namespace QuanLyNuocHoa.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class AuthController : ControllerBase
    {
        private readonly AppDbContext _context;

        public AuthController(AppDbContext context)
        {
            _context = context;
        }

        private static string HashPassword(string password)
        {
            using var sha256 = System.Security.Cryptography.SHA256.Create();
            var bytes = sha256.ComputeHash(System.Text.Encoding.UTF8.GetBytes(password));
            return Convert.ToHexString(bytes).ToLower();
        }

        private static bool VerifyPassword(string inputPassword, string storedPassword)
        {
            if (string.IsNullOrEmpty(storedPassword) || string.IsNullOrEmpty(inputPassword)) return false;
            // Cho phép cả mật khẩu plaintext mẫu (admin123, 123456) và mật khẩu đã băm SHA256
            if (storedPassword == inputPassword) return true;
            return storedPassword.Equals(HashPassword(inputPassword), StringComparison.OrdinalIgnoreCase);
        }

        // POST: /api/auth/login
        [HttpPost("login")]
        public async Task<IActionResult> Login([FromBody] LoginRequest req)
        {
            if (string.IsNullOrWhiteSpace(req.Username) || string.IsNullOrWhiteSpace(req.Password))
            {
                return BadRequest(new { success = false, message = "Vui lòng nhập đầy đủ tên đăng nhập và mật khẩu" });
            }

            string input = req.Username.Trim().ToLower();

            // Cho phép đăng nhập bằng cả Tên đăng nhập hoặc Email theo đúng đặc tả
            var user = await _context.NguoiDungs
                .Include(u => u.KhachHang)
                .FirstOrDefaultAsync(u => u.TenDangNhap.ToLower() == input || (u.Email != null && u.Email.ToLower() == input));

            if (user == null || !VerifyPassword(req.Password.Trim(), user.MatKhau))
            {
                return Unauthorized(new { success = false, message = "Tên đăng nhập (hoặc email) hoặc mật khẩu không chính xác!" });
            }

            if (!user.TrangThai)
            {
                return Forbid();
            }

            // Cập nhật lần đăng nhập cuối
            user.LanDangNhapCuoi = DateTime.Now;
            await _context.SaveChangesAsync();

            var hoTen = user.KhachHang?.HoTen ?? user.TenDangNhap;
            var sdt = user.KhachHang?.SoDienThoai ?? "";
            var diaChi = user.KhachHang?.DiaChi ?? "";
            var maKhachHang = user.KhachHang?.MaKhachHang ?? 0;

            return Ok(new
            {
                success = true,
                message = $"Chào mừng {hoTen}!",
                user = new
                {
                    username = user.TenDangNhap,
                    hoTen = hoTen,
                    role = user.VaiTro,
                    email = user.Email ?? "",
                    sdt = sdt,
                    diaChi = diaChi,
                    maKhachHang = maKhachHang,
                    maNguoiDung = user.MaNguoiDung
                },
                redirect = user.VaiTro == "admin" ? "trang-quan-tri.html" : "trang-chu.html"
            });
        }

        // POST: /api/auth/register
        [HttpPost("register")]
        public async Task<IActionResult> Register([FromBody] RegisterRequest req)
        {
            if (string.IsNullOrWhiteSpace(req.Username) || string.IsNullOrWhiteSpace(req.Password))
            {
                return BadRequest(new { success = false, message = "Vui lòng nhập đầy đủ tên đăng nhập và mật khẩu" });
            }

            var username = req.Username.Trim();
            if (await _context.NguoiDungs.AnyAsync(u => u.TenDangNhap.ToLower() == username.ToLower()))
            {
                return BadRequest(new { success = false, message = "Tên đăng nhập đã tồn tại trên hệ thống!" });
            }

            if (!string.IsNullOrEmpty(req.Email))
            {
                string email = req.Email.Trim().ToLower();
                // Kiểm tra định dạng email theo đặc tả
                if (!System.Text.RegularExpressions.Regex.IsMatch(email, @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
                {
                    return BadRequest(new { success = false, message = "Địa chỉ email không đúng định dạng!" });
                }

                if (await _context.NguoiDungs.AnyAsync(u => u.Email != null && u.Email.ToLower() == email))
                {
                    return BadRequest(new { success = false, message = "Email đã được sử dụng bởi tài khoản khác!" });
                }
            }

            using var transaction = await _context.Database.BeginTransactionAsync();
            try
            {
                // Mật khẩu được mã hóa SHA-256 an toàn trước khi lưu vào CSDL
                var newUser = new NguoiDung
                {
                    TenDangNhap = username,
                    MatKhau = HashPassword(req.Password.Trim()),
                    Email = string.IsNullOrEmpty(req.Email) ? null : req.Email.Trim(),
                    VaiTro = "user",
                    TrangThai = true,
                    NgayTao = DateTime.Now
                };

                await _context.NguoiDungs.AddAsync(newUser);
                await _context.SaveChangesAsync();

                var newKh = new KhachHang
                {
                    HoTen = string.IsNullOrWhiteSpace(req.HoTen) ? username : req.HoTen.Trim(),
                    MaNguoiDung = newUser.MaNguoiDung,
                    SoDienThoai = req.SoDienThoai?.Trim(),
                    DiaChi = req.DiaChi?.Trim(),
                    TrangThai = true,
                    NgayDangKy = DateTime.Now
                };

                await _context.KhachHangs.AddAsync(newKh);
                await _context.SaveChangesAsync();

                await transaction.CommitAsync();

                return Ok(new
                {
                    success = true,
                    message = "Đăng ký tài khoản thành công!",
                    user = new
                    {
                        username = newUser.TenDangNhap,
                        hoTen = newKh.HoTen,
                        role = newUser.VaiTro,
                        email = newUser.Email ?? "",
                        sdt = newKh.SoDienThoai ?? "",
                        diaChi = newKh.DiaChi ?? "",
                        maKhachHang = newKh.MaKhachHang,
                        maNguoiDung = newUser.MaNguoiDung
                    }
                });
            }
            catch (Exception ex)
            {
                await transaction.RollbackAsync();
                return StatusCode(500, new { success = false, message = "Đăng ký thất bại: " + ex.Message });
            }
        }
    }
}
