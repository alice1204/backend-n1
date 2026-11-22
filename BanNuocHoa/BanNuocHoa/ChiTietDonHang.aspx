<%@ Page Title="Chi tiết đơn hàng" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ChiTietDonHang.aspx.cs" Inherits="BanNuocHoa.ChiTietDonHang" ResponseEncoding="utf-8" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .order-detail-page {
            max-width: 960px;
            margin: 0 auto 50px auto;
        }

        /* BREADCRUMB */
        .order-breadcrumb {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 13px;
            color: #71717a;
            margin-bottom: 24px;
        }
        .order-breadcrumb a {
            color: #71717a;
            text-decoration: none;
            transition: color 0.2s;
        }
        .order-breadcrumb a:hover {
            color: #111111;
        }
        .order-breadcrumb .active {
            color: #111111;
            font-weight: 700;
        }

        /* STATUS HERO BANNER */
        .status-hero-card {
            border-radius: 12px;
            padding: 24px 30px;
            margin-bottom: 28px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.04);
            border: 1px solid transparent;
        }
        .status-hero-left {
            display: flex;
            align-items: center;
            gap: 18px;
        }
        .status-hero-icon {
            font-size: 36px;
            line-height: 1;
        }
        .status-hero-title {
            font-size: 19px;
            font-weight: 800;
            margin-bottom: 4px;
            font-family: 'Playfair Display', Georgia, serif;
            letter-spacing: 0.5px;
        }
        .status-hero-desc {
            font-size: 13.5px;
            opacity: 0.9;
            margin: 0;
            line-height: 1.5;
        }

        .hero-cho-xac-nhan {
            background: #fffbeb;
            border-color: #fde68a;
            color: #92400e;
        }
        .hero-dang-xu-ly {
            background: #eef2ff;
            border-color: #c7d2fe;
            color: #3730a3;
        }
        .hero-dang-giao {
            background: #f0f9ff;
            border-color: #bae6fd;
            color: #0369a1;
        }
        .hero-da-giao {
            background: #f0fdf4;
            border-color: #bbf7d0;
            color: #166534;
        }
        .hero-da-huy {
            background: #f4f4f5;
            border-color: #e4e4e7;
            color: #52525b;
        }

        /* 2 CỘT NỘI DUNG */
        .order-grid-2col {
            display: grid;
            grid-template-columns: 1fr 340px;
            gap: 28px;
            align-items: start;
        }

        /* KHỐI CARD THÔNG TIN */
        .detail-card {
            background: #ffffff;
            border: 1px solid #e4e4e7;
            border-radius: 12px;
            padding: 24px;
            margin-bottom: 24px;
            box-shadow: 0 2px 12px rgba(0, 0, 0, 0.02);
        }
        .detail-card-title {
            font-size: 14px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: #111111;
            margin-bottom: 16px;
            padding-bottom: 12px;
            border-bottom: 1px solid #f4f4f5;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        /* DANH SÁCH SẢN PHẨM */
        .order-product-row {
            display: flex;
            align-items: center;
            gap: 16px;
            padding: 16px 0;
            border-bottom: 1px solid #f4f4f5;
        }
        .order-product-row:last-child {
            border-bottom: none;
            padding-bottom: 0;
        }
        .order-product-row:first-child {
            padding-top: 0;
        }
        .order-thumb-img {
            width: 72px;
            height: 72px;
            object-fit: cover;
            border-radius: 8px;
            border: 1px solid #e4e4e7;
            background: #fafafa;
            flex-shrink: 0;
        }
        .order-prod-details {
            flex: 1;
            min-width: 0;
        }
        .order-prod-brand {
            font-size: 11px;
            letter-spacing: 1px;
            text-transform: uppercase;
            color: #a1a1aa;
            font-weight: 700;
            margin-bottom: 2px;
        }
        .order-prod-name {
            font-size: 14.5px;
            font-weight: 700;
            color: #18181b;
            margin-bottom: 4px;
            line-height: 1.4;
        }
        .order-prod-name a {
            color: inherit;
            text-decoration: none;
        }
        .order-prod-name a:hover {
            text-decoration: underline;
        }
        .order-prod-sub {
            font-size: 12.5px;
            color: #71717a;
        }
        .order-prod-qty-price {
            text-align: right;
            padding-left: 10px;
        }
        .order-prod-total-price {
            font-size: 15px;
            font-weight: 700;
            color: #111111;
        }

        /* DÒNG THÔNG TIN GIAO NHẬN */
        .info-row {
            display: flex;
            margin-bottom: 12px;
            font-size: 13.5px;
            line-height: 1.6;
        }
        .info-label {
            width: 140px;
            color: #71717a;
            font-weight: 600;
            flex-shrink: 0;
        }
        .info-value {
            color: #18181b;
            font-weight: 600;
            flex: 1;
        }

        /* SUMMARY ROW */
        .summary-line {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 8px 0;
            font-size: 13.5px;
            color: #52525b;
        }
        .summary-total-line {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 16px 0 6px 0;
            margin-top: 10px;
            border-top: 2px solid #18181b;
        }
        .summary-total-title {
            font-size: 15px;
            font-weight: 800;
            color: #111111;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        .summary-total-amount {
            font-size: 22px;
            font-weight: 800;
            color: #111111;
            font-family: 'Playfair Display', Georgia, serif;
        }

        .btn-cancel-large {
            width: 100%;
            background: #ffffff;
            color: #dc2626;
            border: 1px solid #fca5a5;
            padding: 12px 0;
            border-radius: 6px;
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            transition: all 0.2s ease;
            display: block;
            margin-bottom: 12px;
        }
        .btn-cancel-large:hover {
            background: #fef2f2;
            border-color: #dc2626;
        }
    </style>

    <div class="order-detail-page">
        <!-- BREADCRUMB -->
        <nav class="order-breadcrumb">
            <a href="Default.aspx">Trang chủ</a>
            <span>&rsaquo;</span>
            <a href="DonHangCuaToi.aspx">Đơn hàng của tôi</a>
            <span>&rsaquo;</span>
            <span class="active">Chi tiết đơn hàng #<asp:Label ID="lblMaDonHangTop" runat="server"></asp:Label></span>
        </nav>

        <asp:Label ID="lblThongBao" runat="server" style="display:block; text-align:center; margin-bottom: 20px; font-weight: 600;"></asp:Label>

        <!-- BANNER TRẠNG THÁI ĐƠN HÀNG (IMAGE 3) -->
        <asp:Panel ID="pnlStatusHero" runat="server" CssClass="status-hero-card">
            <div class="status-hero-left">
                <div class="status-hero-icon">
                    <asp:Literal ID="litStatusIcon" runat="server"></asp:Literal>
                </div>
                <div>
                    <div class="status-hero-title"><asp:Label ID="lblStatusTitle" runat="server"></asp:Label></div>
                    <p class="status-hero-desc"><asp:Label ID="lblStatusDesc" runat="server"></asp:Label></p>
                </div>
            </div>
            <div>
                <span style="font-size: 12.5px; font-weight: 700; text-transform: uppercase; letter-spacing: 0.5px; opacity: 0.85;">
                    <i class="bi bi-calendar3"></i> <asp:Label ID="lblNgayDatHero" runat="server"></asp:Label>
                </span>
            </div>
        </asp:Panel>

        <!-- NỘI DUNG 2 CỘT -->
        <div class="order-grid-2col">
            
            <!-- CỘT TRÁI: THÔNG TIN GIAO NHẬN & DANH SÁCH SẢN PHẨM -->
            <div>
                <!-- CARD 1: THÔNG TIN NGƯỜI NHẬN & GIAO HÀNG (IMAGE 3) -->
                <div class="detail-card">
                    <div class="detail-card-title">
                        <i class="bi bi-geo-alt"></i> ĐỊA CHỈ NHẬN HÀNG
                    </div>

                    <div class="info-row">
                        <div class="info-label">Người nhận:</div>
                        <div class="info-value"><asp:Label ID="lblTenNguoiNhan" runat="server"></asp:Label></div>
                    </div>

                    <div class="info-row">
                        <div class="info-label">Số điện thoại:</div>
                        <div class="info-value"><asp:Label ID="lblSoDienThoai" runat="server"></asp:Label></div>
                    </div>

                    <div class="info-row">
                        <div class="info-label">Địa chỉ giao:</div>
                        <div class="info-value"><asp:Label ID="lblDiaChiGiao" runat="server"></asp:Label></div>
                    </div>

                    <div class="info-row" style="margin-bottom: 0;">
                        <div class="info-label">Ghi chú đơn:</div>
                        <div class="info-value" style="color: #71717a; font-weight: 500;">
                            <asp:Label ID="lblGhiChu" runat="server" Text="Không có ghi chú"></asp:Label>
                        </div>
                    </div>
                </div>

                <!-- CARD 2: DANH SÁCH TOÀN BỘ SẢN PHẨM TRONG ĐƠN (IMAGE 3) -->
                <div class="detail-card">
                    <div class="detail-card-title">
                        <i class="bi bi-box2"></i> DANH SÁCH NƯỚC HOA TRONG ĐƠN (<asp:Label ID="lblSoLoaiSP" runat="server">0</asp:Label> SẢN PHẨM)
                    </div>

                    <asp:Repeater ID="rptChiTietSanPham" runat="server">
                        <ItemTemplate>
                            <div class="order-product-row">
                                <img src='Images/<%# string.IsNullOrEmpty(Eval("HinhAnh") as string) ? "sp_chanel.jpg" : Eval("HinhAnh") %>' 
                                     alt='<%# Eval("TenSanPham") %>' 
                                     class="order-thumb-img" 
                                     onerror="this.src='Images/sp_chanel.jpg'" />

                                <div class="order-prod-details">
                                    <div class="order-prod-brand"><%# Eval("ThuongHieu") %> &bull; <%# Eval("GioiTinh") %></div>
                                    <div class="order-prod-name">
                                        <a href='ChiTietSanPham.aspx?MaSP=<%# Eval("MaSanPham") %>'>
                                            <%# Eval("TenSanPham") %>
                                        </a>
                                    </div>
                                    <div class="order-prod-sub">
                                        Dung tích: <b><%# Eval("DungTich") %> ml</b> &bull; Nồng độ: <b><%# Eval("NongDo") %></b>
                                    </div>
                                </div>

                                <div class="order-prod-qty-price">
                                    <div style="font-size: 13px; color: #71717a; margin-bottom: 2px;">
                                        <%# string.Format("{0:N0} đ", Eval("DonGia")) %> &times; <b style="color: #111111;">x<%# Eval("SoLuong") %></b>
                                    </div>
                                    <div class="order-prod-total-price">
                                        <%# string.Format("{0:N0} đ", Eval("ThanhTien")) %>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>

                <!-- CARD 3: THÔNG TIN VẬN CHUYỂN -->
                <div class="detail-card">
                    <div class="detail-card-title">
                        <i class="bi bi-truck"></i> THÔNG TIN VẬN CHUYỂN
                    </div>
                    <div style="display: flex; align-items: center; gap: 14px;">
                        <i class="bi bi-shield-check" style="font-size: 28px; color: #16a34a;"></i>
                        <div>
                            <div style="font-size: 14px; font-weight: 700; color: #18181b;">Haute Express Niche Courier</div>
                            <div style="font-size: 12.5px; color: #71717a;">Giao hàng hỏa tốc bảo hiểm 100% giá trị chai nước hoa nguyên seal.</div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- CỘT PHẢI: TÓM TẮT ĐƠN HÀNG & THAO TÁC -->
            <div>
                <div class="detail-card">
                    <div class="detail-card-title">
                        <i class="bi bi-receipt"></i> TỔNG KẾT THANH TOÁN
                    </div>

                    <div class="summary-line">
                        <span>Mã đơn hàng:</span>
                        <b style="color: #111111;">#<asp:Label ID="lblMaDonHang" runat="server"></asp:Label></b>
                    </div>

                    <div class="summary-line">
                        <span>Ngày đặt hàng:</span>
                        <span><asp:Label ID="lblNgayDat" runat="server"></asp:Label></span>
                    </div>

                    <div class="summary-line">
                        <span>Hình thức thanh toán:</span>
                        <span><asp:Label ID="lblPhuongThuc" runat="server"></asp:Label></span>
                    </div>

                    <div class="summary-line">
                        <span>Tổng số chai:</span>
                        <b style="color: #111111;"><asp:Label ID="lblTongSoLuong" runat="server"></asp:Label> chai</b>
                    </div>

                    <div class="summary-line">
                        <span>Tạm tính tiền hàng:</span>
                        <span><asp:Label ID="lblTamTinh" runat="server"></asp:Label> đ</span>
                    </div>

                    <div class="summary-line">
                        <span>Phí giao hàng:</span>
                        <b style="color: #16a34a;">Miễn phí (0 đ)</b>
                    </div>

                    <div class="summary-total-line">
                        <span class="summary-total-title">TỔNG THANH TOÁN</span>
                        <span class="summary-total-amount">
                            <asp:Label ID="lblTongThanhToan" runat="server"></asp:Label> đ
                        </span>
                    </div>

                    <div style="margin-top: 24px;">
                        <!-- NÚT HỦY ĐƠN HÀNG KHI CHỜ XÁC NHẬN -->
                        <asp:Button ID="btnHuyDon" runat="server" Text="HỦY ĐƠN HÀNG NÀY" 
                            CssClass="btn-cancel-large" 
                            OnClick="btnHuyDon_Click" 
                            OnClientClick="return confirm('Bạn có chắc chắn muốn hủy đơn hàng này? Thao tác này sẽ hoàn trả số lượng chai vào kho.');" />

                        <a href="DonHangCuaToi.aspx" class="btn-luxury-outline" style="width: 100%; text-align: center; box-sizing: border-box; display: block; padding: 11px 0; font-size: 13px; margin-bottom: 10px;">
                            &larr; Về danh sách đơn hàng
                        </a>

                        <a href="SanPham.aspx" class="btn-luxury" style="width: 100%; text-align: center; box-sizing: border-box; display: block; padding: 11px 0; font-size: 13px;">
                            Khám phá thêm nước hoa &rarr;
                        </a>
                    </div>
                </div>
            </div>

        </div>
    </div>
</asp:Content>
