<%@ Page Title="Quản lý đơn hàng" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Admin_DonHang.aspx.cs" Inherits="BanNuocHoa.Admin_DonHang" ResponseEncoding="utf-8" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!-- HEADER ADMIN BANNER -->
    <div style="background: #ffffff; border: 1px solid #e4e4e7; border-radius: 12px; padding: 24px 32px; margin-bottom: 28px; box-shadow: 0 4px 20px rgba(0, 0, 0, 0.03);">
        <span style="display: inline-block; background: #f4f4f5; color: #18181b; border: 1px solid #e4e4e7; padding: 4px 14px; border-radius: 4px; font-weight: 600; font-size: 11px; letter-spacing: 1.5px; text-transform: uppercase; margin-bottom: 8px;">
            ORDER MANAGEMENT
        </span>
        <h2 style="color: #111111; font-size: 26px; font-weight: 800; margin: 0 0 5px 0; font-family: 'Playfair Display', Georgia, serif;">QUẢN LÝ ĐƠN HÀNG HỆ THỐNG</h2>
        <p style="color: #71717a; font-size: 13.5px; margin: 0;">Theo dõi lộ trình giao hàng và duyệt cập nhật trạng thái đơn (Chờ xác nhận, Đang giao, Đã giao...)</p>
    </div>

    <asp:Label ID="lblThongBao" runat="server" CssClass="lbl-success" style="display:block; text-align:center; margin-bottom:15px; font-weight:600;"></asp:Label>

    <!-- BẢNG GRIDVIEW ĐƠN HÀNG SANG TRỌNG -->
    <asp:GridView ID="gvAdminDonHang" runat="server" CssClass="grid-luxury" AutoGenerateColumns="False" DataKeyNames="MaDonHang" OnRowUpdating="gvAdminDonHang_RowUpdating">
        <Columns>
            <asp:TemplateField HeaderText="Mã Đơn">
                <ItemTemplate>
                    <span style="font-weight: 600; color: #71717a; font-size: 12.5px;">#<%# Eval("MaDonHang") %></span>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:BoundField DataField="TenNguoiNhan" HeaderText="Khách Hàng" ItemStyle-Font-Bold="true" ReadOnly="true" />
            <asp:BoundField DataField="SoDienThoai" HeaderText="Số ĐT" ReadOnly="true" />
            <asp:BoundField DataField="NgayDatHang" HeaderText="Ngày Đặt" DataFormatString="{0:dd/MM/yyyy HH:mm}" ReadOnly="true" />
            <asp:BoundField DataField="TongTien" HeaderText="Tổng Tiền" DataFormatString="{0:N0} đ" ItemStyle-Font-Bold="true" ItemStyle-ForeColor="#18181b" ItemStyle-Font-Size="14.5px" ReadOnly="true" />
            
            <asp:TemplateField HeaderText="PT Thanh Toán">
                <ItemTemplate>
                    <span style="background: #f4f4f5; color: #18181b; border: 1px solid #e4e4e7; padding: 4px 10px; border-radius: 4px; font-size: 11.5px; font-weight: 600;"><%# Eval("PhuongThucThanhToan") %></span>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Chi Tiết">
                <ItemTemplate>
                    <a href='ChiTietDonHang.aspx?MaDH=<%# Eval("MaDonHang") %>' class="btn-luxury-outline" style="padding: 5px 12px; font-size: 11.5px; text-decoration: none;" title="Xem chi tiết đơn">
                        <i class="bi bi-eye"></i> Xem
                    </a>
                </ItemTemplate>
            </asp:TemplateField>
            
            <asp:TemplateField HeaderText="Cập Nhật Trạng Thái">
                <ItemTemplate>
                    <div style="display: flex; align-items: center; justify-content: center; gap: 8px;">
                        <asp:DropDownList ID="ddlTrangThai" runat="server" SelectedValue='<%# Eval("TrangThaiDonHang") %>' 
                            style="padding: 6px 12px; border: 1px solid #d4d4d8; border-radius: 4px; font-size: 12.5px; font-weight: 600; outline: none; background: #ffffff;">
                            <asp:ListItem Text="Chờ xác nhận" Value="Chờ xác nhận"></asp:ListItem>
                            <asp:ListItem Text="Đang xử lý" Value="Đang xử lý"></asp:ListItem>
                            <asp:ListItem Text="Đang giao" Value="Đang giao"></asp:ListItem>
                            <asp:ListItem Text="Đã giao" Value="Đã giao"></asp:ListItem>
                            <asp:ListItem Text="Đã hủy" Value="Đã hủy"></asp:ListItem>
                        </asp:DropDownList>
                        <asp:Button ID="btnCapNhat" runat="server" Text="Lưu" CssClass="btn-luxury" CommandName="Update" style="padding: 6px 14px; font-size: 12px; border-radius: 4px;" />
                    </div>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>
</asp:Content>
