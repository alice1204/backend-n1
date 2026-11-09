using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using QuanLyNuocHoa.Data;
using QuanLyNuocHoa.Models;
using QuanLyNuocHoa.Models.DTOs;
using System;
using System.Linq;
using System.Text.RegularExpressions;
using System.Threading.Tasks;

namespace QuanLyNuocHoa.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class SanPhamController : ControllerBase
    {
        private readonly AppDbContext _context;

        public SanPhamController(AppDbContext context)
        {
            _context = context;
        }

        private static int ParseId(string idStr)
        {
            var match = Regex.Match(idStr, @"\d+");
            return match.Success ? int.Parse(match.Value) : 0;
        }

        // GET: /api/sanpham
        [HttpGet]
        public async Task<IActionResult> GetList()
        {
            try
            {
                var products = await _context.SanPhams
                    .Where(sp => sp.TrangThai)
                    .OrderByDescending(sp => sp.MaSanPham)
                    .ToListAsync();

                var dtos = products.Select(SanPhamResponseDto.FromEntity).ToList();
                return Ok(new { success = true, data = dtos });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { success = false, error = ex.Message });
            }
        }

        // GET: /api/sanpham/{id}
        [HttpGet("{id}")]
        public async Task<IActionResult> GetById(string id)
        {
            int rawId = ParseId(id);
            var sp = await _context.SanPhams.FindAsync(rawId);
            if (sp == null)
            {
                return NotFound(new { success = false, error = "Không tìm thấy sản phẩm" });
            }

            return Ok(new { success = true, data = SanPhamResponseDto.FromEntity(sp) });
        }

        // POST: /api/sanpham
        [HttpPost]
        public async Task<IActionResult> Create([FromBody] SanPhamUpsertDto dto)
        {
            try
            {
                var ten = dto.Ten ?? dto.TenSanPham ?? "Nước hoa mới";
                var gia = dto.Gia ?? dto.GiaBan ?? 0m;
                var tonKho = dto.TonKho ?? dto.SoLuongTon ?? 0;
                var danhMuc = dto.DanhMuc ?? dto.GioiTinh ?? "unisex";

                var sp = new SanPham
                {
                    TenSanPham = ten,
                    ThuongHieu = dto.ThuongHieu ?? "Luxury",
                    GioiTinh = danhMuc,
                    DungTich = dto.DungTich ?? 100,
                    NongDo = dto.NongDo ?? "EDP",
                    GiaBan = gia,
                    SoLuongTon = tonKho,
                    MoTa = dto.MoTa ?? "",
                    HinhAnh = dto.HinhAnh ?? "https://images.unsplash.com/photo-1523293182086-7651a899d37f?auto=format&fit=crop&w=600&q=80",
                    TrangThai = true,
                    NgayTao = DateTime.Now
                };

                await _context.SanPhams.AddAsync(sp);
                await _context.SaveChangesAsync();

                return Ok(new { success = true, data = SanPhamResponseDto.FromEntity(sp) });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { success = false, error = ex.Message });
            }
        }

        // PUT: /api/sanpham/{id}
        [HttpPut("{id}")]
        public async Task<IActionResult> Update(string id, [FromBody] SanPhamUpsertDto dto)
        {
            int rawId = ParseId(id);
            var sp = await _context.SanPhams.FindAsync(rawId);
            if (sp == null)
            {
                return NotFound(new { success = false, error = "Không tìm thấy sản phẩm" });
            }

            try
            {
                if (!string.IsNullOrEmpty(dto.Ten) || !string.IsNullOrEmpty(dto.TenSanPham))
                    sp.TenSanPham = dto.Ten ?? dto.TenSanPham!;

                if (dto.ThuongHieu != null) sp.ThuongHieu = dto.ThuongHieu;
                if (dto.DanhMuc != null || dto.GioiTinh != null) sp.GioiTinh = dto.DanhMuc ?? dto.GioiTinh;
                if (dto.DungTich.HasValue) sp.DungTich = dto.DungTich.Value;
                if (dto.NongDo != null) sp.NongDo = dto.NongDo;
                if (dto.Gia.HasValue || dto.GiaBan.HasValue) sp.GiaBan = dto.Gia ?? dto.GiaBan!.Value;
                if (dto.TonKho.HasValue || dto.SoLuongTon.HasValue) sp.SoLuongTon = dto.TonKho ?? dto.SoLuongTon!.Value;
                if (dto.MoTa != null) sp.MoTa = dto.MoTa;
                if (dto.HinhAnh != null) sp.HinhAnh = dto.HinhAnh;

                if (dto.TrangThai != null)
                {
                    if (dto.TrangThai is bool b) sp.TrangThai = b;
                    else if (int.TryParse(dto.TrangThai.ToString(), out int val)) sp.TrangThai = val == 1;
                }

                await _context.SaveChangesAsync();
                return Ok(new { success = true, data = SanPhamResponseDto.FromEntity(sp) });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { success = false, error = ex.Message });
            }
        }

        // DELETE: /api/sanpham/{id}
        [HttpDelete("{id}")]
        public async Task<IActionResult> Delete(string id)
        {
            int rawId = ParseId(id);
            var sp = await _context.SanPhams.FindAsync(rawId);
            if (sp == null)
            {
                return NotFound(new { success = false, message = "Không tìm thấy sản phẩm cần xóa." });
            }

            try
            {
                // Kiểm tra theo đặc tả: sản phẩm đang nằm trong đơn hàng chưa xử lý => không cho phép xóa
                bool inActiveOrders = await _context.ChiTietDonHangs
                    .Include(ct => ct.DonHang)
                    .AnyAsync(ct => ct.MaSanPham == rawId && ct.DonHang != null &&
                        (ct.DonHang.TrangThaiDonHang == "cho-xac-nhan" || ct.DonHang.TrangThaiDonHang == "dang-giao" || ct.DonHang.TrangThaiDonHang == "dang-xu-ly"));

                if (inActiveOrders)
                {
                    return BadRequest(new { success = false, message = "Không thể xóa: Sản phẩm đang nằm trong các đơn hàng chưa xử lý hoặc đang giao!" });
                }

                // Nếu sản phẩm đã có trong đơn hàng lịch sử thì chuyển sang ẩn (Soft Delete), nếu chưa có thì xóa hoàn toàn
                bool hasOrders = await _context.ChiTietDonHangs.AnyAsync(ct => ct.MaSanPham == rawId);
                if (hasOrders)
                {
                    sp.TrangThai = false;
                }
                else
                {
                    _context.SanPhams.Remove(sp);
                }

                await _context.SaveChangesAsync();
                return Ok(new { success = true, message = "Xóa sản phẩm thành công" });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { success = false, message = "Lỗi khi xóa sản phẩm: " + ex.Message });
            }
        }
    }
}
