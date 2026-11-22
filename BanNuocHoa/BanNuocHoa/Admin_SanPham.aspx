<%@ Page Title="Quản lý sản phẩm" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Admin_SanPham.aspx.cs" Inherits="BanNuocHoa.Admin_SanPham" ResponseEncoding="utf-8" MaintainScrollPositionOnPostBack="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!-- HEADER ADMIN BANNER SANG TRỌNG -->
    <div style="display: flex; justify-content: space-between; align-items: center; background: #ffffff; border: 1px solid #e4e4e7; border-radius: 12px; padding: 24px 32px; margin-bottom: 28px; box-shadow: 0 4px 20px rgba(0, 0, 0, 0.03);">
        <div>
            <span style="display: inline-block; background: #f4f4f5; color: #18181b; border: 1px solid #e4e4e7; padding: 4px 14px; border-radius: 4px; font-weight: 600; font-size: 11px; letter-spacing: 1.5px; text-transform: uppercase; margin-bottom: 8px;">
                ADMIN DASHBOARD
            </span>
            <h2 style="color: #111111; font-size: 26px; font-weight: 800; margin: 0 0 5px 0; font-family: 'Playfair Display', Georgia, serif;">QUẢN LÝ DANH MỤC NƯỚC HOA</h2>
            <p style="color: #71717a; font-size: 13.5px; margin: 0;">Xem, chỉnh sửa đơn giá, cập nhật kho hoặc xóa sản phẩm khỏi hệ thống</p>
        </div>
        <div>
            <asp:Button ID="btnThemMoi" runat="server" Text="+ THÊM NƯỚC HOA MỚI" CssClass="btn-luxury" style="padding: 10px 22px; font-size: 13px;" OnClick="btnThemMoi_Click" />
        </div>
    </div>

    <asp:Label ID="lblThongBao" runat="server" style="display:block; text-align:center; margin-bottom:15px; font-weight:600;"></asp:Label>

    <!-- BẢNG GRIDVIEW SẢN PHẨM LUXURY -->
    <asp:GridView ID="gvAdminSP" runat="server" CssClass="grid-luxury" AutoGenerateColumns="False" DataKeyNames="MaSanPham" OnRowCommand="gvAdminSP_RowCommand" OnRowDataBound="gvAdminSP_RowDataBound">
        <Columns>
            <asp:TemplateField HeaderText="Mã" HeaderStyle-Width="65px">
                <ItemTemplate>
                    <span style="font-weight: 600; color: #71717a; font-size: 12.5px;">#<%# Eval("MaSanPham") %></span>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Sản Phẩm" ItemStyle-HorizontalAlign="Left" HeaderStyle-HorizontalAlign="Left">
                <ItemTemplate>
                    <div style="display: flex; align-items: center; gap: 14px; text-align: left;">
                        <img src='<%# ResolveProductImg(Eval("HinhAnh")) %>' 
                             alt='<%# Eval("TenSanPham") %>' 
                             onerror="this.src='Images/sp_chanel.jpg';"
                             style="width: 54px; height: 54px; object-fit: cover; border-radius: 6px; border: 1px solid #e4e4e7; background: #fafafa; flex-shrink: 0;" />
                        <div>
                            <a href='Admin_SuaSanPham.aspx?MaSP=<%# Eval("MaSanPham") %>' style="font-weight: 700; color: #18181b; font-size: 13.5px; line-height: 1.4; text-decoration: none; display: block;">
                                <%# Eval("TenSanPham") %>
                            </a>
                            <div style="font-size: 11.5px; color: #71717a; margin-top: 3px;">
                                <span style="font-family: monospace; background: #f4f4f5; color: #52525b; padding: 1px 6px; border-radius: 3px;">SKU: <%# Eval("MaSanPham") %></span>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:BoundField DataField="ThuongHieu" HeaderText="Thương Hiệu" HeaderStyle-Width="130px" />
            <asp:BoundField DataField="DungTich" HeaderText="Dung Tích" DataFormatString="{0} ml" HeaderStyle-Width="95px" />
            <asp:BoundField DataField="GiaBan" HeaderText="Giá Bán" DataFormatString="{0:N0} đ" ItemStyle-Font-Bold="true" ItemStyle-ForeColor="#18181b" HeaderStyle-Width="120px" />
            
            <asp:TemplateField HeaderText="Tồn Kho" HeaderStyle-Width="105px">
                <ItemTemplate>
                    <span style='font-weight: 600; color: <%# Convert.ToInt32(Eval("SoLuongTon")) <= 5 ? "#dc2626" : "#27272a" %>;'>
                        <%# Eval("SoLuongTon") %> chai
                    </span>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Trạng Thái" HeaderStyle-Width="130px">
                <ItemTemplate>
                    <%# GetKinhDoanhBadge(Eval("TrangThai")) %>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Thao Tác" HeaderStyle-Width="110px">
                <ItemTemplate>
                    <div style="display: inline-flex; align-items: center; justify-content: center; gap: 8px;">
                        <a href='Admin_SuaSanPham.aspx?MaSP=<%# Eval("MaSanPham") %>' 
                           title="Sửa sản phẩm" 
                           style="display: inline-flex; align-items: center; justify-content: center; width: 34px; height: 34px; border-radius: 6px; border: 1px solid #e4e4e7; background: #ffffff; color: #18181b; font-size: 15px; text-decoration: none; transition: all 0.2s; box-shadow: 0 1px 2px rgba(0,0,0,0.04);"
                           onmouseover="this.style.borderColor='#18181b'; this.style.backgroundColor='#f4f4f5';" 
                           onmouseout="this.style.borderColor='#e4e4e7'; this.style.backgroundColor='#ffffff';">
                            <i class="bi bi-pencil-square"></i>
                        </a>
                        
                        <asp:LinkButton ID="btnXoa" runat="server" 
                            title="Xóa sản phẩm" 
                            style="display: inline-flex; align-items: center; justify-content: center; width: 34px; height: 34px; border-radius: 6px; border: 1px solid #fecdd3; background: #ffffff; color: #e11d48; font-size: 15px; text-decoration: none; cursor: pointer; transition: all 0.2s; box-shadow: 0 1px 2px rgba(0,0,0,0.04);"
                            onmouseover="this.style.borderColor='#e11d48'; this.style.backgroundColor='#fff1f2';" 
                            onmouseout="this.style.borderColor='#fecdd3'; this.style.backgroundColor='#ffffff';"
                            CommandName="XoaSP" CommandArgument='<%# Eval("MaSanPham") %>'
                            OnClientClick="return confirm('Bạn có chắc chắn muốn xóa nước hoa này?');">
                            <i class="bi bi-trash3"></i>
                        </asp:LinkButton>
                    </div>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>

    <style>
        tr[id^="sp-"] {
            scroll-margin-top: 110px;
            transition: background-color 0.3s ease;
        }
        @keyframes highlightProductFade {
            0% {
                background-color: #fef08a !important;
            }
            35% {
                background-color: #fef9c3 !important;
            }
            100% {
                background-color: transparent !important;
            }
        }
        .row-just-updated td {
            animation: highlightProductFade 3.5s ease-out forwards;
        }
    </style>

    <script>
        // Lưu vị trí cuộn trang trước khi rời trang để sửa sản phẩm
        document.addEventListener('click', function (e) {
            var link = e.target.closest('a[href*="Admin_SuaSanPham.aspx"]');
            if (link) {
                var scrollY = window.pageYOffset || document.documentElement.scrollTop || document.body.scrollTop || 0;
                sessionStorage.setItem('admin_sp_scroll_y', scrollY);
                var match = link.href.match(/MaSP=([^&#]+)/);
                if (match) {
                    sessionStorage.setItem('admin_sp_target_id', match[1]);
                }
            }
        });

        function performScrollRestore() {
            var savedY = sessionStorage.getItem('admin_sp_scroll_y');
            var targetId = sessionStorage.getItem('admin_sp_target_id');

            var urlParams = new URLSearchParams(window.location.search);
            var updatedId = urlParams.get('updated');
            var spId = targetId || updatedId;
            if (!spId && window.location.hash && window.location.hash.indexOf('#sp-') === 0) {
                spId = window.location.hash.replace('#sp-', '');
            }

            if (savedY !== null && !isNaN(parseInt(savedY))) {
                var yPos = parseInt(savedY);
                window.scrollTo({ top: yPos, behavior: 'instant' });
                if (spId) {
                    highlightProductRow(spId);
                }
                sessionStorage.removeItem('admin_sp_scroll_y');
                sessionStorage.removeItem('admin_sp_target_id');
            } else if (spId) {
                var row = document.getElementById('sp-' + spId);
                if (row) {
                    row.scrollIntoView({ behavior: 'smooth', block: 'center' });
                    highlightProductRow(spId);
                }
            }
        }

        function highlightProductRow(spId) {
            var row = document.getElementById('sp-' + spId);
            if (row) {
                row.classList.add('row-just-updated');
                setTimeout(function () {
                    row.classList.remove('row-just-updated');
                }, 3800);
            }
        }

        // Khôi phục khi DOM sẵn sàng và sau khi ảnh/table render xong
        document.addEventListener('DOMContentLoaded', function () {
            performScrollRestore();
            setTimeout(performScrollRestore, 100);
        });

        window.addEventListener('load', function () {
            performScrollRestore();
        });
    </script>
</asp:Content>
