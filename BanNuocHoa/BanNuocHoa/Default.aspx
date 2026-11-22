<%@ Page Title="Trang chủ - Haute Parfumerie" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="BanNuocHoa.Default" ResponseEncoding="utf-8" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    
    <style>
        /* CSS GIAO DIỆN HAUTE PARFUMERIE TRẮNG & NOIR SANG TRỌNG */
        .showcase-container {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
            color: #18181b;
        }

        /* 1. HERO SPOTLIGHT */
        .hero-spotlight {
            background: #ffffff;
            border: 1px solid #e4e4e7;
            border-radius: 16px;
            padding: 48px 56px;
            margin-bottom: 50px;
            box-shadow: 0 4px 25px rgba(0, 0, 0, 0.03);
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 50px;
            position: relative;
            overflow: hidden;
        }
        .hero-image-wrap {
            flex: 0 0 42%;
            display: flex;
            justify-content: center;
            align-items: center;
            position: relative;
        }
        .hero-image-wrap img {
            width: 100%;
            max-width: 380px;
            height: 380px;
            object-fit: cover;
            border-radius: 12px;
            box-shadow: 0 12px 35px rgba(0, 0, 0, 0.12);
            transition: transform 0.4s ease, opacity 0.3s ease;
        }
        .hero-content {
            flex: 1;
        }
        .hero-tag {
            display: inline-block;
            background: #f4f4f5;
            color: #18181b;
            border: 1px solid #e4e4e7;
            font-size: 11px;
            font-weight: 600;
            padding: 5px 14px;
            border-radius: 4px;
            letter-spacing: 2px;
            text-transform: uppercase;
            margin-bottom: 16px;
        }
        .hero-title {
            font-size: 38px;
            font-weight: 800;
            color: #111111;
            margin: 0 0 16px 0;
            line-height: 1.15;
            letter-spacing: -0.5px;
            font-family: "Playfair Display", Georgia, serif;
        }
        .hero-desc {
            color: #52525b;
            font-size: 14.5px;
            line-height: 1.7;
            margin: 0 0 28px 0;
            max-width: 580px;
        }
        .btn-pill-cta {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            padding: 12px 28px;
            background: #111111;
            color: #ffffff !important;
            border-radius: 6px;
            font-size: 13.5px;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.25s ease;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }
        .btn-pill-cta:hover {
            background: #27272a;
            transform: translateY(-1px);
            box-shadow: 0 6px 18px rgba(0, 0, 0, 0.18);
            color: #ffffff !important;
        }
        .hero-switcher-row {
            display: flex;
            gap: 12px;
            margin-top: 35px;
            padding-top: 25px;
            border-top: 1px solid #f0f0f2;
        }
        .hero-switcher-item {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 10px 14px;
            background: #ffffff;
            border: 1px solid #e4e4e7;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.2s ease;
            flex: 1;
        }
        .hero-switcher-item.active {
            border-color: #111111;
            background: #ffffff;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
            border-bottom: 2.5px solid #111111;
        }
        .hero-switcher-item:hover {
            border-color: #111111;
        }
        .hero-switcher-item img {
            width: 42px;
            height: 42px;
            object-fit: cover;
            border-radius: 6px;
        }
        .hero-switcher-name {
            font-size: 12px;
            font-weight: 600;
            color: #18181b;
            line-height: 1.3;
        }

        /* 2. BỘ SƯU TẬP NƯỚC HOA (WOMAN - UNISEX - MAN) */
        .section-header {
            text-align: center;
            margin-bottom: 35px;
        }
        .section-header h2 {
            font-size: 32px;
            font-weight: 800;
            color: #111111;
            margin: 0 0 8px 0;
            letter-spacing: -0.5px;
            font-family: "Playfair Display", Georgia, serif;
        }
        .section-header p {
            color: #71717a;
            font-size: 14.5px;
            margin: 0;
        }
        .collection-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 26px;
            margin-bottom: 60px;
        }
        .collection-card {
            height: 460px;
            border-radius: 14px;
            position: relative;
            overflow: hidden;
            text-decoration: none;
            display: flex;
            flex-direction: column;
            justify-content: flex-end;
            align-items: center;
            padding: 30px 20px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.08);
            transition: all 0.4s cubic-bezier(0.165, 0.84, 0.44, 1);
        }
        .collection-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.16);
        }
        .collection-card .bg-image {
            position: absolute;
            inset: 0;
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.6s ease;
            z-index: 1;
        }
        .collection-card:hover .bg-image {
            transform: scale(1.06);
        }
        .collection-card .overlay {
            position: absolute;
            inset: 0;
            background: linear-gradient(to top, rgba(10, 10, 15, 0.82) 0%, rgba(10, 10, 15, 0.3) 50%, rgba(10, 10, 15, 0.1) 100%);
            z-index: 2;
            transition: background 0.3s;
        }
        .collection-card:hover .overlay {
            background: linear-gradient(to top, rgba(10, 10, 15, 0.9) 0%, rgba(10, 10, 15, 0.4) 50%, rgba(10, 10, 15, 0.15) 100%);
        }
        .collection-card-content {
            position: relative;
            z-index: 3;
            text-align: center;
            width: 100%;
        }
        .collection-label {
            font-size: 26px;
            font-weight: 700;
            color: #ffffff;
            letter-spacing: 2px;
            margin-bottom: 16px;
            text-transform: uppercase;
            font-family: "Playfair Display", Georgia, serif;
        }
        .collection-arrow {
            width: 44px;
            height: 44px;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.2);
            backdrop-filter: blur(8px);
            border: 1px solid rgba(255, 255, 255, 0.4);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            color: #ffffff;
            font-size: 16px;
            transition: all 0.3s ease;
        }
        .collection-card:hover .collection-arrow {
            background: #ffffff;
            color: #111111;
            transform: scale(1.08);
        }

        /* 3. SẢN PHẨM BÁN CHẠY (BEST SELLERS) */
        .bestseller-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 22px;
            margin-bottom: 60px;
        }
        .product-card-luxury {
            background: #ffffff;
            border: 1px solid #e4e4e7;
            border-radius: 12px;
            padding: 18px;
            text-align: center;
            transition: all 0.3s ease;
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.03);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }
        .product-card-luxury:hover {
            transform: translateY(-4px);
            box-shadow: 0 12px 28px rgba(0, 0, 0, 0.08);
            border-color: #18181b;
        }
        .product-card-img-wrap {
            width: 100%;
            height: 220px;
            border-radius: 8px;
            overflow: hidden;
            margin-bottom: 14px;
            background: #fafafa;
        }
        .product-card-img-wrap img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.4s ease;
        }
        .product-card-luxury:hover .product-card-img-wrap img {
            transform: scale(1.05);
        }
        .product-card-brand {
            font-size: 11px;
            letter-spacing: 1.5px;
            font-weight: 600;
            color: #71717a;
            text-transform: uppercase;
            margin-bottom: 6px;
        }
        .product-card-name {
            font-size: 14px;
            font-weight: 700;
            color: #18181b;
            margin: 0 0 10px 0;
            line-height: 1.35;
            min-height: 38px;
        }
        .product-card-price {
            font-size: 15.5px;
            font-weight: 700;
            color: #111111;
            margin-bottom: 14px;
        }

        /* 4. BRAND STORY SECTION (SON VENIN EDITORIAL) */
        .story-section {
            border-radius: 16px;
            position: relative;
            overflow: hidden;
            padding: 65px 56px 42px 56px;
            margin-bottom: 60px;
            color: #ffffff;
            box-shadow: 0 12px 35px rgba(0, 0, 0, 0.16);
        }
        .story-bg-img {
            position: absolute;
            inset: 0;
            width: 100%;
            height: 100%;
            object-fit: cover;
            z-index: 1;
            transition: opacity 0.35s ease;
        }
        .story-overlay {
            position: absolute;
            inset: 0;
            background: linear-gradient(90deg, rgba(10, 10, 14, 0.92) 0%, rgba(10, 10, 14, 0.78) 42%, rgba(10, 10, 14, 0.18) 78%, rgba(10, 10, 14, 0.3) 100%);
            z-index: 2;
        }
        .story-content-wrap {
            position: relative;
            z-index: 3;
            max-width: 650px;
        }
        .story-title {
            font-size: 40px;
            font-weight: 700;
            font-family: "Playfair Display", Georgia, serif;
            letter-spacing: 0.5px;
            margin: 0 0 16px 0;
        }
        .story-desc {
            font-size: 14.5px;
            line-height: 1.75;
            color: #d4d4d8;
            margin: 0 0 28px 0;
        }
        .btn-story-cta {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 10px 26px;
            border: 1px solid rgba(255, 255, 255, 0.8);
            border-radius: 6px;
            color: #ffffff !important;
            font-size: 13.5px;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.25s ease;
            backdrop-filter: blur(5px);
        }
        .btn-story-cta:hover {
            background: #ffffff;
            color: #111111 !important;
        }
        .story-tabs-row {
            position: relative;
            z-index: 3;
            display: grid;
            grid-template-columns: repeat(6, 1fr);
            gap: 10px;
            margin-top: 48px;
        }
        .story-tab-card {
            background: rgba(0, 0, 0, 0.35);
            backdrop-filter: blur(8px);
            border: 1px solid rgba(255, 255, 255, 0.28);
            border-radius: 8px;
            padding: 10px 12px;
            min-height: 68px;
            cursor: pointer;
            transition: all 0.25s ease;
            text-align: left;
            text-decoration: none;
            color: #ffffff;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }
        .story-tab-card.active {
            background: #ffffff !important;
            color: #111111 !important;
            border-color: #ffffff !important;
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);
        }
        .story-tab-card:hover:not(.active) {
            background: rgba(255, 255, 255, 0.16);
            border-color: rgba(255, 255, 255, 0.5);
        }
        .story-tab-card .sub-tag {
            font-size: 9.5px;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            opacity: 0.75;
            display: block;
        }
        .story-tab-card.active .sub-tag {
            color: #71717a;
            opacity: 1;
        }
        .story-tab-card .tab-logo-mini {
            font-size: 8.5px;
            font-weight: 700;
            letter-spacing: 0.8px;
            text-transform: uppercase;
            opacity: 0;
            transition: opacity 0.2s;
            text-align: right;
            white-space: nowrap;
        }
        .story-tab-card.active .tab-logo-mini {
            opacity: 0.85;
            color: #111111;
        }
        .story-tab-card .name {
            font-size: 13px;
            font-weight: 700;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            margin-top: 6px;
        }
        .story-tab-card.active .name {
            color: #111111;
            font-size: 14px;
            font-weight: 800;
        }

        /* 5. COMMITMENT BADGES */
        .commitments-row {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            margin-bottom: 30px;
        }
        .commit-card {
            background: #ffffff;
            border: 1px solid #e4e4e7;
            border-radius: 12px;
            padding: 24px 20px;
            text-align: center;
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.02);
        }
        .commit-icon {
            font-size: 26px;
            margin-bottom: 12px;
            display: inline-block;
        }
        .commit-title {
            font-size: 14px;
            font-weight: 700;
            color: #18181b;
            margin-bottom: 6px;
        }
        .commit-desc {
            font-size: 12.5px;
            color: #71717a;
            line-height: 1.5;
            margin: 0;
        }
    </style>

    <div class="showcase-container">
        
        <!-- 1. HERO SPOTLIGHT KHÁM PHÁ HƯƠNG THƠM ĐỘC BẢN -->
        <section class="hero-spotlight">
            <div class="hero-image-wrap">
                <img id="spotlightImg" src="Images/hero_purple.jpg" alt="Borntostandout Purple Stain" />
            </div>
            <div class="hero-content">
                <span class="hero-tag">SPOTLIGHT FRAGRANCE</span>
                <h1 id="spotlightTitle" class="hero-title">Borntostandout Purple Stain</h1>
                <p id="spotlightDesc" class="hero-desc">
                    Borntostandout Purple Stain mang đến cảm giác sang trọng và lôi cuốn với hương saffron và quýt ở khởi đầu, hòa cùng hương hoa cam và caramel ấm áp ở giữa, và từ từ lan tỏa cùng lớp nền gỗ đàn hương, oud và xạ hương, tạo nên dư vị quyến rũ và kéo dài trên làn da.
                </p>
                <div>
                    <a id="spotlightBtn" href="DatHang.aspx?MaSP=8" class="btn-pill-cta">
                        Mua ngay &rarr;
                    </a>
                    <a href="SanPham.aspx" class="btn-luxury-outline" style="margin-left: 12px; padding: 11px 24px;">
                        Xem Toàn Bộ Danh Mục
                    </a>
                </div>

                <!-- 3 Thumbnail chọn nước hoa tương tác -->
                <div class="hero-switcher-row">
                    <div class="hero-switcher-item active" onclick="switchSpotlight(0)">
                        <img src="Images/hero_purple.jpg" alt="Purple Stain" />
                        <div>
                            <div class="hero-switcher-name">Borntostandout Purple Stain</div>
                        </div>
                    </div>
                    <div class="hero-switcher-item" onclick="switchSpotlight(1)">
                        <img src="Images/best_1.jpg" alt="Dior Sauvage" />
                        <div>
                            <div class="hero-switcher-name">Dior Sauvage Elixir</div>
                        </div>
                    </div>
                    <div class="hero-switcher-item" onclick="switchSpotlight(2)">
                        <img src="Images/best_2.jpg" alt="Bleu de Chanel" />
                        <div>
                            <div class="hero-switcher-name">Bleu de Chanel EDP</div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- 2. BỘ SƯU TẬP NƯỚC HOA (WOMAN - UNISEX - MAN) -->
        <section>
            <div class="section-header">
                <h2>Bộ sưu tập nước hoa</h2>
                <p>Khám phá thế giới hương thơm tinh tuyển theo từng phong cách và cá tính</p>
            </div>

            <div class="collection-grid">
                <!-- THẺ NỮ (WOMAN) -->
                <a href="SanPham.aspx?gender=Nu" class="collection-card">
                    <img src="Images/col_woman.jpg" alt="Bộ sưu tập Woman" class="bg-image" />
                    <div class="overlay"></div>
                    <div class="collection-card-content">
                        <div class="collection-label">Woman</div>
                        <div class="collection-arrow">&rarr;</div>
                    </div>
                </a>

                <!-- THẺ UNISEX -->
                <a href="SanPham.aspx?gender=Unisex" class="collection-card">
                    <img src="Images/col_unisex.jpg" alt="Bộ sưu tập Unisex" class="bg-image" />
                    <div class="overlay"></div>
                    <div class="collection-card-content">
                        <div class="collection-label">Unisex</div>
                        <div class="collection-arrow">&rarr;</div>
                    </div>
                </a>

                <!-- THẺ NAM (MAN) -->
                <a href="SanPham.aspx?gender=Nam" class="collection-card">
                    <img src="Images/col_man.jpg" alt="Bộ sưu tập Man" class="bg-image" />
                    <div class="overlay"></div>
                    <div class="collection-card-content">
                        <div class="collection-label">Man</div>
                        <div class="collection-arrow">&rarr;</div>
                    </div>
                </a>
            </div>
        </section>

        <!-- 3. SẢN PHẨM BÁN CHẠY (BEST SELLERS) -->
        <section>
            <div class="section-header">
                <h2>Sản phẩm bán chạy</h2>
                <p>Những tuyệt tác hương thơm luôn nằm trong danh sách yêu thích của giới mộ điệu</p>
            </div>

            <div class="bestseller-grid">
                <!-- SẢN PHẨM 1 -->
                <div class="product-card-luxury">
                    <a href="ChiTietSanPham.aspx?MaSP=2" class="product-card-img-wrap" style="display:block;">
                        <img src="Images/best_1.jpg" alt="Dior Sauvage EDP" />
                    </a>
                    <div class="product-card-brand">DIOR &bull; NAM</div>
                    <div class="product-card-name"><a href="ChiTietSanPham.aspx?MaSP=2" style="color:#18181b; text-decoration:none;">Dior Sauvage Eau de Parfum</a></div>
                    <div class="product-card-price">3.300.000 đ</div>
                    <div style="display:flex; gap:6px;">
                        <button type="button" class="btn-luxury-outline" style="flex:1; padding: 7px 6px; font-size: 11px; text-align:center;" data-id="2" data-name="Dior Sauvage Eau de Parfum" data-brand="Dior" data-price="3300000" data-img="best_1.jpg" onclick="addCatalogItemToCart(this)" title="Thêm vào giỏ hàng">
                            <i class="bi bi-bag-plus"></i> Giỏ
                        </button>
                        <a href="ChiTietSanPham.aspx?MaSP=2" class="btn-luxury-outline" style="padding: 7px 9px; font-size: 11.5px; text-align:center; text-decoration: none;" title="Xem chi tiết">
                            <i class="bi bi-eye"></i>
                        </a>
                        <a href="DatHang.aspx?MaSP=2" class="btn-luxury" style="padding: 7px 10px; font-size: 11.5px; text-align:center; text-decoration: none;">
                            Mua ngay
                        </a>
                    </div>
                </div>

                <!-- SẢN PHẨM 2 -->
                <div class="product-card-luxury">
                    <a href="ChiTietSanPham.aspx?MaSP=1" class="product-card-img-wrap" style="display:block;">
                        <img src="Images/best_2.jpg" alt="Bleu de Chanel EDP" />
                    </a>
                    <div class="product-card-brand">CHANEL &bull; NAM</div>
                    <div class="product-card-name"><a href="ChiTietSanPham.aspx?MaSP=1" style="color:#18181b; text-decoration:none;">Bleu de Chanel Eau de Parfum</a></div>
                    <div class="product-card-price">3.500.000 đ</div>
                    <div style="display:flex; gap:6px;">
                        <button type="button" class="btn-luxury-outline" style="flex:1; padding: 7px 6px; font-size: 11px; text-align:center;" data-id="1" data-name="Bleu de Chanel Eau de Parfum" data-brand="Chanel" data-price="3500000" data-img="best_2.jpg" onclick="addCatalogItemToCart(this)" title="Thêm vào giỏ hàng">
                            <i class="bi bi-bag-plus"></i> Giỏ
                        </button>
                        <a href="ChiTietSanPham.aspx?MaSP=1" class="btn-luxury-outline" style="padding: 7px 9px; font-size: 11.5px; text-align:center; text-decoration: none;" title="Xem chi tiết">
                            <i class="bi bi-eye"></i>
                        </a>
                        <a href="DatHang.aspx?MaSP=1" class="btn-luxury" style="padding: 7px 10px; font-size: 11.5px; text-align:center; text-decoration: none;">
                            Mua ngay
                        </a>
                    </div>
                </div>

                <!-- SẢN PHẨM 3 -->
                <div class="product-card-luxury">
                    <a href="ChiTietSanPham.aspx?MaSP=3" class="product-card-img-wrap" style="display:block;">
                        <img src="Images/best_3.jpg" alt="Creed Aventus" />
                    </a>
                    <div class="product-card-brand">CREED &bull; NICHE</div>
                    <div class="product-card-name"><a href="ChiTietSanPham.aspx?MaSP=3" style="color:#18181b; text-decoration:none;">Creed Aventus Royal Edition</a></div>
                    <div class="product-card-price">7.500.000 đ</div>
                    <div style="display:flex; gap:6px;">
                        <button type="button" class="btn-luxury-outline" style="flex:1; padding: 7px 6px; font-size: 11px; text-align:center;" data-id="3" data-name="Creed Aventus Royal Edition" data-brand="Creed" data-price="7500000" data-img="best_3.jpg" onclick="addCatalogItemToCart(this)" title="Thêm vào giỏ hàng">
                            <i class="bi bi-bag-plus"></i> Giỏ
                        </button>
                        <a href="ChiTietSanPham.aspx?MaSP=3" class="btn-luxury-outline" style="padding: 7px 9px; font-size: 11.5px; text-align:center; text-decoration: none;" title="Xem chi tiết">
                            <i class="bi bi-eye"></i>
                        </a>
                        <a href="DatHang.aspx?MaSP=3" class="btn-luxury" style="padding: 7px 10px; font-size: 11.5px; text-align:center; text-decoration: none;">
                            Mua ngay
                        </a>
                    </div>
                </div>

                <!-- SẢN PHẨM 4 -->
                <div class="product-card-luxury">
                    <a href="ChiTietSanPham.aspx?MaSP=8" class="product-card-img-wrap" style="display:block;">
                        <img src="Images/best_4.jpg" alt="Baccarat Rouge 540" />
                    </a>
                    <div class="product-card-brand">MFK &bull; UNISEX</div>
                    <div class="product-card-name"><a href="ChiTietSanPham.aspx?MaSP=8" style="color:#18181b; text-decoration:none;">Baccarat Rouge 540 Extrait</a></div>
                    <div class="product-card-price">8.600.000 đ</div>
                    <div style="display:flex; gap:6px;">
                        <button type="button" class="btn-luxury-outline" style="flex:1; padding: 7px 6px; font-size: 11px; text-align:center;" data-id="8" data-name="Baccarat Rouge 540 Extrait" data-brand="Maison Francis Kurkdjian" data-price="8600000" data-img="best_4.jpg" onclick="addCatalogItemToCart(this)" title="Thêm vào giỏ hàng">
                            <i class="bi bi-bag-plus"></i> Giỏ
                        </button>
                        <a href="ChiTietSanPham.aspx?MaSP=8" class="btn-luxury-outline" style="padding: 7px 9px; font-size: 11.5px; text-align:center; text-decoration: none;" title="Xem chi tiết">
                            <i class="bi bi-eye"></i>
                        </a>
                        <a href="DatHang.aspx?MaSP=8" class="btn-luxury" style="padding: 7px 10px; font-size: 11.5px; text-align:center; text-decoration: none;">
                            Mua ngay
                        </a>
                    </div>
                </div>
            </div>

            <div style="text-align: center; margin-bottom: 60px;">
                <a href="SanPham.aspx" class="btn-pill-cta" style="padding: 13px 34px;">
                    Xem Tất Cả 49+ Tuyệt Tác Mùi Hương &rarr;
                </a>
            </div>
        </section>

        <!-- 4. BRAND STORY SLIDESHOW - 6 THƯƠNG HIỆU NICHE CAO CẤP -->
        <section class="story-section">
            <img id="brandSlideImg" src="Images/brand_sonvenin.jpg" alt="Son Venin Atelier" class="story-bg-img" />
            <div class="story-overlay"></div>
            
            <div class="story-content-wrap" id="brandSlideContent">
                <h2 id="brandSlideTitle" class="story-title">Son Venin</h2>
                <p id="brandSlideDesc" class="story-desc">
                    Son Venin là thương hiệu nước hoa nghệ thuật đến từ Na Uy, được sáng lập với tinh thần tối giản và chiều sâu cảm xúc Bắc Âu. Mỗi mùi hương của Son Venin là sự đối thoại tinh tế giữa thiên nhiên khắc nghiệt và vẻ đẹp trong trẻo, giữa ánh sáng và bóng tối, giữa hiện đại và hoài niệm.
                </p>
                <a id="brandSlideBtn" href="SanPham.aspx?brand=Son+Venin" class="btn-story-cta">
                    Xem thêm &rarr;
                </a>
            </div>

            <!-- Các bộ sưu tập Niche ở chân Banner (6 Slides) -->
            <div class="story-tabs-row">
                <div class="story-tab-card active" onclick="onBrandTabClick(0, event)">
                    <div style="display: flex; justify-content: space-between; align-items: flex-start;">
                        <span class="sub-tag">House of</span>
                        <span class="tab-logo-mini">SON VENIN</span>
                    </div>
                    <div class="name">Son Venin</div>
                </div>

                <div class="story-tab-card" onclick="onBrandTabClick(1, event)">
                    <div style="display: flex; justify-content: space-between; align-items: flex-start;">
                        <span class="sub-tag">Collection</span>
                        <span class="tab-logo-mini">BORNTOSTANDOUT</span>
                    </div>
                    <div class="name">Borntostandout</div>
                </div>

                <div class="story-tab-card" onclick="onBrandTabClick(2, event)">
                    <div style="display: flex; justify-content: space-between; align-items: flex-start;">
                        <span class="sub-tag">Collection</span>
                        <span class="tab-logo-mini">M. REBATCHI</span>
                    </div>
                    <div class="name">Maison Rebatchi</div>
                </div>

                <div class="story-tab-card" onclick="onBrandTabClick(3, event)">
                    <div style="display: flex; justify-content: space-between; align-items: flex-start;">
                        <span class="sub-tag">Collection</span>
                        <span class="tab-logo-mini">EX NIHILO</span>
                    </div>
                    <div class="name">Ex Nihilo</div>
                </div>

                <div class="story-tab-card" onclick="onBrandTabClick(4, event)">
                    <div style="display: flex; justify-content: space-between; align-items: flex-start;">
                        <span class="sub-tag">Collection</span>
                        <span class="tab-logo-mini">STATE OF MIND</span>
                    </div>
                    <div class="name">State of Mind</div>
                </div>

                <div class="story-tab-card" onclick="onBrandTabClick(5, event)">
                    <div style="display: flex; justify-content: space-between; align-items: flex-start;">
                        <span class="sub-tag">Collection</span>
                        <span class="tab-logo-mini">ODDITY</span>
                    </div>
                    <div class="name">Oddity</div>
                </div>
            </div>
        </section>

        <!-- 5. CAM KẾT DỊCH VỤ KHÁCH HÀNG HOÀNG GIA (BOOTSTRAP ICONS) -->
        <section class="commitments-row">
            <div class="commit-card">
                <div class="commit-icon"><i class="bi bi-patch-check" style="font-size: 28px; color: #18181b;"></i></div>
                <div class="commit-title">100% Chính Hãng Niche</div>
                <p class="commit-desc">Cam kết nguyên seal, xuất xứ minh bạch từ các nhà mốt danh tiếng hàng đầu.</p>
            </div>
            <div class="commit-card">
                <div class="commit-icon"><i class="bi bi-truck" style="font-size: 28px; color: #18181b;"></i></div>
                <div class="commit-title">Freeship Hỏa Tốc</div>
                <p class="commit-desc">Giao hàng bọc chống sốc đa lớp, tặng kèm hộp quà và thiệp chúc cao cấp.</p>
            </div>
            <div class="commit-card">
                <div class="commit-icon"><i class="bi bi-headset" style="font-size: 28px; color: #18181b;"></i></div>
                <div class="commit-title">Tư Vấn Mùi Hương 24/7</div>
                <p class="commit-desc">Chuyên gia hương thơm hỗ trợ tìm nốt hương tôn vinh bản sắc riêng của bạn.</p>
            </div>
            <div class="commit-card">
                <div class="commit-icon"><i class="bi bi-arrow-repeat" style="font-size: 28px; color: #18181b;"></i></div>
                <div class="commit-title">Đổi Trả Uy Tín 7 Ngày</div>
                <p class="commit-desc">Chính sách bảo hành và đổi mới an tâm tuyệt đối khi nhận hàng.</p>
            </div>
        </section>

    </div>

    <!-- JAVASCRIPT ĐỔI SPOTLIGHT NƯỚC HOA MƯỢT MÀ -->
    <script>
        var perfumes = [
            {
                title: "Borntostandout Purple Stain",
                desc: "Borntostandout Purple Stain mang đến cảm giác sang trọng và lôi cuốn với hương saffron và quýt ở khởi đầu, hòa cùng hương hoa cam và caramel ấm áp ở giữa, và từ từ lan tỏa cùng lớp nền gỗ đàn hương, oud và xạ hương, tạo nên dư vị quyến rũ và kéo dài trên làn da.",
                img: "Images/hero_purple.jpg",
                buyUrl: "DatHang.aspx?MaSP=8"
            },
            {
                title: "Dior Sauvage Elixir / EDP",
                desc: "Biểu tượng của sự nam tính mãnh liệt và quyền lực với nốt hương cam bergamot Calabria tươi mát, hòa quyện hạt tiêu cay nồng và lớp nền long diên hương quý hiếm, lan tỏa phong thái đĩnh đạc và cuốn hút.",
                img: "Images/best_1.jpg",
                buyUrl: "DatHang.aspx?MaSP=2"
            },
            {
                title: "Bleu de Chanel Eau de Parfum",
                desc: "Khúc ca tự do tôn vinh người đàn ông độc lập với gỗ tuyết tùng New Caledonia nồng nàn, hòa cùng đậu tonka và hổ phách ấm áp. Một mùi hương vượt thời gian chuẩn mực của đẳng cấp thượng lưu.",
                img: "Images/best_2.jpg",
                buyUrl: "DatHang.aspx?MaSP=1"
            }
        ];

        function switchSpotlight(index) {
            var p = perfumes[index];
            var imgEl = document.getElementById("spotlightImg");
            var titleEl = document.getElementById("spotlightTitle");
            var descEl = document.getElementById("spotlightDesc");
            var btnEl = document.getElementById("spotlightBtn");

            imgEl.style.opacity = "0.3";
            setTimeout(function () {
                imgEl.src = p.img;
                imgEl.alt = p.title;
                titleEl.innerText = p.title;
                descEl.innerText = p.desc;
                btnEl.href = p.buyUrl;
                imgEl.style.opacity = "1";
            }, 180);

            var items = document.querySelectorAll(".hero-switcher-item");
            items.forEach(function (el, idx) {
                if (idx === index) el.classList.add("active");
                else el.classList.remove("active");
            });
        }

        // ==========================================
        // JAVASCRIPT SLIDESHOW 6 THƯƠNG HIỆU NICHE
        // ==========================================
        var brandSlides = [
            {
                name: "Son Venin",
                title: "Son Venin",
                desc: "Son Venin là thương hiệu nước hoa nghệ thuật đến từ Na Uy, được sáng lập với tinh thần tối giản và chiều sâu cảm xúc Bắc Âu. Mỗi mùi hương của Son Venin là sự đối thoại tinh tế giữa thiên nhiên khắc nghiệt và vẻ đẹp trong trẻo, giữa ánh sáng và bóng tối, giữa hiện đại và hoài niệm.",
                img: "Images/brand_sonvenin.jpg",
                brandParam: "Son Venin"
            },
            {
                name: "Borntostandout",
                title: "Borntostandout",
                desc: "Born to Stand Out là thương hiệu nước hoa niche đến từ Hàn Quốc, ra đời năm 2020 dưới bàn tay sáng tạo của Young Gyu Yoo. Mang tinh thần nổi loạn và tự do, thương hiệu hướng đến việc phá vỡ ranh giới giữa nghệ thuật và mùi hương. Với phong cách gợi cảm, táo bạo và đầy cá tính, Born to Stand Out nhanh chóng trở thành biểu tượng cho những ai dám khác biệt.",
                img: "Images/brand_borntostandout.jpg",
                brandParam: "Borntostandout"
            },
            {
                name: "Maison Rebatchi",
                title: "Maison Rebatchi",
                desc: "Maison Rebatchi là thương hiệu nước hoa niche của Pháp, được thành lập năm 2018 bởi Mohamed Rebatchi. Kết hợp giữa nghệ thuật chế tác truyền thống và tinh thần đương đại, Maison Rebatchi mang đến những sáng tạo tinh tế, phản ánh hành trình cảm xúc và ký ức của người sáng lập.",
                img: "Images/brand_rebatchi.jpg",
                brandParam: "Maison Rebatchi"
            },
            {
                name: "Ex Nihilo",
                title: "Ex Nihilo",
                desc: "Ex Nihilo là thương hiệu nước hoa niche ra đời tại Paris năm 2013, do Sylvie Loday, Olivier Royère và Benoît Verdier sáng lập. Mang tinh thần tự do và sáng tạo, Ex Nihilo phá vỡ mọi khuôn mẫu truyền thống trong nghệ thuật chế tác hương. Thương hiệu nhanh chóng khẳng định vị thế với những mùi hương độc bản, sang trọng và dịch vụ cá nhân hóa đặc trưng 'Osmologue'.",
                img: "Images/brand_exnihilo.jpg",
                brandParam: "Ex Nihilo"
            },
            {
                name: "State of Mind",
                title: "State of Mind",
                desc: "State of Mind là thương hiệu nước hoa niche Pháp, ra đời năm 2016 bởi Catherine Laskine-Balandina. Lấy cảm hứng từ nghệ thuật, trà và triết lý sống, thương hiệu mang đến trải nghiệm hương thơm tinh tế, khơi gợi cảm xúc và sự tĩnh tại nội tâm. Mỗi sáng tạo là sự hòa quyện giữa hương, vị và ý niệm, tái hiện hành trình khám phá bản ngã. Với triết lý 'Perfume is a state...'",
                img: "Images/brand_stateofmind.jpg",
                brandParam: "State of Mind"
            },
            {
                name: "Oddity",
                title: "Oddity",
                desc: "Oddity là thương hiệu nước hoa độc lập, nổi bật với sự phá cách và sáng tạo táo bạo. Lấy cảm hứng từ những khía cạnh độc đáo của cuộc sống, mỗi mùi hương của Oddity mang đậm chất nghệ thuật, cá tính và khác biệt, dành cho những ai yêu thích sự mới lạ và không quay lưng lại với cái tôi.",
                img: "Images/brand_oddity.jpg",
                brandParam: "Oddity"
            }
        ];

        var curBrandIdx = 0;

        function switchBrandSlide(index) {
            curBrandIdx = index;
            var b = brandSlides[index];
            var imgEl = document.getElementById("brandSlideImg");
            var titleEl = document.getElementById("brandSlideTitle");
            var descEl = document.getElementById("brandSlideDesc");
            var btnEl = document.getElementById("brandSlideBtn");
            var contentWrap = document.getElementById("brandSlideContent");

            imgEl.style.opacity = "0.2";
            contentWrap.style.opacity = "0.2";

            setTimeout(function () {
                imgEl.src = b.img;
                imgEl.alt = b.title;
                titleEl.innerText = b.title;
                descEl.innerText = b.desc;
                btnEl.href = "SanPham.aspx?brand=" + encodeURIComponent(b.brandParam);
                imgEl.style.opacity = "1";
                contentWrap.style.opacity = "1";
            }, 180);

            var tabs = document.querySelectorAll(".story-tab-card");
            tabs.forEach(function (tab, idx) {
                if (idx === index) tab.classList.add("active");
                else tab.classList.remove("active");
            });
        }

        function onBrandTabClick(index, event) {
            if (curBrandIdx === index) {
                // Đã ở tab này, bấm vào sẽ tự chuyển sang Danh mục tự động lọc theo thương hiệu
                window.location.href = "SanPham.aspx?brand=" + encodeURIComponent(brandSlides[index].brandParam);
                return;
            }
            switchBrandSlide(index);
        }
    </script>
</asp:Content>
