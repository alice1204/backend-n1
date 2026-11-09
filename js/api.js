/* ==========================================================================
   MODULE KẾT NỐI API VÀ CSDL SQL SERVER (API CLIENT) - LUXURY PERFUME STORE
   ========================================================================== */

const API_CONFIG = {
    // Tự động xác định URL: nếu mở qua http:// thì dùng origin, nếu mở file:// thì dùng localhost:3000
    baseUrl: (window.location.protocol.startsWith('http')) ? window.location.origin : 'http://localhost:3000',
    timeout: 5000
};

// Trạng thái kết nối SQL Server
let isSqlServerOnline = false;

// Hàm kiểm tra trạng thái máy chủ Backend & SQL Server
async function kiemTraKetNoiSqlServer() {
    try {
        const controller = new AbortController();
        const timeoutId = setTimeout(() => controller.abort(), API_CONFIG.timeout);

        const res = await fetch(`${API_CONFIG.baseUrl}/api/health`, {
            signal: controller.signal
        });
        clearTimeout(timeoutId);

        if (!res.ok) throw new Error('Mã phản hồi: ' + res.status);
        const data = await res.json();
        isSqlServerOnline = !!(data.status === 'ok' && data.dbConnected);
        
        capNhatBadgeKetNoi(isSqlServerOnline, data.dbConnected ? 'Đã kết nối SQL Server' : 'SQL Server chưa bật (Kiểm tra .env)');
        return isSqlServerOnline;
    } catch (e) {
        isSqlServerOnline = false;
        capNhatBadgeKetNoi(false, 'Chế độ Offline (Chưa chạy server.js)');
        return false;
    }
}

// Cập nhật giao diện huy hiệu trạng thái kết nối CSDL
function capNhatBadgeKetNoi(isOnline, message) {
    let badge = document.getElementById('sql-connection-badge');
    if (!badge) {
        badge = document.createElement('div');
        badge.id = 'sql-connection-badge';
        badge.style.cssText = `
            position: fixed;
            bottom: 12px;
            right: 12px;
            z-index: 99999;
            padding: 7px 14px;
            border-radius: 20px;
            font-size: 12px;
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 6px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.25);
            transition: all 0.3s ease;
            cursor: pointer;
        `;
        document.body.appendChild(badge);

        badge.onclick = () => {
            if (!isOnline) {
                alert('HƯỚNG DẪN KẾT NỐI SQL SERVER:\n1. Mở file .env và cấu hình đúng mật khẩu sa của SQL Server.\n2. Chạy file start.bat hoặc lệnh "npm start" trong terminal.\n3. Máy chủ sẽ tự động kết nối và tạo bảng trên SQL Server.');
            } else {
                alert('HỆ THỐNG ĐÃ KẾT NỐI VỚI MICROSOFT SQL SERVER!\nMọi thao tác sản phẩm, đơn hàng và tài khoản đều đang lưu trực tiếp vào CSDL SQL Server.');
            }
        };
    }

    if (isOnline) {
        badge.style.background = '#064e3b';
        badge.style.color = '#a7f3d0';
        badge.style.border = '1px solid #059669';
        badge.innerHTML = `<span style="display:inline-block; width:8px; height:8px; border-radius:50%; background:#10b981;"></span> SQL Server Online`;
        badge.title = 'CSDL SQL Server đang hoạt động tốt (Click để xem chi tiết)';
    } else {
        badge.style.background = '#451a03';
        badge.style.color = '#fde68a';
        badge.style.border = '1px solid #b45309';
        badge.innerHTML = `<span style="display:inline-block; width:8px; height:8px; border-radius:50%; background:#f59e0b;"></span> Chế độ Offline (Chưa chạy SQL Server)`;
        badge.title = 'Chưa kết nối SQL Server. Click để xem hướng dẫn bật';
    }
}

// ----------------------------------------------------
// CÁC HÀM GỌI API SẢN PHẨM
// ----------------------------------------------------

async function apiLayDanhSachSanPham() {
    try {
        const res = await fetch(`${API_CONFIG.baseUrl}/api/sanpham`);
        if (!res.ok) throw new Error('Lỗi fetch sản phẩm');
        const json = await res.json();
        if (json.success && Array.isArray(json.data)) {
            // Đồng bộ luôn vào LocalStorage làm bản cache
            luuDanhSachSanPham(json.data);
            return json.data;
        }
    } catch (err) {
        console.warn('apiLayDanhSachSanPham thất bại, dùng LocalStorage:', err.message);
    }
    return getDanhSachSanPham();
}

