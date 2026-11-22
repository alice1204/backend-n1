<%@ Page Title="Sửa sản phẩm" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Admin_SuaSanPham.aspx.cs" Inherits="BanNuocHoa.Admin_SuaSanPham" ResponseEncoding="utf-8" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div style="max-width: 620px; margin: 30px auto 40px; background: #ffffff; padding: 40px 38px; border-radius: 12px; box-shadow: 0 4px 25px rgba(0, 0, 0, 0.04); border: 1px solid #e4e4e7;">
        
        <div style="text-align: center; margin-bottom: 28px;">
            <span style="display: inline-block; background: #f4f4f5; color: #18181b; border: 1px solid #e4e4e7; padding: 4px 14px; border-radius: 4px; font-weight: 600; font-size: 11px; letter-spacing: 1.5px; margin-bottom: 10px; text-transform: uppercase;">
                UPDATE PRODUCT
            </span>
            <h2 style="color: #111111; font-size: 26px; font-weight: 800; margin: 0 0 6px 0; font-family: 'Playfair Display', Georgia, serif;">CẬP NHẬT THÔNG TIN NƯỚC HOA</h2>
            <p style="color: #71717a; font-size: 13.5px; margin: 0;">Chỉnh sửa giá bán, thương hiệu, số lượng tồn kho của sản phẩm</p>
        </div>

        <table style="width: 100%;">
            <tr>
                <td style="width: 160px; padding: 8px 0; font-weight: 600; color: #27272a; font-size: 13.5px;">Mã sản phẩm:</td>
                <td style="padding: 8px 0;"><asp:TextBox ID="txtMaSP" runat="server" CssClass="txt-input" ReadOnly="true" style="background:#f4f4f5; font-weight:700; color:#18181b;"></asp:TextBox></td>
            </tr>
            <tr>
                <td style="padding: 8px 0; font-weight: 600; color: #27272a; font-size: 13.5px;">Tên nước hoa (*):</td>
                <td style="padding: 8px 0;"><asp:TextBox ID="txtTenSP" runat="server" CssClass="txt-input"></asp:TextBox></td>
            </tr>
            <tr>
                <td style="padding: 8px 0; font-weight: 600; color: #27272a; font-size: 13.5px;">Thương hiệu (*):</td>
                <td style="padding: 8px 0;"><asp:TextBox ID="txtThuongHieu" runat="server" CssClass="txt-input"></asp:TextBox></td>
            </tr>
            <tr>
                <td style="padding: 8px 0; font-weight: 600; color: #27272a; font-size: 13.5px;">Dành cho:</td>
                <td style="padding: 8px 0;">
                    <asp:DropDownList ID="ddlGioiTinh" runat="server" CssClass="txt-input" style="width: 160px;">
                        <asp:ListItem Text="Nam" Value="Nam"></asp:ListItem>
                        <asp:ListItem Text="Nữ" Value="Nữ"></asp:ListItem>
                        <asp:ListItem Text="Unisex" Value="Unisex"></asp:ListItem>
                    </asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td style="padding: 8px 0; font-weight: 600; color: #27272a; font-size: 13.5px;">Dung tích (ml):</td>
                <td style="padding: 8px 0;"><asp:TextBox ID="txtDungTich" runat="server" CssClass="txt-input" style="width: 120px;"></asp:TextBox></td>
            </tr>
            <tr>
                <td style="padding: 8px 0; font-weight: 600; color: #27272a; font-size: 13.5px;">Nồng độ:</td>
                <td style="padding: 8px 0;"><asp:TextBox ID="txtNongDo" runat="server" CssClass="txt-input" style="width: 120px;"></asp:TextBox></td>
            </tr>
            <tr>
                <td style="padding: 8px 0; font-weight: 600; color: #27272a; font-size: 13.5px;">Giá bán (VNĐ) (*):</td>
                <td style="padding: 8px 0;"><asp:TextBox ID="txtGiaBan" runat="server" CssClass="txt-input"></asp:TextBox></td>
            </tr>
            <tr>
                <td style="padding: 8px 0; font-weight: 600; color: #27272a; font-size: 13.5px;">Số lượng tồn (*):</td>
                <td style="padding: 8px 0;"><asp:TextBox ID="txtSoLuongTon" runat="server" CssClass="txt-input" style="width: 120px;"></asp:TextBox></td>
            </tr>
            <tr>
                <td style="padding: 8px 0; font-weight: 600; color: #27272a; font-size: 13.5px; vertical-align: top;">Mô tả sản phẩm:</td>
                <td style="padding: 8px 0;"><asp:TextBox ID="txtMoTa" TextMode="MultiLine" Rows="3" runat="server" CssClass="txt-input"></asp:TextBox></td>
            </tr>
            <tr>
                <td style="padding: 8px 0; font-weight: 600; color: #27272a; font-size: 13.5px; vertical-align: top;">Ảnh sản phẩm:</td>
                <td style="padding: 8px 0;">
                    <div style="display: flex; align-items: center; gap: 16px; margin-bottom: 10px;">
                        <asp:Image ID="imgHienTai" runat="server" style="width: 72px; height: 72px; object-fit: cover; border-radius: 6px; border: 1px solid #e4e4e7; background: #fafafa;" />
                        <div>
                            <div style="font-size: 11px; font-weight: 700; color: #71717a; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 3px;">Ảnh hiện tại:</div>
                            <asp:Label ID="lblTenFileHienTai" runat="server" style="font-size: 12.5px; color: #18181b; font-family: monospace; font-weight: 600;"></asp:Label>
                            <asp:HiddenField ID="hfHinhAnhHienTai" runat="server" />
                        </div>
                    </div>
                    <asp:FileUpload ID="fuHinhAnh" runat="server" CssClass="txt-input" accept="image/*" onchange="previewImageEdit(this)" style="padding: 6px 10px; font-size: 13px; margin-bottom: 6px;" />
                    <div style="font-size: 12px; color: #71717a;">Chọn file ảnh mới nếu muốn thay đổi ảnh đại diện (.jpg, .jpeg, .png, .webp).</div>
                </td>
            </tr>
            <tr>
                <td></td>
                <td style="padding: 20px 0 10px 0; display: flex; align-items: center; gap: 15px;">
                    <asp:Button ID="btnLuu" runat="server" Text="LƯU THAY ĐỔI" CssClass="btn-luxury" style="padding: 11px 26px;" OnClick="btnLuu_Click" />
                    <a href='Admin_SanPham.aspx#sp-<%= Request.QueryString["MaSP"] %>' style="color: #71717a; text-decoration: none; font-size: 13.5px; font-weight: 600;">← Quay lại danh sách</a>
                </td>
            </tr>
            <tr>
                <td colspan="2" style="text-align: center;">
                    <asp:Label ID="lblThongBao" runat="server" CssClass="lbl-error" style="display: block; margin-top: 10px;"></asp:Label>
                </td>
            </tr>
        </table>
    </div>

    <script>
        function previewImageEdit(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                reader.onload = function (e) {
                    var img = document.getElementById("<%= imgHienTai.ClientID %>");
                    if (img) img.src = e.target.result;
                };
                reader.readAsDataURL(input.files[0]);
            }
        }
    </script>
</asp:Content>
