<%@ Page Title="Đơn hàng của tôi" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DonHangCuaToi.aspx.cs" Inherits="BanNuocHoa.DonHangCuaToi" ResponseEncoding="utf-8" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .orders-page-container {
            max-width: 920px;
            margin: 0 auto;
            padding-bottom: 40px;
        }
        .orders-header {
            text-align: center;
            margin-bottom: 32px;
            padding-top: 10px;
        }
        .orders-tag {
            display: inline-block;
            background: #f4f4f5;
            color: #18181b;
            border: 1px solid #e4e4e7;
            padding: 5px 16px;
            border-radius: 4px;
            font-weight: 600;
            font-size: 11px;
            letter-spacing: 2px;
            margin-bottom: 12px;
            text-transform: uppercase;
        }
        .orders-title {
            color: #111111;
            font-size: 30px;
            font-weight: 800;
            margin: 0 0 8px 0;
            font-family: 'Playfair Display', Georgia, serif;
        }
        .orders-subtitle {
            color: #71717a;
            font-size: 14px;
            margin: 0;
        }

        /* THẺ ĐƠN HÀNG SANG TRỌNG (ORDER CARD) */
        .order-card-luxury {
            background: #ffffff;
            border: 1px solid #e4e4e7;
            border-radius: 12px;
            margin-bottom: 22px;
            box-shadow: 0 2px 14px rgba(0, 0, 0, 0.03);
            overflow: hidden;
            transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1);
            display: block;
            text-decoration: none;
            color: inherit;
        }
        .order-card-luxury:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.08);
            border-color: #18181b;
        }
        .order-card-header {
            padding: 15px 24px;
            border-bottom: 1px solid #f4f4f5;
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: #fafafa;
        }
        .order-card-meta {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 13px;
        }
        .order-code {
            font-weight: 800;
            color: #111111;
            letter-spacing: 0.5px;
        }
        .order-dot {
            color: #d4d4d8;
        }
        .order-date {
            color: #71717a;
            font-size: 12.5px;
        }

        /* HUY HIỆU TRẠNG THÁI */
        .status-pill {
            font-size: 12px;
            font-weight: 700;
            padding: 5px 13px;
            border-radius: 20px;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            letter-spacing: 0.3px;
        }
        .status-cho-xac-nhan {
            background: #fef3c7;
            color: #92400e;
            border: 1px solid #fde68a;
        }
        .status-dang-xu-ly {
            background: #e0e7ff;
            color: #3730a3;
            border: 1px solid #c7d2fe;
        }
        .status-dang-giao {
            background: #e0f2fe;
            color: #0369a1;
            border: 1px solid #bae6fd;
        }
        .status-da-giao {
            background: #dcfce7;
            color: #166534;
            border: 1px solid #bbf7d0;
        }
        .status-da-huy {
            background: #f4f4f5;
            color: #71717a;
            border: 1px solid #e4e4e7;
        }

        /* NỘI DUNG SẢN PHẨM ĐẦU TIÊN */
        .order-card-body {
            padding: 20px 24px;
            display: flex;
            align-items: center;
            gap: 20px;
            cursor: pointer;
        }
        .order-prod-thumb {
            width: 82px;
            height: 82px;
            object-fit: cover;
            border-radius: 8px;
            border: 1px solid #e4e4e7;
            background: #fafafa;
            flex-shrink: 0;
            transition: transform 0.2s ease;
        }
        .order-card-luxury:hover .order-prod-thumb {
            transform: scale(1.04);
        }
        .order-prod-info {
            flex: 1;
            min-width: 0;
        }
        .order-prod-brand {
            font-size: 11px;
            letter-spacing: 1.2px;
            text-transform: uppercase;
            color: #a1a1aa;
            font-weight: 700;
            margin-bottom: 3px;
        }
        .order-prod-title {
            font-size: 15.5px;
            font-weight: 700;
            color: #18181b;
            margin-bottom: 5px;
            line-height: 1.35;
        }
        .order-prod-spec {
            font-size: 13px;
            color: #71717a;
            margin-bottom: 4px;
        }
        .order-more-items {
            font-size: 12.5px;
            color: #52525b;
            font-weight: 600;
            margin-top: 6px;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            background: #f4f4f5;
            padding: 3px 10px;
            border-radius: 4px;
        }
        .order-prod-price-col {
            text-align: right;
            padding-left: 12px;
            flex-shrink: 0;
        }
        .order-prod-price-tag {
            font-size: 15px;
            font-weight: 700;
            color: #18181b;
        }

        /* FOOTER ĐƠN HÀNG */
        .order-card-footer {
            padding: 16px 24px;
            border-top: 1px solid #f4f4f5;
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: #ffffff;
            flex-wrap: wrap;
            gap: 14px;
        }
        .order-total-summary {
            display: flex;
            align-items: baseline;
            gap: 10px;
        }
        .order-total-price {
            font-size: 19px;
            font-weight: 800;
            color: #111111;
        }
        .order-actions-group {
            display: flex;
            gap: 10px;
            align-items: center;
        }
        .btn-order-detail {
            background: #111111;
            color: #ffffff !important;
            padding: 8px 18px;
            border-radius: 6px;
            font-size: 13px;
            font-weight: 700;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            transition: all 0.2s ease;
            letter-spacing: 0.3px;
        }
        .btn-order-detail:hover {
            background: #27272a;
            transform: translateY(-1px);
        }
        .btn-order-cancel {
            background: #ffffff;
            color: #dc2626;
            border: 1px solid #fca5a5;
            padding: 8px 16px;
            border-radius: 6px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s ease;
        }
        .btn-order-cancel:hover {
            background: #fef2f2;
            border-color: #dc2626;
        }
    </style>

    <div class="orders-page-container">
        <!-- HEADER TIÊU ĐỀ -->
        <div class="orders-header">
            <span class="orders-tag">HAUTE PARFUMERIE ORDERS</span>
            <h2 class="orders-title">LỊCH SỬ ĐƠN ĐẶT HÀNG</h2>
            <p class="orders-subtitle">Theo dõi hành trình và trạng thái từng kiện nước hoa cao cấp bạn đã đặt</p>
        </div>
        
        <asp:Label ID="lblThongBao" runat="server" style="display:block; text-align:center; margin-bottom: 20px; font-weight:600;"></asp:Label>

        <!-- NẾU CHƯA CÓ ĐƠN HÀNG NÀO (EMPTY STATE) -->
        <asp:Panel ID="pnlEmpty" runat="server" Visible="false" style="text-align: center; padding: 60px 20px; background: #ffffff; border: 1px solid #e4e4e7; border-radius: 12px; box-shadow: 0 4px 20px rgba(0,0,0,0.03);">
            <i class="bi bi-bag-x" style="font-size: 56px; color: #d4d4d8; display: block; margin-bottom: 16px;"></i>
            <h3 style="font-size: 18px; font-weight: 800; color: #18181b; margin-bottom: 8px;">Bạn chưa có đơn đặt hàng nào</h3>
            <p style="font-size: 13.5px; color: #71717a; margin-bottom: 24px;">Hãy khám phá các tuyệt tác nước hoa niche độc bản và thêm chai bạn yêu thích vào giỏ hàng nhé.</p>
            <a href="SanPham.aspx" class="btn-luxury" style="padding: 11px 26px; font-size: 13px; text-decoration: none;">KHÁM PHÁ NƯỚC HOA NGAY &rarr;</a>
        </asp:Panel>

        <!-- DANH SÁCH ĐƠN HÀNG TRÌNH BÀY DẠNG MỤC RIÊNG BIỆT (KHÔNG DÙNG BẢNG) -->
        <asp:Repeater ID="rptDonHang" runat="server" OnItemCommand="rptDonHang_ItemCommand">
            <ItemTemplate>
                <div class="order-card-luxury">
                    <!-- HEADER CỦA ĐƠN HÀNG -->
                    <div class="order-card-header">
                        <div class="order-card-meta">
                            <i class="bi bi-box2-heart" style="font-size: 17px; color: #18181b;"></i>
                            <span class="order-code">ĐƠN HÀNG #<%# Eval("MaDonHang") %></span>
                            <span class="order-dot">&bull;</span>
                            <span class="order-date"><i class="bi bi-clock" style="font-size: 12px;"></i> <%# string.Format("{0:dd/MM/yyyy HH:mm}", Eval("NgayDatHang")) %></span>
                        </div>
                        <div>
                            <span class='status-pill <%# GetStatusClass(Eval("TrangThaiDonHang").ToString()) %>'>
                                <%# GetStatusIcon(Eval("TrangThaiDonHang").ToString()) %>
                                <%# Eval("TrangThaiDonHang") %>
                            </span>
                        </div>
                    </div>

                    <!-- THÂN THẺ: HÌNH ẢNH & THÔNG TIN CỦA 1 SẢN PHẨM ĐẦU TIÊN TRONG ĐƠN -->
                    <div class="order-card-body" onclick='window.location="ChiTietDonHang.aspx?MaDH=<%# Eval("MaDonHang") %>"'>
                        <img src='Images/<%# string.IsNullOrEmpty(Eval("FirstHinhAnh") as string) ? "sp_chanel.jpg" : Eval("FirstHinhAnh") %>' 
                             alt='<%# Eval("FirstTenSP") %>' 
                             class="order-prod-thumb" 
                             onerror="this.src='Images/sp_chanel.jpg'" />

                        <div class="order-prod-info">
                            <div class="order-prod-brand"><%# Eval("FirstThuongHieu") ?? "HAUTE PARFUMERIE" %></div>
                            <div class="order-prod-title">
                                <%# Eval("FirstTenSP") ?? "Tuyệt tác nước hoa" %>
                            </div>
                            <div class="order-prod-spec">
                                Dung tích: <b><%# Eval("FirstDungTich") ?? 100 %> ml</b> &bull; Nồng độ: <b><%# Eval("FirstNongDo") ?? "EDP" %></b> &bull; SL: <b>x<%# Eval("FirstSoLuong") ?? 1 %></b>
                            </div>
                            
                            <%# (Convert.ToInt32(Eval("TongSoLoaiSP")) > 1) 
                                ? "<div class='order-more-items'><i class='bi bi-plus-circle'></i> và " + (Convert.ToInt32(Eval("TongSoLoaiSP")) - 1) + " sản phẩm khác trong đơn này</div>" 
                                : "" %>
                        </div>

                        <div class="order-prod-price-col">
                            <div style="font-size: 11px; color: #a1a1aa; text-transform: uppercase; margin-bottom: 2px;">Đơn giá</div>
                            <div class="order-prod-price-tag">
                                <%# string.Format("{0:N0} đ", Eval("FirstDonGia") ?? Eval("TongTien")) %>
                            </div>
                        </div>
                    </div>

                    <!-- CHÂN THẺ ĐƠN HÀNG: TỔNG TIỀN VÀ CÁC NÚT BẤM -->
                    <div class="order-card-footer">
                        <div class="order-total-summary">
                            <span style="font-size: 13.5px; color: #71717a;">
                                Tổng thanh toán (<b><%# Eval("TongSoLuongChai") %></b> chai):
                            </span>
                            <span class="order-total-price">
                                <%# string.Format("{0:N0} đ", Eval("TongTien")) %>
                            </span>
                        </div>

                        <div class="order-actions-group">
                            <a href='ChiTietDonHang.aspx?MaDH=<%# Eval("MaDonHang") %>' class="btn-order-detail" title="Xem chi tiết đơn hàng này">
                                <i class="bi bi-receipt"></i> Xem chi tiết đơn
                            </a>
                            <asp:Button ID="btnHuyDon" runat="server" Text="Hủy đơn" 
                                CssClass="btn-order-cancel" 
                                CommandName="HuyDon" 
                                CommandArgument='<%# Eval("MaDonHang") %>'
                                Visible='<%# Eval("TrangThaiDonHang").ToString() == "Chờ xác nhận" %>'
                                OnClientClick="return confirm('Bạn có chắc chắn muốn hủy đơn hàng này?');" />
                        </div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>
</asp:Content>