async function apiThemSanPham(duLieu) {
    if (isSqlServerOnline) {
        try {
            const res = await fetch(`${API_CONFIG.baseUrl}/api/sanpham`, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify(duLieu)
            });
            const json = await res.json();
            if (json.success && json.data) {
                // Thêm vào local cache
                themSanPham(json.data);
                return { success: true, data: json.data };
            }
            return { success: false, message: json.error };
        } catch (err) {
            console.error('Lỗi apiThemSanPham:', err);
        }
    }
    // Fallback nếu offline
    const spMoi = themSanPham(duLieu);
    return { success: true, data: spMoi };
}

async function apiSuaSanPham(id, duLieu) {
    if (isSqlServerOnline) {
        try {
            const res = await fetch(`${API_CONFIG.baseUrl}/api/sanpham/${id}`, {
                method: 'PUT',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify(duLieu)
            });
            const json = await res.json();
            if (json.success && json.data) {
                suaSanPham(id, json.data);
                return { success: true, data: json.data };
            }
            return { success: false, message: json.error };
        } catch (err) {
            console.error('Lỗi apiSuaSanPham:', err);
        }
    }
    // Fallback
    const sp = suaSanPham(id, duLieu);
    return { success: !!sp, data: sp };
}

async function apiXoaSanPham(id) {
    if (isSqlServerOnline) {
        try {
            const res = await fetch(`${API_CONFIG.baseUrl}/api/sanpham/${id}`, {
                method: 'DELETE'
            });
            const json = await res.json();
            if (json.success) {
                xoaSanPham(id);
                return { success: true };
            }
            return { success: false, message: json.error };
        } catch (err) {
            console.error('Lỗi apiXoaSanPham:', err);
        }
    }
    // Fallback
    const ok = xoaSanPham(id);
    return { success: ok };
}

// ----------------------------------------------------
// CÁC HÀM GỌI API ĐƠN HÀNG
// ----------------------------------------------------

async function apiLayDanhSachDonHang(locTheoUser = false) {
    if (isSqlServerOnline) {
        try {
            const res = await fetch(`${API_CONFIG.baseUrl}/api/donhang`);
            if (res.ok) {
                const json = await res.json();
                if (json.success && Array.isArray(json.data)) {
                    const normalizedList = json.data.map(o => {
                        const code = o.maDon || o.id || ('DH' + String(o.rawId || 1).padStart(3, '0'));
                        return {
                            ...o,
                            maDon: code,
                            id: code,
                            phuongThucThanhToan: o.phuongThucThanhToan || o.phuongThuc || 'COD - Thanh toán khi nhận hàng',
                            sanPham: (o.sanPham || []).map(sp => ({
                                ...sp,
                                donGia: Number(sp.donGia ?? sp.gia) || 0,
                                gia: Number(sp.gia ?? sp.donGia) || 0,
                                dungTich: sp.dungTich || '100ml | Full Box Chính Hãng'
                            }))
                        };
                    });
                    luuDanhSachDonHang(normalizedList, false);
                    if (locTheoUser) {
                        const currentUser = getNguoiDungHienTai();
                        if (currentUser && currentUser.role !== 'admin') {
                            return normalizedList.filter(o => 
                                (currentUser.username && o.username && o.username.toLowerCase() === currentUser.username.toLowerCase()) ||
                                (currentUser.maKhachHang && o.maKhachHang && Number(o.maKhachHang) === Number(currentUser.maKhachHang)) ||
                                (currentUser.sdt && o.khachHang && o.khachHang.sdt && o.khachHang.sdt.trim() === currentUser.sdt.trim()) ||
                                (currentUser.hoTen && o.khachHang && o.khachHang.hoTen && o.khachHang.hoTen.toLowerCase() === currentUser.hoTen.toLowerCase())
                            );
                        }
                    }
                    return normalizedList;
                }
            }
        } catch (err) {
            console.warn('apiLayDanhSachDonHang thất bại, dùng LocalStorage:', err.message);
        }
    }
    return getDanhSachDonHang(locTheoUser);
}

