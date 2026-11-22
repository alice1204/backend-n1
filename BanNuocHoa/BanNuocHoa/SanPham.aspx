<%@ Page Title="Nước hoa cao cấp" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="SanPham.aspx.cs" Inherits="BanNuocHoa.SanPhamPage" ResponseEncoding="utf-8" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    
    <style>
        .shop-container {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
            color: #18181b;
            padding: 10px 0 60px 0;
        }

        /* HEADER & BREADCRUMB */
        .shop-header-section {
            text-align: center;
            margin-bottom: 35px;
        }
        .shop-main-title {
            font-size: 38px;
            font-weight: 800;
            color: #111111;
            margin: 0 0 8px 0;
            letter-spacing: -0.5px;
            font-family: "Playfair Display", Georgia, serif;
        }
        .shop-breadcrumb {
            font-size: 13px;
            color: #71717a;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
        }
        .shop-breadcrumb a {
            color: #71717a;
            text-decoration: none;
        }
        .shop-breadcrumb a:hover {
            color: #111111;
        }

        /* 2 CỘT: BỘ LỌC BÊN TRÁI & LƯỚI SẢN PHẨM BÊN PHẢI */
        .shop-layout {
            display: grid;
            grid-template-columns: 260px 1fr;
            gap: 40px;
            align-items: start;
        }

        /* SIDEBAR BỘ LỌC (GIỐNG ẢNH MẪU 1) */
        .filter-sidebar {
            background: #ffffff;
            border: 1px solid #e4e4e7;
            border-radius: 12px;
            padding: 24px 20px;
            position: sticky;
            top: 100px;
        }
        .filter-group {
            margin-bottom: 24px;
            padding-bottom: 20px;
            border-bottom: 1px solid #f0f0f2;
        }
        .filter-group:last-child {
            margin-bottom: 0;
            padding-bottom: 0;
            border-bottom: none;
        }
        .filter-title {
            font-size: 13px;
            font-weight: 700;
            color: #111111;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            margin-bottom: 14px;
        }
        .filter-select {
            width: 100%;
            padding: 9px 12px;
            border: 1px solid #d4d4d8;
            border-radius: 6px;
            font-size: 13.5px;
            color: #27272a;
            outline: none;
            background: #ffffff;
            transition: border-color 0.2s;
        }
        .filter-select:focus {
            border-color: #111111;
        }
        .filter-search-box {
            width: 100%;
            padding: 9px 12px;
            border: 1px solid #d4d4d8;
            border-radius: 6px;
            font-size: 13px;
            outline: none;
            background: #ffffff;
            margin-bottom: 10px;
            box-sizing: border-box;
        }
        .filter-search-box:focus {
            border-color: #111111;
        }
        .filter-actions {
            display: flex;
            gap: 10px;
            margin-top: 20px;
        }
        .filter-btn-apply {
            flex: 1;
            padding: 10px;
            background: #111111;
            color: #ffffff;
            border: 1px solid #111111;
            border-radius: 6px;
            font-size: 12.5px;
            font-weight: 700;
            cursor: pointer;
            letter-spacing: 0.5px;
            transition: all 0.2s;
        }
        .filter-btn-apply:hover {
            background: #27272a;
        }
        .filter-btn-reset {
            padding: 10px 14px;
            background: #ffffff;
            color: #71717a;
            border: 1px solid #d4d4d8;
            border-radius: 6px;
            font-size: 12.5px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s;
        }
        .filter-btn-reset:hover {
            color: #111111;
            border-color: #111111;
        }

        /* SIDEBAR PROMO BANNER */
        .sidebar-promo {
            margin-top: 25px;
            border-radius: 10px;
            overflow: hidden;
            border: 1px solid #e4e4e7;
            position: relative;
            background: #fafafa;
            padding: 18px;
            text-align: center;
        }
        .sidebar-promo img {
            width: 100%;
            height: 160px;
            object-fit: cover;
            border-radius: 8px;
            margin-bottom: 10px;
        }
        .sidebar-promo h4 {
            font-size: 13px;
            font-weight: 700;
            margin: 0 0 4px 0;
            color: #111111;
        }
        .sidebar-promo p {
            font-size: 11.5px;
            color: #71717a;
            margin: 0;
        }

        /* KHU VỰC CHÍNH BÊN PHẢI */
        .shop-toolbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-bottom: 18px;
            margin-bottom: 25px;
            border-bottom: 1px solid #f0f0f2;
        }
        .results-count {
            font-size: 13.5px;
            color: #71717a;
        }
        .results-count b {
            color: #111111;
        }
        .sort-control {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .sort-control label {
            font-size: 13px;
            color: #71717a;
        }
        .sort-select {
            padding: 7px 12px;
            border: 1px solid #d4d4d8;
            border-radius: 6px;
            font-size: 13px;
            color: #18181b;
            background: #ffffff;
            outline: none;
            cursor: pointer;
        }

        /* LƯỚI SẢN PHẨM 3 CỘT (GIỐNG ẢNH MẪU 1 & 2) */
        .product-grid-3col {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 24px;
        }
        .product-item-card {
            background: #ffffff;
            border: 1px solid #e4e4e7;
            border-radius: 12px;
            padding: 16px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            position: relative;
            transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
        }
        .product-item-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 12px 28px rgba(0, 0, 0, 0.08);
            border-color: #111111;
        }

        /* KHUNG ẢNH & HIỆU ỨNG HOVER HIỆN "XEM CHI TIẾT" (ẢNH 2) */
        .card-img-wrap {
            width: 100%;
            height: 270px;
            background: #fafafa;
            border-radius: 8px;
            overflow: hidden;
            position: relative;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 14px;
        }
        .card-img-wrap img {
            max-width: 90%;
            max-height: 90%;
            object-fit: contain;
            transition: transform 0.4s ease;
        }
        .product-item-card:hover .card-img-wrap img {
            transform: scale(1.06);
        }
        .card-brand-tag-top {
            position: absolute;
            top: 10px;
            right: 12px;
            font-size: 10.5px;
            font-weight: 700;
            letter-spacing: 1.2px;
            color: #a1a1aa;
            text-transform: uppercase;
        }

        /* OVERLAY KHI HOVER (ẢNH 2) */
        .card-hover-overlay {
            position: absolute;
            inset: 0;
            background: rgba(18, 18, 20, 0.45);
            backdrop-filter: blur(2px);
            display: flex;
            align-items: center;
            justify-content: center;
            opacity: 0;
            visibility: hidden;
            transition: all 0.25s ease;
            z-index: 5;
        }
        .product-item-card:hover .card-hover-overlay {
            opacity: 1;
            visibility: visible;
        }
        .btn-view-detail {
            padding: 9px 18px;
            background: #ffffff;
            color: #111111 !important;
            border-radius: 30px;
            font-size: 12.5px;
            font-weight: 700;
            text-decoration: none;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.25);
            transition: transform 0.2s ease, background 0.2s ease;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }
        .btn-view-detail:hover {
            transform: scale(1.05);
            background: #f4f4f5;
        }
        .btn-hover-add-cart {
            padding: 9px 18px;
            background: #111111;
            color: #ffffff;
            border: 1px solid rgba(255, 255, 255, 0.3);
            border-radius: 30px;
            font-size: 12.5px;
            font-weight: 700;
            cursor: pointer;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.3);
            transition: transform 0.2s ease, background 0.2s ease;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }
        .btn-hover-add-cart:hover {
            transform: scale(1.05);
            background: #27272a;
            border-color: #ffffff;
        }

        /* CHI TIẾT DƯỚI ẢNH */
        .card-info {
            text-align: center;
        }
        .card-brand-name {
            font-size: 11px;
            letter-spacing: 1.5px;
            font-weight: 600;
            color: #71717a;
            text-transform: uppercase;
            margin-bottom: 5px;
        }
        .card-product-title {
            font-size: 14.5px;
            font-weight: 700;
            color: #18181b;
            margin: 0 0 8px 0;
            line-height: 1.35;
            min-height: 40px;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }
        .card-product-title a {
            color: #18181b;
            text-decoration: none;
            transition: color 0.2s;
        }
        .card-product-title a:hover {
            color: #111111;
        }
        .card-product-price {
            font-size: 15.5px;
            font-weight: 700;
            color: #111111;
            margin-bottom: 8px;
        }
        .card-meta-spec {
            font-size: 12px;
            color: #a1a1aa;
        }
    </style>

    <div class="shop-container">
        
        <!-- HEADER & BREADCRUMB -->
        <div class="shop-header-section">
            <h1 class="shop-main-title">Nước hoa</h1>
            <div class="shop-breadcrumb">
                <a href="Default.aspx">Trang chủ</a>
                <span>&rsaquo;</span>
                <span>Nước hoa</span>
            </div>
        </div>

        <!-- 2 CỘT CHÍNH -->
        <div class="shop-layout">
            
            <!-- BỘ LỌC BÊN TRÁI -->
            <aside class="filter-sidebar">
                <!-- TÌM KIẾM NHANH -->
                <div class="filter-group">
                    <div class="filter-title">Tìm kiếm</div>
                    <asp:TextBox ID="txtTimKiem" runat="server" CssClass="filter-search-box" placeholder="Tên nước hoa, thương hiệu..."></asp:TextBox>
                </div>

                <!-- BỘ SƯU TẬP NƯỚC HOA (PHÂN LOẠI) -->
                <div class="filter-group">
                    <div class="filter-title">Bộ sưu tập nước hoa</div>
                    <asp:DropDownList ID="ddlGioiTinh" runat="server" CssClass="filter-select">
                        <asp:ListItem Text="Tất cả phân loại" Value=""></asp:ListItem>
                        <asp:ListItem Text="Nước hoa Nam" Value="Nam"></asp:ListItem>
                        <asp:ListItem Text="Nước hoa Nữ" Value="Nữ"></asp:ListItem>
                        <asp:ListItem Text="Nước hoa Unisex" Value="Unisex"></asp:ListItem>
                    </asp:DropDownList>
                </div>

                <!-- THƯƠNG HIỆU -->
                <div class="filter-group">
                    <div class="filter-title">Thương hiệu</div>
                    <asp:DropDownList ID="ddlThuongHieu" runat="server" CssClass="filter-select">
                        <asp:ListItem Text="Tất cả thương hiệu" Value=""></asp:ListItem>
                        <asp:ListItem Text="Son Venin" Value="Son Venin"></asp:ListItem>
                        <asp:ListItem Text="Borntostandout" Value="Borntostandout"></asp:ListItem>
                        <asp:ListItem Text="Maison Rebatchi" Value="Maison Rebatchi"></asp:ListItem>
                        <asp:ListItem Text="Ex Nihilo" Value="Ex Nihilo"></asp:ListItem>
                        <asp:ListItem Text="State of Mind" Value="State of Mind"></asp:ListItem>
                        <asp:ListItem Text="Oddity" Value="Oddity"></asp:ListItem>
                        <asp:ListItem Text="Chanel" Value="Chanel"></asp:ListItem>
                        <asp:ListItem Text="Dior" Value="Dior"></asp:ListItem>
                        <asp:ListItem Text="Creed" Value="Creed"></asp:ListItem>
                        <asp:ListItem Text="Tom Ford" Value="Tom Ford"></asp:ListItem>
                        <asp:ListItem Text="Le Labo" Value="Le Labo"></asp:ListItem>
                        <asp:ListItem Text="Maison Francis Kurkdjian (MFK)" Value="MFK"></asp:ListItem>
                        <asp:ListItem Text="Kilian" Value="Kilian"></asp:ListItem>
                        <asp:ListItem Text="Gucci" Value="Gucci"></asp:ListItem>
                        <asp:ListItem Text="Versace" Value="Versace"></asp:ListItem>
                        <asp:ListItem Text="Armani" Value="Armani"></asp:ListItem>
                        <asp:ListItem Text="Narciso" Value="Narciso"></asp:ListItem>
                        <asp:ListItem Text="Jo Malone" Value="Jo Malone"></asp:ListItem>
                        <asp:ListItem Text="Byredo" Value="Byredo"></asp:ListItem>
                        <asp:ListItem Text="YSL" Value="YSL"></asp:ListItem>
                    </asp:DropDownList>
                </div>

                <!-- KHOẢNG GIÁ -->
                <div class="filter-group">
                    <div class="filter-title">Mức giá</div>
                    <asp:DropDownList ID="ddlMucGia" runat="server" CssClass="filter-select">
                        <asp:ListItem Text="Tất cả mức giá" Value=""></asp:ListItem>
                        <asp:ListItem Text="Dưới 3.000.000 đ" Value="under3m"></asp:ListItem>
                        <asp:ListItem Text="Từ 3.000.000 - 6.000.000 đ" Value="3mto6m"></asp:ListItem>
                        <asp:ListItem Text="Trên 6.000.000 đ" Value="above6m"></asp:ListItem>
                    </asp:DropDownList>
                </div>

                <!-- NÚT ÁP DỤNG -->
                <div class="filter-actions">
                    <asp:Button ID="btnLoc" runat="server" Text="Áp Dụng Lọc" CssClass="filter-btn-apply" OnClick="btnLoc_Click" />
                    <asp:Button ID="btnXoaLoc" runat="server" Text="Xóa" CssClass="filter-btn-reset" OnClick="btnXoaLoc_Click" />
                </div>

                <!-- BANNER NHỎ BỘ SƯU TẬP (ẢNH MẪU 1) -->
                <div class="sidebar-promo">
                    <img src="Images/hero_purple.jpg" alt="Bộ sưu tập hương gỗ" />
                    <h4>Hương gỗ & Niche 2026</h4>
                    <p>Khám phá chiều sâu quyến rũ độc bản</p>
                </div>
            </aside>

            <!-- KHU VỰC SẢN PHẨM BÊN PHẢI -->
            <main>
                <!-- TOOLBAR SẮP XẾP & ĐẾM KẾT QUẢ -->
                <div class="shop-toolbar">
                    <div class="results-count">
                        Hiển thị <b><asp:Label ID="lblSoLuong" runat="server">0</asp:Label></b> kiệt tác nước hoa
                    </div>

                    <div class="sort-control">
                        <label for="ddlSapXep">Sắp xếp:</label>
                        <asp:DropDownList ID="ddlSapXep" runat="server" CssClass="sort-select" AutoPostBack="true" OnSelectedIndexChanged="ddlSapXep_SelectedIndexChanged">
                            <asp:ListItem Text="Mặc định" Value="default"></asp:ListItem>
                            <asp:ListItem Text="Giá: Thấp đến Cao" Value="price_asc"></asp:ListItem>
                            <asp:ListItem Text="Giá: Cao đến Thấp" Value="price_desc"></asp:ListItem>
                            <asp:ListItem Text="Mới nhất" Value="newest"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>

                <!-- LƯỚI SẢN PHẨM 3 CỘT (REPEATER) -->
                <div class="product-grid-3col">
                    <asp:Repeater ID="rptSanPham" runat="server">
                        <ItemTemplate>
                            <div class="product-item-card">
                                <!-- KHUNG ẢNH VÀ HIỆU ỨNG HOVER "XEM CHI TIẾT" (ẢNH 2) -->
                                <div class="card-img-wrap">
                                    <span class="card-brand-tag-top"><%# Eval("ThuongHieu") %></span>
                                    <img src='Images/<%# Eval("HinhAnh") %>' alt='<%# Eval("TenSanPham") %>' />

                                    <!-- NÚT XEM CHI TIẾT & THÊM GIỎ HÀNG XUẤT HIỆN KHI HOVER -->
                                    <div class="card-hover-overlay">
                                        <div style="display: flex; flex-direction: column; gap: 8px; align-items: center;">
                                            <a href='ChiTietSanPham.aspx?MaSP=<%# Eval("MaSanPham") %>' class="btn-view-detail">
                                                <i class="bi bi-eye"></i> Xem chi tiết
                                            </a>
                                            <button type="button" class="btn-hover-add-cart" 
                                                data-id='<%# Eval("MaSanPham") %>' 
                                                data-name='<%# HttpUtility.HtmlAttributeEncode(Eval("TenSanPham").ToString()) %>' 
                                                data-brand='<%# HttpUtility.HtmlAttributeEncode(Eval("ThuongHieu").ToString()) %>' 
                                                data-price='<%# Eval("GiaBan") %>' 
                                                data-img='<%# Eval("HinhAnh") %>' 
                                                onclick="addCatalogItemToCart(this)">
                                                <i class="bi bi-bag-plus"></i> Thêm vào giỏ
                                            </button>
                                        </div>
                                    </div>
                                </div>

                                <!-- THÔNG TIN SẢN PHẨM -->
                                <div class="card-info">
                                    <div class="card-brand-name"><%# Eval("ThuongHieu") %> &bull; <%# Eval("GioiTinh") %></div>
                                    <h3 class="card-product-title">
                                        <a href='ChiTietSanPham.aspx?MaSP=<%# Eval("MaSanPham") %>'>
                                            <%# Eval("TenSanPham") %>
                                        </a>
                                    </h3>
                                    <div class="card-product-price">
                                        <%# string.Format("{0:N0} đ", Eval("GiaBan")) %>
                                    </div>
                                    <div class="card-meta-spec">
                                        <%# Eval("DungTich") %> ml &bull; <%# Eval("NongDo") %>
                                    </div>

                                    <!-- NÚT BẤM DƯỚI CARD CHO DI ĐỘNG & TRUY CẬP NHANH -->
                                    <div style="margin-top: 14px; display: flex; gap: 8px; justify-content: center;">
                                        <button type="button" class="btn-luxury-outline" style="padding: 6px 12px; font-size: 11.5px;"
                                            data-id='<%# Eval("MaSanPham") %>' 
                                            data-name='<%# HttpUtility.HtmlAttributeEncode(Eval("TenSanPham").ToString()) %>' 
                                            data-brand='<%# HttpUtility.HtmlAttributeEncode(Eval("ThuongHieu").ToString()) %>' 
                                            data-price='<%# Eval("GiaBan") %>' 
                                            data-img='<%# Eval("HinhAnh") %>' 
                                            onclick="addCatalogItemToCart(this)">
                                            <i class="bi bi-bag-plus"></i> Thêm giỏ
                                        </button>
                                        <a href='ChiTietSanPham.aspx?MaSP=<%# Eval("MaSanPham") %>' class="btn-luxury" style="padding: 6px 12px; font-size: 11.5px; text-decoration: none;">
                                            Chi tiết
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </main>

        </div>

    </div>

</asp:Content>
