using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using QuanLyNuocHoa.Data;
using QuanLyNuocHoa.Models;
using QuanLyNuocHoa.Models.DTOs;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text.RegularExpressions;
using System.Threading.Tasks;

namespace QuanLyNuocHoa.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class DonHangController : ControllerBase
    {
        private readonly AppDbContext _context;

        public DonHangController(AppDbContext context)
        {
            _context = context;
        }

        private static int ParseId(string idStr)
        {
            var match = Regex.Match(idStr, @"\d+");
            return match.Success ? int.Parse(match.Value) : 0;
        }

        // GET: /api/donhang
        [HttpGet]
        public async Task<IActionResult> GetList()
        {
            try
            {
                var orders = await _context.DonHangs
                    .Include(d => d.KhachHang)
                        .ThenInclude(k => k!.NguoiDung)
                    .Include(d => d.ChiTietDonHangs)
                        .ThenInclude(ct => ct.SanPham)
                    .OrderByDescending(d => d.MaDonHang)
                    .ToListAsync();

                var dtos = orders.Select(d => new DonHangResponseDto
                {
                    Id = "DH" + d.MaDonHang.ToString("D3"),
                    RawId = d.MaDonHang,
                    MaKhachHang = d.MaKhachHang,
                    MaNguoiDung = d.KhachHang?.MaNguoiDung,
                    NgayDat = d.NgayDatHang.ToString("yyyy-MM-dd HH:mm:ss"),
                    TongTien = d.TongTien,
                    TrangThai = d.TrangThaiDonHang,
                    PhuongThuc = d.PhuongThucThanhToan ?? "cod",
                    GhiChu = d.GhiChu ?? "",
                    Username = d.KhachHang?.NguoiDung?.TenDangNhap,
                    KhachHang = new KhachHangInfoDto
                    {
                        HoTen = !string.IsNullOrWhiteSpace(d.TenNguoiNhan) && d.TenNguoiNhan != "Khách hàng"
                                ? d.TenNguoiNhan
                                : (d.KhachHang?.HoTen ?? "Khách hàng"),
                        Sdt = !string.IsNullOrWhiteSpace(d.SoDienThoai) ? d.SoDienThoai : (d.KhachHang?.SoDienThoai ?? ""),
                        DiaChi = !string.IsNullOrWhiteSpace(d.DiaChiGiaoHang) ? d.DiaChiGiaoHang : (d.KhachHang?.DiaChi ?? ""),
                        GhiChu = d.GhiChu ?? ""
                    },
                    SanPham = d.ChiTietDonHangs.Select(ct => new OrderItemDto
                    {
                        Id = "SP" + ct.MaSanPham.ToString("D3"),
                        RawId = ct.MaSanPham,
                        Ten = ct.SanPham?.TenSanPham ?? "Sản phẩm #" + ct.MaSanPham,
                        SoLuong = ct.SoLuong,
                        Gia = ct.DonGia,
                        DungTich = (ct.SanPham?.DungTich != null ? ct.SanPham.DungTich + "ml" : "100ml") + " | Full Box Chính Hãng",
                        HinhAnh = ct.SanPham?.HinhAnh
                    }).ToList()
                }).ToList();

                return Ok(new { success = true, data = dtos });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { success = false, error = ex.Message });
            }
        }

        // GET: /api/donhang/{id}
        [HttpGet("{id}")]
        public async Task<IActionResult> GetById(string id)
        {
            int rawId = ParseId(id);
            var d = await _context.DonHangs
                .Include(o => o.KhachHang)
                    .ThenInclude(k => k!.NguoiDung)
                .Include(o => o.ChiTietDonHangs)
                    .ThenInclude(ct => ct.SanPham)
                .FirstOrDefaultAsync(o => o.MaDonHang == rawId);

            if (d == null)
            {
                return NotFound(new { success = false, error = "Không tìm thấy đơn hàng" });
            }

            var dto = new DonHangResponseDto
            {
                Id = "DH" + d.MaDonHang.ToString("D3"),
                RawId = d.MaDonHang,
                MaKhachHang = d.MaKhachHang,
                MaNguoiDung = d.KhachHang?.MaNguoiDung,
                NgayDat = d.NgayDatHang.ToString("yyyy-MM-dd HH:mm:ss"),
                TongTien = d.TongTien,
                TrangThai = d.TrangThaiDonHang,
                PhuongThuc = d.PhuongThucThanhToan ?? "cod",
                GhiChu = d.GhiChu ?? "",
                Username = d.KhachHang?.NguoiDung?.TenDangNhap,
                KhachHang = new KhachHangInfoDto
                {
                    HoTen = !string.IsNullOrWhiteSpace(d.TenNguoiNhan) && d.TenNguoiNhan != "Khách hàng"
                            ? d.TenNguoiNhan
                            : (d.KhachHang?.HoTen ?? "Khách hàng"),
                    Sdt = !string.IsNullOrWhiteSpace(d.SoDienThoai) ? d.SoDienThoai : (d.KhachHang?.SoDienThoai ?? ""),
                    DiaChi = !string.IsNullOrWhiteSpace(d.DiaChiGiaoHang) ? d.DiaChiGiaoHang : (d.KhachHang?.DiaChi ?? ""),
                    GhiChu = d.GhiChu ?? ""
                },
                SanPham = d.ChiTietDonHangs.Select(ct => new OrderItemDto
                {
                    Id = "SP" + ct.MaSanPham.ToString("D3"),
                    RawId = ct.MaSanPham,
                    Ten = ct.SanPham?.TenSanPham ?? "Sản phẩm #" + ct.MaSanPham,
                    SoLuong = ct.SoLuong,
                    Gia = ct.DonGia,
                    DungTich = (ct.SanPham?.DungTich != null ? ct.SanPham.DungTich + "ml" : "100ml") + " | Full Box Chính Hãng",
                    HinhAnh = ct.SanPham?.HinhAnh
                }).ToList()
            };

            return Ok(new { success = true, data = dto });
        }

        // POST: /api/donhang
        [HttpPost]
        public async Task<IActionResult> Create([FromBody] DonHangCreateDto dto)
        {
            var cartItems = (dto.GioHang != null && dto.GioHang.Any()) ? dto.GioHang : dto.SanPham;
            if (cartItems == null || !cartItems.Any())
            {
                return BadRequest(new { success = false, message = "Giỏ hàng phải có ít nhất một sản phẩm!" });
            }

            // KIỂM TRA TỒN KHO TRƯỚC KHI TẠO ĐƠN THEO ĐẶC TẢ
            foreach (var item in cartItems)
            {
                int spId = item.RawId ?? ParseId(item.Id ?? "0");
                if (spId <= 0)
                {
                    return BadRequest(new { success = false, message = "Mã sản phẩm trong giỏ hàng không hợp lệ." });
                }

                if (item.SoLuong <= 0)
                {
                    return BadRequest(new { success = false, message = $"Số lượng đặt của sản phẩm '{item.Ten}' phải lớn hơn 0." });
                }

                var spCheck = await _context.SanPhams.FindAsync(spId);
                if (spCheck == null || !spCheck.TrangThai)
                {
                    return BadRequest(new { success = false, message = $"Sản phẩm '{item.Ten ?? spId.ToString()}' không tồn tại hoặc đã ngừng kinh doanh." });
                }

                if (spCheck.SoLuongTon < item.SoLuong)
                {
                    return BadRequest(new
                    {
                        success = false,
                        message = $"Sản phẩm '{spCheck.TenSanPham}' chỉ còn {spCheck.SoLuongTon} chai trong kho, không đủ số lượng bạn yêu cầu ({item.SoLuong} chai)!"
                    });
                }
            }

            // Sử dụng Transaction để đảm bảo tính nhất quán (ACID)
            using var transaction = await _context.Database.BeginTransactionAsync();
            try
            {
                // Trích xuất thông tin khách hàng từ cả dạng phẳng hoặc lồng nhau (khachHang)
                string hoTen = !string.IsNullOrWhiteSpace(dto.HoTen) ? dto.HoTen 
                             : (!string.IsNullOrWhiteSpace(dto.KhachHang?.HoTen) ? dto.KhachHang.HoTen : "");
                string sdt = !string.IsNullOrWhiteSpace(dto.Sdt) ? dto.Sdt 
                           : (!string.IsNullOrWhiteSpace(dto.KhachHang?.Sdt) ? dto.KhachHang.Sdt : "");
                string diaChi = !string.IsNullOrWhiteSpace(dto.DiaChi) ? dto.DiaChi 
                              : (!string.IsNullOrWhiteSpace(dto.KhachHang?.DiaChi) ? dto.KhachHang.DiaChi : "");
                string ghiChu = !string.IsNullOrWhiteSpace(dto.GhiChu) ? dto.GhiChu 
                              : (dto.KhachHang?.GhiChu ?? "");
                string phuongThuc = !string.IsNullOrWhiteSpace(dto.PhuongThuc) ? dto.PhuongThuc 
                                  : (!string.IsNullOrWhiteSpace(dto.PhuongThucThanhToan) ? dto.PhuongThucThanhToan : "cod");

                // 1. Tìm hoặc liên kết khách hàng
                int? maKhachHang = dto.MaKhachHang;
                KhachHang? khachHangEntity = null;

                if (maKhachHang.HasValue && maKhachHang.Value > 0)
                {
                    khachHangEntity = await _context.KhachHangs.Include(k => k.NguoiDung).FirstOrDefaultAsync(k => k.MaKhachHang == maKhachHang.Value);
                }

                if (khachHangEntity == null && !string.IsNullOrEmpty(dto.Username))
                {
                    var user = await _context.NguoiDungs.Include(u => u.KhachHang).FirstOrDefaultAsync(u => u.TenDangNhap.ToLower() == dto.Username.ToLower());
                    if (user != null)
                    {
                        if (user.KhachHang != null)
                        {
                            khachHangEntity = user.KhachHang;
                            maKhachHang = khachHangEntity.MaKhachHang;
                        }
                        else
                        {
                            khachHangEntity = new KhachHang
                            {
                                HoTen = !string.IsNullOrWhiteSpace(hoTen) ? hoTen : user.TenDangNhap,
                                MaNguoiDung = user.MaNguoiDung,
                                SoDienThoai = sdt,
                                DiaChi = diaChi,
                                TrangThai = true,
                                NgayDangKy = DateTime.Now
                            };
                            await _context.KhachHangs.AddAsync(khachHangEntity);
                            await _context.SaveChangesAsync();
                            maKhachHang = khachHangEntity.MaKhachHang;
                        }
                    }
                }

                if (khachHangEntity == null && !string.IsNullOrEmpty(sdt))
                {
                    khachHangEntity = await _context.KhachHangs.Include(k => k.NguoiDung).FirstOrDefaultAsync(k => k.SoDienThoai == sdt);
                    if (khachHangEntity != null)
                    {
                        maKhachHang = khachHangEntity.MaKhachHang;
                    }
                }

                if (khachHangEntity != null)
                {
                    if (string.IsNullOrWhiteSpace(hoTen) || hoTen == "Khách hàng")
                    {
                        hoTen = khachHangEntity.HoTen;
                    }
                    if (string.IsNullOrWhiteSpace(sdt))
                    {
                        sdt = khachHangEntity.SoDienThoai ?? "";
                    }
                    else if (string.IsNullOrWhiteSpace(khachHangEntity.SoDienThoai))
                    {
                        khachHangEntity.SoDienThoai = sdt;
                    }

                    if (string.IsNullOrWhiteSpace(diaChi))
                    {
                        diaChi = khachHangEntity.DiaChi ?? "";
                    }
                    else if (string.IsNullOrWhiteSpace(khachHangEntity.DiaChi))
                    {
                        khachHangEntity.DiaChi = diaChi;
                    }
                    await _context.SaveChangesAsync();
                }
                else if (!string.IsNullOrEmpty(sdt) || !string.IsNullOrEmpty(hoTen))
                {
                    var newKh = new KhachHang
                    {
                        HoTen = !string.IsNullOrWhiteSpace(hoTen) ? hoTen : "Khách hàng",
                        SoDienThoai = sdt,
                        DiaChi = diaChi,
                        TrangThai = true,
                        NgayDangKy = DateTime.Now
                    };
                    await _context.KhachHangs.AddAsync(newKh);
                    await _context.SaveChangesAsync();
                    maKhachHang = newKh.MaKhachHang;
                    khachHangEntity = newKh;
                }

                // 2. Tính tổng tiền và tạo đơn hàng
                decimal tongTien = dto.TongTien;
                if (tongTien <= 0)
                {
                    tongTien = cartItems.Sum(item => item.Gia * item.SoLuong);
                }

                var donHang = new DonHang
                {
                    MaKhachHang = maKhachHang,
                    TenNguoiNhan = !string.IsNullOrWhiteSpace(hoTen) ? hoTen : "Khách hàng",
                    SoDienThoai = sdt,
                    DiaChiGiaoHang = diaChi,
                    TongTien = tongTien,
                    PhuongThucThanhToan = phuongThuc,
                    TrangThaiDonHang = "cho-xac-nhan",
                    GhiChu = ghiChu,
                    NgayDatHang = DateTime.Now
                };

                await _context.DonHangs.AddAsync(donHang);
                await _context.SaveChangesAsync();

                // 3. Thêm chi tiết đơn hàng và trừ số lượng tồn kho
                foreach (var item in cartItems)
                {
                    int spId = item.RawId ?? ParseId(item.Id ?? "0");
                    var sp = await _context.SanPhams.FindAsync(spId);
                    if (sp != null)
                    {
                        // Giảm số lượng tồn kho theo đúng số lượng đặt
                        sp.SoLuongTon = Math.Max(0, sp.SoLuongTon - item.SoLuong);

                        var chiTiet = new ChiTietDonHang
                        {
                            MaDonHang = donHang.MaDonHang,
                            MaSanPham = spId,
                            SoLuong = item.SoLuong,
                            DonGia = item.Gia > 0 ? item.Gia : sp.GiaBan
                        };
                        await _context.ChiTietDonHangs.AddAsync(chiTiet);
                    }
                }

                await _context.SaveChangesAsync();
                await transaction.CommitAsync();

                string? resolvedUsername = dto.Username ?? khachHangEntity?.NguoiDung?.TenDangNhap;

                var responseDto = new DonHangResponseDto
                {
                    Id = "DH" + donHang.MaDonHang.ToString("D3"),
                    RawId = donHang.MaDonHang,
                    MaKhachHang = donHang.MaKhachHang,
                    MaNguoiDung = khachHangEntity?.MaNguoiDung,
                    NgayDat = donHang.NgayDatHang.ToString("yyyy-MM-dd HH:mm:ss"),
                    TongTien = donHang.TongTien,
                    TrangThai = donHang.TrangThaiDonHang,
                    PhuongThuc = donHang.PhuongThucThanhToan ?? "cod",
                    GhiChu = donHang.GhiChu,
                    Username = resolvedUsername,
                    KhachHang = new KhachHangInfoDto
                    {
                        HoTen = donHang.TenNguoiNhan,
                        Sdt = donHang.SoDienThoai,
                        DiaChi = donHang.DiaChiGiaoHang,
                        GhiChu = donHang.GhiChu
                    },
                    SanPham = cartItems
                };

                return Ok(new { success = true, data = responseDto });
            }
            catch (Exception ex)
            {
                await transaction.RollbackAsync();
                return StatusCode(500, new { success = false, message = "Lỗi khi tạo đơn hàng: " + ex.Message });
            }
        }

        // PUT: /api/donhang/{id}/trang-thai
        [HttpPut("{id}/trang-thai")]
        public async Task<IActionResult> UpdateTrangThai(string id, [FromBody] UpdateTrangThaiDto dto)
        {
            int rawId = ParseId(id);
            var order = await _context.DonHangs.FindAsync(rawId);
            if (order == null)
            {
                return NotFound(new { success = false, error = "Không tìm thấy đơn hàng" });
            }

            if (!string.IsNullOrEmpty(dto.TrangThai))
            {
                string oldStatus = (order.TrangThaiDonHang ?? "").ToLower();
                string newStatus = dto.TrangThai.ToLower();
                bool isNowCancelled = newStatus == "da-huy" || newStatus == "đã hủy";
                bool wasCancelled = oldStatus == "da-huy" || oldStatus == "đã hủy";

                // Hoàn lại số lượng tồn kho nếu đơn bị hủy
                if (isNowCancelled && !wasCancelled)
                {
                    var details = await _context.ChiTietDonHangs.Where(ct => ct.MaDonHang == rawId).ToListAsync();
                    foreach (var item in details)
                    {
                        var sp = await _context.SanPhams.FindAsync(item.MaSanPham);
                        if (sp != null)
                        {
                            sp.SoLuongTon += item.SoLuong;
                        }
                    }
                }
                // Trừ lại tồn kho nếu đơn được khôi phục từ đã hủy sang trạng thái khác
                else if (!isNowCancelled && wasCancelled)
                {
                    var details = await _context.ChiTietDonHangs.Where(ct => ct.MaDonHang == rawId).ToListAsync();
                    foreach (var item in details)
                    {
                        var sp = await _context.SanPhams.FindAsync(item.MaSanPham);
                        if (sp != null)
                        {
                            sp.SoLuongTon = Math.Max(0, sp.SoLuongTon - item.SoLuong);
                        }
                    }
                }

                order.TrangThaiDonHang = dto.TrangThai;
                await _context.SaveChangesAsync();
                return Ok(new { success = true, message = "Cập nhật trạng thái thành công" });
            }

            return BadRequest(new { success = false, error = "Trạng thái mới không hợp lệ" });
        }

        // POST: /api/donhang/{id}/huy (CHỨC NĂNG KHÁCH HÀNG HỦY ĐƠN THEO ĐẶC TẢ)
        [HttpPost("{id}/huy")]
        public async Task<IActionResult> CancelOrder(string id)
        {
            int rawId = ParseId(id);
            var order = await _context.DonHangs.FindAsync(rawId);
            if (order == null)
            {
                return NotFound(new { success = false, message = "Không tìm thấy đơn hàng." });
            }

            string currentStatus = (order.TrangThaiDonHang ?? "").ToLower();

            // Rẽ nhánh: Đơn hàng đang được giao hàng hoặc đã hoàn tất => không cho phép hủy
            if (currentStatus == "dang-giao" || currentStatus == "hoan-thanh" || currentStatus == "da-giao" || currentStatus.Contains("giao"))
            {
                return BadRequest(new { success = false, message = "Đơn hàng đang trong quá trình vận chuyển hoặc đã giao thành công, không thể hủy đơn!" });
            }

            if (currentStatus == "da-huy" || currentStatus.Contains("hủy"))
            {
                return BadRequest(new { success = false, message = "Đơn hàng này đã ở trạng thái Đã hủy trước đó." });
            }

            using var transaction = await _context.Database.BeginTransactionAsync();
            try
            {
                // 1. Cập nhật trạng thái sang "da-huy"
                order.TrangThaiDonHang = "da-huy";
                string cancelLog = $"[Khách hủy đơn: {DateTime.Now:dd/MM/yyyy HH:mm:ss}]";
                order.GhiChu = string.IsNullOrEmpty(order.GhiChu) ? cancelLog : $"{order.GhiChu} {cancelLog}";

                // 2. Hoàn lại số lượng tồn kho cho các sản phẩm trong đơn hàng
                var details = await _context.ChiTietDonHangs.Where(ct => ct.MaDonHang == rawId).ToListAsync();
                foreach (var item in details)
                {
                    var sp = await _context.SanPhams.FindAsync(item.MaSanPham);
                    if (sp != null)
                    {
                        sp.SoLuongTon += item.SoLuong;
                    }
                }

                await _context.SaveChangesAsync();
                await transaction.CommitAsync();

                return Ok(new
                {
                    success = true,
                    message = $"Đã hủy thành công đơn hàng #{order.MaDonHang:D3} và hoàn lại số lượng tồn kho!"
                });
            }
            catch (Exception ex)
            {
                await transaction.RollbackAsync();
                return StatusCode(500, new { success = false, message = "Lỗi khi hủy đơn hàng: " + ex.Message });
            }
        }
    }
}