async function apiLayChiTietDonHang(maDon) {
    if (!maDon) return null;
    const cleanId = String(maDon).trim().replace(/^#/, '');
    const rawId = parseInt(cleanId.replace(/\D/g, ''), 10) || cleanId;

    if (isSqlServerOnline) {
        try {
            const res = await fetch(`${API_CONFIG.baseUrl}/api/donhang/${rawId}`);
            if (res.ok) {
                const json = await res.json();
                if (json.success && json.data) {
                    const o = json.data;
                    const code = o.maDon || o.id || ('DH' + String(o.rawId || 1).padStart(3, '0'));
                    return {
                        ...o,
                        maDon: code,
                        id: code,
                        phuongThucThanhToan: o.phuongThucThanhToan || o.phuongThuc || 'COD - Thanh toán khi nhận hàng',
                        sanPham: (o.sanPham || []).map(sp => ({
                            ...sp,
                            donGia: Number(sp.donGia ?? sp.gia) || 0,
                            gia: Number(sp.gia ?? sp.donGia) || 0,
                            dungTich: sp.dungTich || '100ml | Full Box Chính Hãng'
                        }))
                    };
                }
            }
        } catch (err) {
            console.warn('apiLayChiTietDonHang thất bại, dùng fallback LocalStorage:', err);
        }
    }
    return getDonHangTheoMa(maDon);
}

async function apiTaoDonHangMoi(thongTinDon) {
    if (isSqlServerOnline) {
        try {
            const currentUser = getNguoiDungHienTai();
            const kh = thongTinDon.khachHang || {};
            const payload = {
                ...thongTinDon,
                hoTen: thongTinDon.hoTen || kh.hoTen || (currentUser ? currentUser.hoTen : 'Khách hàng'),
                sdt: thongTinDon.sdt || kh.sdt || (currentUser ? currentUser.sdt : ''),
                diaChi: thongTinDon.diaChi || kh.diaChi || (currentUser ? currentUser.diaChi : ''),
                ghiChu: thongTinDon.ghiChu || kh.ghiChu || '',
                phuongThuc: thongTinDon.phuongThuc || thongTinDon.phuongThucThanhToan || 'cod',
                phuongThucThanhToan: thongTinDon.phuongThucThanhToan || thongTinDon.phuongThuc || 'cod',
                username: currentUser ? currentUser.username : (thongTinDon.username || 'guest'),
                maKhachHang: currentUser ? currentUser.maKhachHang : null,
                maNguoiDung: currentUser ? currentUser.maNguoiDung : null
            };

            const res = await fetch(`${API_CONFIG.baseUrl}/api/donhang`, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify(payload)
            });
            const json = await res.json();
            if (json.success && json.data) {
                const code = json.data.maDon || json.data.id || ('DH' + String(json.data.rawId || 1).padStart(3, '0'));
                const normalizedOrder = {
                    ...json.data,
                    maDon: code,
                    id: code,
                    phuongThucThanhToan: json.data.phuongThucThanhToan || json.data.phuongThuc || 'COD - Thanh toán khi nhận hàng',
                    sanPham: (json.data.sanPham || []).map(sp => ({
                        ...sp,
                        donGia: Number(sp.donGia ?? sp.gia) || 0,
                        gia: Number(sp.gia ?? sp.donGia) || 0,
                        dungTich: sp.dungTich || '100ml | Full Box Chính Hãng'
                    }))
                };
                // Thêm vào danh sách local
                const list = getDanhSachDonHang(false);
                list.unshift(normalizedOrder);
                luuDanhSachDonHang(list);
                return normalizedOrder;
            }
        } catch (err) {
            console.error('Lỗi apiTaoDonHangMoi, fallback sang LocalStorage:', err);
        }
    }
    return taoDonHangMoi(thongTinDon);
}

async function apiCapNhatTrangThaiDonHang(maDon, trangThaiMoi) {
    if (isSqlServerOnline) {
        try {
            const rawId = parseInt(String(maDon).replace(/\D/g, ''), 10);
            const res = await fetch(`${API_CONFIG.baseUrl}/api/donhang/${rawId}/trang-thai`, {
                method: 'PUT',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ trangThai: trangThaiMoi })
            });
            const json = await res.json();
            if (json.success) {
                capNhatTrangThaiDonHang(maDon, trangThaiMoi);
                return true;
            }
        } catch (err) {
            console.error('Lỗi apiCapNhatTrangThaiDonHang:', err);
        }
    }
    return !!capNhatTrangThaiDonHang(maDon, trangThaiMoi);
}

