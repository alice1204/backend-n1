using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using QuanLyNuocHoa.Data;
using System;
using System.Linq;
using System.Threading.Tasks;

namespace QuanLyNuocHoa.Controllers
{
    [ApiController]
    [Route("api/thong-ke")]
    public class ThongKeController : ControllerBase
    {
        private readonly AppDbContext _context;

        public ThongKeController(AppDbContext context)
        {
            _context = context;
        }

        [HttpGet]
        public async Task<IActionResult> GetThongKe()
        {
            try
            {
                var tongDoanhThu = await _context.DonHangs
                    .Where(d => d.TrangThaiDonHang == "da-giao" || d.TrangThaiDonHang == "hoan-thanh")
                    .SumAsync(d => (decimal?)d.TongTien) ?? 0m;

                // Nếu chưa có đơn giao thành công, tính tổng tiền của tất cả các đơn trừ đơn hủy
                if (tongDoanhThu == 0m)
                {
                    tongDoanhThu = await _context.DonHangs
                        .Where(d => d.TrangThaiDonHang != "da-huy")
                        .SumAsync(d => (decimal?)d.TongTien) ?? 0m;
                }

                var tongDonHang = await _context.DonHangs.CountAsync();
                var donChoXacNhan = await _context.DonHangs.CountAsync(d => d.TrangThaiDonHang == "cho-xac-nhan");
                var donDangGiao = await _context.DonHangs.CountAsync(d => d.TrangThaiDonHang == "dang-giao");
                var donHoanThanh = await _context.DonHangs.CountAsync(d => d.TrangThaiDonHang == "hoan-thanh" || d.TrangThaiDonHang == "da-giao");
                var donDaHuy = await _context.DonHangs.CountAsync(d => d.TrangThaiDonHang == "da-huy");

                var tongKhachHang = await _context.KhachHangs.CountAsync();
                var tongSanPham = await _context.SanPhams.CountAsync(sp => sp.TrangThai);
                var tongTonKho = await _context.SanPhams.Where(sp => sp.TrangThai).SumAsync(sp => (int?)sp.SoLuongTon) ?? 0;

                return Ok(new
                {
                    success = true,
                    data = new
                    {
                        tongDoanhThu = tongDoanhThu,
                        doanhThuTong = tongDoanhThu,
                        tongDonHang = tongDonHang,
                        donHangMoi = donChoXacNhan,
                        donChoXacNhan = donChoXacNhan,
                        donDangGiao = donDangGiao,
                        donHoanThanh = donHoanThanh,
                        donDaHuy = donDaHuy,
                        tongKhachHang = tongKhachHang,
                        tongSanPham = tongSanPham,
                        tongTonKho = tongTonKho
                    }
                });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { success = false, error = ex.Message });
            }
        }
    }
}
