<%@ Page Title="Chi tiết sản phẩm" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ChiTietSanPham.aspx.cs" Inherits="BanNuocHoa.ChiTietSanPham" ResponseEncoding="utf-8" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    
    <style>
        .product-detail-container {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
            color: #18181b;
            padding: 10px 0 50px 0;
        }

        /* BREADCRUMB */
        .breadcrumb-nav {
            font-size: 13px;
            color: #71717a;
            margin-bottom: 30px;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .breadcrumb-nav a {
            color: #71717a;
            text-decoration: none;
            transition: color 0.2s;
        }
        .breadcrumb-nav a:hover {
            color: #111111;
        }
        .breadcrumb-separator {
            color: #d4d4d8;
        }
        .breadcrumb-current {
            color: #111111;
            font-weight: 600;
        }

        /* 2 CỘT CHÍNH */
        .detail-top-grid {
            display: grid;
            grid-template-columns: 46% 54%;
            gap: 50px;
            margin-bottom: 60px;
            align-items: start;
        }

        /* CỘT TRÁI: ẢNH SẢN PHẨM */
        .product-gallery {
            position: sticky;
            top: 105px;
        }
        .main-image-wrap {
            width: 100%;
            height: 480px;
            background: #ffffff;
            border: 1px solid #e4e4e7;
            border-radius: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.03);
            margin-bottom: 16px;
        }
        .main-image-wrap img {
            max-width: 90%;
            max-height: 90%;
            object-fit: contain;
            transition: transform 0.4s ease;
        }
        .main-image-wrap:hover img {
            transform: scale(1.05);
        }
        .thumb-row {
            display: flex;
            gap: 12px;
        }
        .thumb-box {
            width: 80px;
            height: 80px;
            background: #ffffff;
            border: 1.5px solid #e4e4e7;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            overflow: hidden;
            transition: all 0.2s;
        }
        .thumb-box.active, .thumb-box:hover {
            border-color: #111111;
        }
        .thumb-box img {
            max-width: 85%;
            max-height: 85%;
            object-fit: contain;
        }

        /* CỘT PHẢI: THÔNG TIN MUA HÀNG */
        .product-info-wrap {
            padding-left: 10px;
        }
        .brand-badge {
            font-size: 11.5px;
            letter-spacing: 2px;
            font-weight: 700;
            color: #71717a;
            text-transform: uppercase;
            margin-bottom: 10px;
            display: inline-block;
        }
        .product-main-title {
            font-size: 32px;
            font-weight: 800;
            color: #111111;
            margin: 0 0 12px 0;
            line-height: 1.25;
            font-family: "Playfair Display", Georgia, serif;
            letter-spacing: -0.5px;
        }
        .product-meta-sub {
            font-size: 13.5px;
            color: #71717a;
            margin-bottom: 22px;
            display: flex;
            gap: 18px;
            align-items: center;
            border-bottom: 1px solid #f0f0f2;
            padding-bottom: 18px;
        }
        .product-price-tag {
            font-size: 28px;
            font-weight: 800;
            color: #111111;
            margin-bottom: 24px;
        }
        .stock-badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            color: #15803d;
            font-size: 13px;
            font-weight: 600;
        }

        /* BỘ CHỌN SỐ LƯỢNG & NÚT MUA */
        .purchase-row {
            display: flex;
            align-items: center;
            gap: 16px;
            margin-bottom: 35px;
        }
        .quantity-spinner {
            display: inline-flex;
            align-items: center;
            border: 1px solid #d4d4d8;
            border-radius: 6px;
            background: #ffffff;
            height: 48px;
        }
        .quantity-spinner button {
            background: none;
            border: none;
            width: 40px;
            height: 100%;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            color: #27272a;
            transition: background 0.2s;
        }
        .quantity-spinner button:hover {
            background: #f4f4f5;
        }
        .quantity-spinner input {
            width: 48px;
            text-align: center;
            border: none;
            font-size: 14.5px;
            font-weight: 700;
            color: #111111;
            outline: none;
        }
        .btn-buy-primary {
            flex: 1;
            height: 48px;
            background: #111111;
            color: #ffffff !important;
            border-radius: 6px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 13.5px;
            font-weight: 700;
            letter-spacing: 0.5px;
            text-decoration: none;
            transition: all 0.25s ease;
            box-shadow: 0 4px 14px rgba(0, 0, 0, 0.12);
            cursor: pointer;
            border: none;
        }
        .btn-buy-primary:hover {
            background: #27272a;
            transform: translateY(-1px);
            box-shadow: 0 6px 18px rgba(0, 0, 0, 0.18);
        }

        /* BẢNG THÔNG SỐ NHANH SPECS GRID (GIỐNG ẢNH 3) */
        .specs-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 16px;
            background: #fafafa;
            border: 1px solid #e4e4e7;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 30px;
        }
        .spec-item {
            display: flex;
            flex-direction: column;
            gap: 4px;
        }
        .spec-item .label {
            font-size: 11.5px;
            color: #71717a;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 6px;
        }
        .spec-item .value {
            font-size: 13.5px;
            font-weight: 700;
            color: #18181b;
        }

        /* KHỐI NỘI DUNG MÔ TẢ CHI TIẾT DƯỚI */
        .detail-bottom-section {
            border-top: 1px solid #eaeaea;
            padding-top: 45px;
            display: grid;
            grid-template-columns: 68% 32%;
            gap: 45px;
        }
        .desc-main-content h3 {
            font-size: 22px;
            font-weight: 800;
            color: #111111;
            margin: 0 0 16px 0;
            font-family: "Playfair Display", Georgia, serif;
        }
        .desc-main-content p {
            font-size: 15px;
            line-height: 1.8;
            color: #4b5563;
            margin-bottom: 24px;
        }

        /* KIM TỰ THÁP NỐT HƯƠNG */
        .fragrance-pyramid {
            background: #ffffff;
            border: 1px solid #e4e4e7;
            border-radius: 12px;
            padding: 24px;
            margin-bottom: 30px;
            box-shadow: 0 2px 12px rgba(0, 0, 0, 0.02);
        }
        .pyramid-title {
            font-size: 15px;
            font-weight: 700;
            color: #111111;
            margin-bottom: 18px;
            text-transform: uppercase;
            letter-spacing: 1px;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .note-step {
            display: flex;
            align-items: flex-start;
            gap: 14px;
            padding: 12px 0;
            border-bottom: 1px solid #f4f4f5;
        }
        .note-step:last-child {
            border-bottom: none;
        }
        .note-badge {
            font-size: 11px;
            font-weight: 700;
            padding: 4px 10px;
            border-radius: 4px;
            background: #f4f4f5;
            color: #18181b;
            border: 1px solid #e4e4e7;
            white-space: nowrap;
            min-width: 95px;
            text-align: center;
        }
        .note-desc {
            font-size: 14px;
            color: #374151;
            line-height: 1.6;
        }

        /* CAM KẾT CHÍNH SÁCH BÊN PHẢI (ẢNH 3) */
        .trust-sidebar {
            background: #ffffff;
            border: 1px solid #e4e4e7;
            border-radius: 12px;
            padding: 26px 22px;
            height: fit-content;
        }
        .trust-item {
            display: flex;
            gap: 14px;
            margin-bottom: 22px;
        }
        .trust-item:last-child {
            margin-bottom: 0;
        }
        .trust-icon {
            font-size: 24px;
            flex-shrink: 0;
            line-height: 1;
        }
        .trust-info h4 {
            font-size: 13.5px;
            font-weight: 700;
            color: #111111;
            margin: 0 0 4px 0;
        }
        .trust-info p {
            font-size: 12px;
            color: #71717a;
            line-height: 1.5;
            margin: 0;
        }

        /* KHỐI SLIDE SẢN PHẨM LIÊN QUAN (THAM KHẢO ORCHARD LUXURY) */
        .related-section-block {
            margin-top: 55px;
            border-top: 1px solid #eaeaea;
            padding-top: 40px;
        }
        .slider-header-wrap {
            display: flex;
            justify-content: space-between;
            align-items: flex-end;
            margin-bottom: 22px;
        }
        .slider-title {
            font-size: 20px;
            font-weight: 800;
            color: #111111;
            margin: 0 0 5px 0;
            letter-spacing: 0.5px;
            text-transform: uppercase;
            font-family: 'Playfair Display', Georgia, serif;
        }
        .slider-subtitle {
            font-size: 13px;
            color: #71717a;
        }
        .slider-nav-arrows {
            display: flex;
            gap: 8px;
        }
        .slider-nav-btn {
            width: 38px;
            height: 38px;
            border-radius: 50%;
            background: #ffffff;
            border: 1px solid #d4d4d8;
            color: #18181b;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.2s ease;
            outline: none;
            font-size: 14px;
        }
        .slider-nav-btn:hover {
            background: #18181b;
            color: #ffffff;
            border-color: #18181b;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.15);
            transform: scale(1.05);
        }
        .slider-track-container {
            display: flex;
            gap: 20px;
            overflow-x: auto;
            scroll-behavior: smooth;
            scroll-snap-type: x mandatory;
            padding: 8px 4px 24px 4px;
            -webkit-overflow-scrolling: touch;
            scrollbar-width: thin;
            scrollbar-color: #d4d4d8 transparent;
        }
        .slider-track-container::-webkit-scrollbar {
            height: 6px;
        }
        .slider-track-container::-webkit-scrollbar-track {
            background: #f4f4f5;
            border-radius: 4px;
        }
        .slider-track-container::-webkit-scrollbar-thumb {
            background: #d4d4d8;
            border-radius: 4px;
        }
        .slider-track-container::-webkit-scrollbar-thumb:hover {
            background: #a1a1aa;
        }
        .related-product-card {
            flex: 0 0 235px;
            scroll-snap-align: start;
            background: #ffffff;
            border: 1px solid #e4e4e7;
            border-radius: 12px;
            padding: 16px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            transition: transform 0.25s ease, box-shadow 0.25s ease, border-color 0.25s ease;
            cursor: pointer;
            box-sizing: border-box;
        }
        .related-product-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 24px rgba(0, 0, 0, 0.06);
            border-color: #18181b;
        }
        .related-card-img-wrap {
            width: 100%;
            height: 190px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #fafafa;
            border-radius: 8px;
            overflow: hidden;
            margin-bottom: 14px;
            position: relative;
            border: 1px solid #f4f4f5;
        }
        .related-card-img-wrap img {
            max-width: 82%;
            max-height: 82%;
            object-fit: contain;
            transition: transform 0.35s ease;
        }
        .related-product-card:hover .related-card-img-wrap img {
            transform: scale(1.08);
        }
        .related-brand-pill {
            position: absolute;
            top: 8px;
            left: 8px;
            background: rgba(255, 255, 255, 0.94);
            color: #18181b;
            font-size: 10px;
            font-weight: 700;
            letter-spacing: 0.8px;
            text-transform: uppercase;
            padding: 3px 8px;
            border-radius: 4px;
            border: 1px solid #e4e4e7;
            box-shadow: 0 2px 6px rgba(0,0,0,0.03);
        }
        .related-meta-brand {
            font-size: 11px;
            font-weight: 700;
            color: #71717a;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 4px;
        }
        .related-product-name {
            font-size: 14px;
            font-weight: 700;
            color: #111111;
            margin: 0 0 6px 0;
            line-height: 1.35;
            height: 38px;
            overflow: hidden;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
        }
        .related-spec-info {
            font-size: 12px;
            color: #71717a;
            margin-bottom: 10px;
        }
        .related-price-row {
            margin-bottom: 12px;
        }
        .related-price {
            font-size: 16px;
            font-weight: 800;
            color: #111111;
        }
        .btn-related-add-cart {
            width: 100%;
            height: 36px;
            background: #ffffff;
            color: #18181b;
            border: 1px solid #d4d4d8;
            border-radius: 6px;
            font-size: 12.5px;
            font-weight: 700;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            cursor: pointer;
            transition: all 0.2s ease;
        }
        .btn-related-add-cart:hover {
            background: #18181b;
            color: #ffffff;
            border-color: #18181b;
        }
    </style>

    <div class="product-detail-container">
        
        <!-- BREADCRUMB -->
        <nav class="breadcrumb-nav">
            <a href="Default.aspx">Trang chủ</a>
            <span class="breadcrumb-separator">&rsaquo;</span>
            <a href="SanPham.aspx">Nước hoa</a>
            <span class="breadcrumb-separator">&rsaquo;</span>
            <span class="breadcrumb-separator"><asp:Label ID="lblBreadcrumbBrand" runat="server"></asp:Label></span>
            <span class="breadcrumb-separator">&rsaquo;</span>
            <span class="breadcrumb-current"><asp:Label ID="lblBreadcrumbName" runat="server"></asp:Label></span>
        </nav>

        <!-- KHU VỰC TOP: 2 CỘT ẢNH & THÔNG TIN -->
        <div class="detail-top-grid">
            <!-- CỘT TRÁI: HÌNH ẢNH SẢN PHẨM -->
            <div class="product-gallery">
                <div class="main-image-wrap">
                    <asp:Image ID="imgMain" runat="server" />
                </div>
                <div class="thumb-row">
                    <div class="thumb-box active">
                        <asp:Image ID="imgThumb1" runat="server" />
                    </div>
                </div>
            </div>

            <!-- CỘT PHẢI: CHI TIẾT & ĐẶT MUA -->
            <div class="product-info-wrap">
                <span class="brand-badge"><asp:Label ID="lblBrandTop" runat="server"></asp:Label></span>
                <h1 class="product-main-title"><asp:Label ID="lblTitle" runat="server"></asp:Label></h1>
                
                <div class="product-meta-sub">
                    <div>Danh mục: <b>Nước hoa <asp:Label ID="lblGioiTinh" runat="server"></asp:Label></b></div>
                    <div>&bull;</div>
                    <div>SKU: <b>PERF-#<asp:Label ID="lblMaSP" runat="server"></asp:Label></b></div>
                    <div>&bull;</div>
                    <div class="stock-badge">
                        <span>●</span> Còn hàng (<asp:Label ID="lblTonKho" runat="server"></asp:Label> chai)
                    </div>
                </div>

                <div class="product-price-tag">
                    <asp:Label ID="lblGiaBan" runat="server"></asp:Label> đ
                </div>

                <!-- BỘ CHỌN SỐ LƯỢNG & NÚT MUA HÀNG -->
                <div class="purchase-row" style="display: flex; gap: 12px; align-items: center; flex-wrap: wrap;">
                    <div class="quantity-spinner">
                        <button type="button" onclick="changeQty(-1)">&minus;</button>
                        <input type="text" id="txtQuantity" value="1" readonly />
                        <button type="button" onclick="changeQty(1)">&plus;</button>
                    </div>

                    <button type="button" class="btn-luxury-outline" style="height: 48px; padding: 0 22px; font-weight: 700; font-size: 13.5px;" onclick="addCurrentProductToCart()">
                        <i class="bi bi-bag-plus"></i> THÊM VÀO GIỎ
                    </button>

                    <asp:Button ID="btnMuaNgay" runat="server" Text="ĐẶT MUA NGAY" CssClass="btn-buy-primary" OnClick="btnMuaNgay_Click" />
                </div>

                <!-- BẢNG THÔNG SỐ ICON 6 Ô (BOOTSTRAP ICONS) -->
                <div class="specs-grid">
                    <div class="spec-item">
                        <span class="label"><i class="bi bi-building"></i> Thương hiệu</span>
                        <span class="value"><asp:Label ID="lblSpecBrand" runat="server"></asp:Label></span>
                    </div>
                    <div class="spec-item">
                        <span class="label"><i class="bi bi-droplet-half"></i> Nồng độ</span>
                        <span class="value"><asp:Label ID="lblSpecNongDo" runat="server"></asp:Label></span>
                    </div>
                    <div class="spec-item">
                        <span class="label"><i class="bi bi-clock-history"></i> Lưu hương</span>
                        <span class="value"><asp:Label ID="lblSpecLuuHuong" runat="server"></asp:Label></span>
                    </div>
                    <div class="spec-item">
                        <span class="label"><i class="bi bi-wind"></i> Tỏa hương</span>
                        <span class="value"><asp:Label ID="lblSpecToaHuong" runat="server"></asp:Label></span>
                    </div>
                    <div class="spec-item">
                        <span class="label"><i class="bi bi-person"></i> Giới tính</span>
                        <span class="value"><asp:Label ID="lblSpecGioiTinh" runat="server"></asp:Label></span>
                    </div>
                    <div class="spec-item">
                        <span class="label"><i class="bi bi-box-seam"></i> Dung tích</span>
                        <span class="value"><asp:Label ID="lblSpecDungTich" runat="server"></asp:Label> ml</span>
                    </div>
                </div>
            </div>
        </div>

        <!-- KHU VỰC DƯỚI: NỘI DUNG MÔ TẢ & CHÍNH SÁCH -->
        <div class="detail-bottom-section">
            <!-- NỘI DUNG MÔ TẢ & NỐT HƯƠNG -->
            <div class="desc-main-content">
                <h3><asp:Label ID="lblTenSPHeading" runat="server"></asp:Label> – Tinh hoa nghệ thuật mùi hương</h3>
                <p><asp:Label ID="lblMoTa" runat="server"></asp:Label></p>

                <!-- KIM TỰ THÁP NỐT HƯƠNG -->
                <div class="fragrance-pyramid">
                    <div class="pyramid-title">Note hương chinh phục cảm xúc từ giây đầu</div>
                    
                    <div class="note-step">
                        <div class="note-badge">HƯƠNG ĐẦU</div>
                        <div class="note-desc"><asp:Label ID="lblHuongDau" runat="server"></asp:Label></div>
                    </div>

                    <div class="note-step">
                        <div class="note-badge">HƯƠNG GIỮA</div>
                        <div class="note-desc"><asp:Label ID="lblHuongGiua" runat="server"></asp:Label></div>
                    </div>

                    <div class="note-step">
                        <div class="note-badge">HƯƠNG CUỐI</div>
                        <div class="note-desc"><asp:Label ID="lblHuongCuoi" runat="server"></asp:Label></div>
                    </div>
                </div>

                <!-- PHONG CÁCH & XUẤT XỨ -->
                <div style="background: #fafafa; border: 1px solid #e4e4e7; border-radius: 12px; padding: 22px; margin-bottom: 25px;">
                    <div style="margin-bottom: 12px;">
                        <b style="color: #111111;">Phong cách phù hợp: </b>
                        <span style="color: #4b5563;"><asp:Label ID="lblPhongCach" runat="server"></asp:Label></span>
                    </div>
                    <div>
                        <b style="color: #111111;">Xuất xứ thương hiệu: </b>
                        <span style="color: #4b5563;"><asp:Label ID="lblXuatXu" runat="server"></asp:Label></span>
                    </div>
                </div>
            </div>

            <!-- CHÍNH SÁCH CAM KẾT (SIDEBAR BOOTSTRAP ICONS) -->
            <div class="trust-sidebar">
                <div class="trust-item">
                    <div class="trust-icon"><i class="bi bi-patch-check" style="font-size: 24px; color: #18181b;"></i></div>
                    <div class="trust-info">
                        <h4>Chính hãng 100%</h4>
                        <p>Cam kết sản phẩm Authentic nguyên seal, hoàn tiền 200% nếu phát hiện hàng giả.</p>
                    </div>
                </div>

                <div class="trust-item">
                    <div class="trust-icon"><i class="bi bi-arrow-repeat" style="font-size: 24px; color: #18181b;"></i></div>
                    <div class="trust-info">
                        <h4>Chính sách đổi trả</h4>
                        <p>Chính sách đổi mới linh hoạt và an tâm trong vòng 7 ngày kể từ khi nhận hàng.</p>
                    </div>
                </div>

                <div class="trust-item">
                    <div class="trust-icon"><i class="bi bi-headset" style="font-size: 24px; color: #18181b;"></i></div>
                    <div class="trust-info">
                        <h4>Tư vấn & hỗ trợ</h4>
                        <p>Đội ngũ chuyên gia mùi hương thấu hiểu phong cách cá nhân sẵn sàng hỗ trợ 24/7.</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- SLIDE 1: SẢN PHẨM CÙNG THƯƠNG HIỆU (ƯU TIÊN 1 - THAM KHẢO ẢNH ORCHARD) -->
        <asp:Panel ID="pnlCungThuongHieu" runat="server" CssClass="related-section-block">
            <div class="slider-header-wrap">
                <div>
                    <h3 class="slider-title">
                        SẢN PHẨM THƯƠNG HIỆU <span style="color: #111111;"><asp:Label ID="lblRelatedBrandTitle" runat="server"></asp:Label></span>
                    </h3>
                    <div class="slider-subtitle">Những tuyệt tác hương thơm nổi bật cùng thương hiệu</div>
                </div>
                <div class="slider-nav-arrows">
                    <button type="button" class="slider-nav-btn" onclick="slideRelated('carouselBrand', -1)" title="Trước">
                        <i class="bi bi-chevron-left"></i>
                    </button>
                    <button type="button" class="slider-nav-btn" onclick="slideRelated('carouselBrand', 1)" title="Sau">
                        <i class="bi bi-chevron-right"></i>
                    </button>
                </div>
            </div>

            <div id="carouselBrand" class="slider-track-container">
                <asp:Repeater ID="rptCungThuongHieu" runat="server">
                    <ItemTemplate>
                        <div class="related-product-card" onclick="location.href='ChiTietSanPham.aspx?MaSP=<%# Eval("MaSanPham") %>'">
                            <div class="related-card-img-wrap">
                                <span class="related-brand-pill"><%# Eval("ThuongHieu") %></span>
                                <img src='Images/<%# ResolveImage(Eval("HinhAnh")) %>' alt='<%# Eval("TenSanPham") %>' onerror="this.src='Images/sp_chanel.jpg';" />
                            </div>

                            <div class="related-card-body">
                                <div class="related-meta-brand"><%# Eval("ThuongHieu") %> &bull; <%# Eval("GioiTinh") %></div>
                                <h4 class="related-product-name" title='<%# Eval("TenSanPham") %>'>
                                    <%# Eval("TenSanPham") %>
                                </h4>
                                
                                <div class="related-spec-info">
                                    <%# Eval("DungTich") %> ml &bull; <%# Eval("NongDo") %>
                                </div>

                                <div class="related-price-row">
                                    <span class="related-price"><%# string.Format("{0:N0} đ", Eval("GiaBan")) %></span>
                                </div>

                                <button type="button" class="btn-related-add-cart" 
                                    onclick='event.stopPropagation(); window.addToCart({ id: <%# Eval("MaSanPham") %>, name: "<%# HttpUtility.JavaScriptStringEncode(Eval("TenSanPham").ToString()) %>", brand: "<%# HttpUtility.JavaScriptStringEncode(Eval("ThuongHieu").ToString()) %>", price: <%# Eval("GiaBan") %>, img: "<%# ResolveImage(Eval("HinhAnh")) %>", qty: 1 });'>
                                    <i class="bi bi-bag-plus"></i> Thêm vào giỏ
                                </button>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </asp:Panel>

        <!-- SLIDE 2: NƯỚC HOA CÓ CÙNG PHONG CÁCH & MÙI HƯƠNG (ƯU TIÊN 2 - THAM KHẢO ẢNH ORCHARD) -->
        <asp:Panel ID="pnlCungDanhMuc" runat="server" CssClass="related-section-block">
            <div class="slider-header-wrap">
                <div>
                    <h3 class="slider-title">
                        <asp:Label ID="lblRelatedCatTitle" runat="server">NƯỚC HOA CÓ CÙNG PHONG CÁCH & MÙI HƯƠNG</asp:Label>
                    </h3>
                    <div class="slider-subtitle">Khám phá các nốt hương tương đồng được yêu thích nhất</div>
                </div>
                <div class="slider-nav-arrows">
                    <button type="button" class="slider-nav-btn" onclick="slideRelated('carouselCat', -1)" title="Trước">
                        <i class="bi bi-chevron-left"></i>
                    </button>
                    <button type="button" class="slider-nav-btn" onclick="slideRelated('carouselCat', 1)" title="Sau">
                        <i class="bi bi-chevron-right"></i>
                    </button>
                </div>
            </div>

            <div id="carouselCat" class="slider-track-container">
                <asp:Repeater ID="rptCungDanhMuc" runat="server">
                    <ItemTemplate>
                        <div class="related-product-card" onclick="location.href='ChiTietSanPham.aspx?MaSP=<%# Eval("MaSanPham") %>'">
                            <div class="related-card-img-wrap">
                                <span class="related-brand-pill"><%# Eval("ThuongHieu") %></span>
                                <img src='Images/<%# ResolveImage(Eval("HinhAnh")) %>' alt='<%# Eval("TenSanPham") %>' onerror="this.src='Images/sp_chanel.jpg';" />
                            </div>

                            <div class="related-card-body">
                                <div class="related-meta-brand"><%# Eval("ThuongHieu") %> &bull; <%# Eval("GioiTinh") %></div>
                                <h4 class="related-product-name" title='<%# Eval("TenSanPham") %>'>
                                    <%# Eval("TenSanPham") %>
                                </h4>
                                
                                <div class="related-spec-info">
                                    <%# Eval("DungTich") %> ml &bull; <%# Eval("NongDo") %>
                                </div>

                                <div class="related-price-row">
                                    <span class="related-price"><%# string.Format("{0:N0} đ", Eval("GiaBan")) %></span>
                                </div>

                                <button type="button" class="btn-related-add-cart" 
                                    onclick='event.stopPropagation(); window.addToCart({ id: <%# Eval("MaSanPham") %>, name: "<%# HttpUtility.JavaScriptStringEncode(Eval("TenSanPham").ToString()) %>", brand: "<%# HttpUtility.JavaScriptStringEncode(Eval("ThuongHieu").ToString()) %>", price: <%# Eval("GiaBan") %>, img: "<%# ResolveImage(Eval("HinhAnh")) %>", qty: 1 });'>
                                    <i class="bi bi-bag-plus"></i> Thêm vào giỏ
                                </button>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </asp:Panel>

    </div>

    <!-- SCRIPT TĂNG GIẢM SỐ LƯỢNG & THÊM GIỎ HÀNG & TRƯỢT SLIDE -->
    <script>
        function slideRelated(containerId, direction) {
            var container = document.getElementById(containerId);
            if (!container) return;
            var scrollAmount = 255 * 2;
            container.scrollBy({
                left: direction * scrollAmount,
                behavior: 'smooth'
            });
        }

        function changeQty(delta) {
            var input = document.getElementById("txtQuantity");
            var current = parseInt(input.value) || 1;
            var next = current + delta;
            if (next < 1) next = 1;
            input.value = next;
        }

        function addCurrentProductToCart() {
            var idEl = document.getElementById("<%= lblMaSP.ClientID %>");
            var id = idEl ? parseInt(idEl.innerText) : 0;
            var nameEl = document.getElementById("<%= lblTitle.ClientID %>");
            var name = nameEl ? nameEl.innerText : "";
            var brandEl = document.getElementById("<%= lblBrandTop.ClientID %>");
            var brand = brandEl ? brandEl.innerText : "";
            var priceEl = document.getElementById("<%= lblGiaBan.ClientID %>");
            var priceStr = priceEl ? priceEl.innerText.replace(/\./g, "").replace(/,/g, "").trim() : "0";
            var price = parseFloat(priceStr) || 0;
            var imgEl = document.getElementById("<%= imgMain.ClientID %>");
            var imgSrc = imgEl ? imgEl.src : "";
            var img = imgSrc.substring(imgSrc.lastIndexOf("/") + 1);
            var qtyInput = document.getElementById("txtQuantity");
            var qty = qtyInput ? (parseInt(qtyInput.value) || 1) : 1;

            if (!id) return;
            window.addToCart({ id: id, name: name, brand: brand, price: price, img: img, qty: qty });
        }
    </script>
</asp:Content>