// Chức năng Khách hàng Hủy đơn hàng theo đặc tả
async function apiHuyDonHang(maDon) {
    if (isSqlServerOnline) {
        try {
            const rawId = parseInt(String(maDon).replace(/\D/g, ''), 10);
            const res = await fetch(`${API_CONFIG.baseUrl}/api/donhang/${rawId}/huy`, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' }
            });
            const json = await res.json();
            if (json.success) {
                capNhatTrangThaiDonHang(maDon, 'da-huy');
                return { success: true, message: json.message };
            }
            return { success: false, message: json.message || json.error };
        } catch (err) {
            console.error('Lỗi apiHuyDonHang:', err);
            return { success: false, message: 'Lỗi mạng khi gửi yêu cầu hủy đơn!' };
        }
    }
    // Fallback local
    const ok = capNhatTrangThaiDonHang(maDon, 'da-huy');
    return { success: !!ok, message: 'Đã hủy đơn hàng thành công (chế độ offline)!' };
}

// ----------------------------------------------------
// CÁC HÀM GỌI API XÁC THỰC (AUTH)
// ----------------------------------------------------

async function apiDangNhap(username, password) {
    // 1. Nếu là Admin Master local cố định
    const adminCfg = getAdminConfig();
    if (username.trim() === adminCfg.username && password.trim() === adminCfg.password) {
        return dangNhap(username, password);
    }

    // 2. Thử gọi API SQL Server
    if (isSqlServerOnline) {
        try {
            const res = await fetch(`${API_CONFIG.baseUrl}/api/auth/login`, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ username, password })
            });
            const json = await res.json();
            if (json.success && json.user) {
                setNguoiDungHienTai(json.user);
                return {
                    success: true,
                    message: json.message || `Chào mừng ${json.user.hoTen}!`,
                    user: json.user,
                    redirect: json.redirect
                };
            } else {
                return {
                    success: false,
                    message: json.message || 'Tên đăng nhập hoặc mật khẩu không chính xác!'
                };
            }
        } catch (err) {
            console.warn('Lỗi API Login, dùng kiểm tra local:', err);
        }
    }

    // 3. Fallback kiểm tra dữ liệu local
    return dangNhap(username, password);
}

async function apiDangKy(thongTin) {
    if (isSqlServerOnline) {
        try {
            const res = await fetch(`${API_CONFIG.baseUrl}/api/auth/register`, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify(thongTin)
            });
            const json = await res.json();
            if (json.success && json.user) {
                setNguoiDungHienTai(json.user);
                return {
                    success: true,
                    message: json.message || 'Đăng ký tài khoản thành công!',
                    user: json.user
                };
            } else {
                return {
                    success: false,
                    message: json.message || 'Đăng ký không thành công'
                };
            }
        } catch (err) {
            console.warn('Lỗi API Register, fallback sang local:', err);
        }
    }
    return dangKy(thongTin);
}

// ----------------------------------------------------
// CÁC HÀM GỌI API THỐNG KÊ
// ----------------------------------------------------

async function apiLayThongKe() {
    if (isSqlServerOnline) {
        try {
            const res = await fetch(`${API_CONFIG.baseUrl}/api/thong-ke`);
            if (res.ok) {
                const json = await res.json();
                if (json.success && json.data) {
                    return json.data;
                }
            }
        } catch (err) {
            console.warn('Lỗi API Thống kê, dùng tính toán local:', err);
        }
    }
    return tinhToanThongKe();
}

// Khởi chạy kiểm tra kết nối ngay khi tải trang
document.addEventListener('DOMContentLoaded', () => {
    kiemTraKetNoiSqlServer().then(() => {
        // Sau khi kiểm tra kết nối, tải đồng bộ sản phẩm mới nhất từ SQL Server
        if (isSqlServerOnline) {
            apiLayDanhSachSanPham().then(() => {
                window.dispatchEvent(new Event('luxury_products_updated'));
            });
            apiLayDanhSachDonHang(false).then(() => {
                window.dispatchEvent(new Event('luxury_orders_updated'));
            });
        }
    });
});

// Xuất các hàm API ra window
window.apiLayChiTietDonHang = apiLayChiTietDonHang;
window.apiLayDanhSachDonHang = apiLayDanhSachDonHang;
window.apiHuyDonHang = apiHuyDonHang;
window.apiCapNhatTrangThaiDonHang = apiCapNhatTrangThaiDonHang;
window.apiTaoDonHangMoi = apiTaoDonHangMoi;
window.kiemTraKetNoiSqlServer = kiemTraKetNoiSqlServer;
window.apiLayDanhSachSanPham = apiLayDanhSachSanPham;
window.apiDangNhap = apiDangNhap;
window.apiDangKy = apiDangKy;
window.apiLayThongKe = apiLayThongKe;

