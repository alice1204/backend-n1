<%@ Page Title="Đăng ký tài khoản" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DangKy.aspx.cs" Inherits="BanNuocHoa.DangKy" ResponseEncoding="utf-8" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div style="max-width: 540px; margin: 40px auto; background: #ffffff; padding: 42px 38px; border-radius: 12px; box-shadow: 0 4px 25px rgba(0, 0, 0, 0.04); border: 1px solid #e4e4e7;">
        <div style="text-align: center; margin-bottom: 28px;">
            <span style="display: inline-block; background: #f4f4f5; color: #18181b; border: 1px solid #e4e4e7; padding: 4px 14px; border-radius: 4px; font-weight: 600; font-size: 11px; letter-spacing: 2px; margin-bottom: 10px; text-transform: uppercase;">
                MEMBERSHIP REGISTRATION
            </span>
            <h2 style="color: #111111; font-size: 26px; font-weight: 800; margin: 0 0 6px 0; font-family: 'Playfair Display', Georgia, serif;">ĐĂNG KÝ THÀNH VIÊN</h2>
            <p style="color: #71717a; font-size: 13.5px; margin: 0;">Trở thành khách hàng thân thiết nhận nhiều ưu đãi</p>
        </div>

        <table style="width: 100%;">
            <tr>
                <td style="width: 160px; padding: 6px 0; font-weight: 600; color: #27272a; font-size: 13.5px;">Họ và tên (*):</td>
                <td style="padding: 6px 0;"><asp:TextBox ID="txtHoTen" runat="server" CssClass="txt-input"></asp:TextBox></td>
            </tr>
            <tr>
                <td style="padding: 6px 0; font-weight: 600; color: #27272a; font-size: 13.5px;">Tên đăng nhập (*):</td>
                <td style="padding: 6px 0;"><asp:TextBox ID="txtTenDangNhap" runat="server" CssClass="txt-input"></asp:TextBox></td>
            </tr>
            <tr>
                <td style="padding: 6px 0; font-weight: 600; color: #27272a; font-size: 13.5px;">Email (*):</td>
                <td style="padding: 6px 0;"><asp:TextBox ID="txtEmail" runat="server" CssClass="txt-input"></asp:TextBox></td>
            </tr>
            <tr>
                <td style="padding: 6px 0; font-weight: 600; color: #27272a; font-size: 13.5px;">Số điện thoại (*):</td>
                <td style="padding: 6px 0;"><asp:TextBox ID="txtSoDienThoai" runat="server" CssClass="txt-input"></asp:TextBox></td>
            </tr>
            <tr>
                <td style="padding: 6px 0; font-weight: 600; color: #27272a; font-size: 13.5px;">Mật khẩu (*):</td>
                <td style="padding: 6px 0;"><asp:TextBox ID="txtMatKhau" TextMode="Password" runat="server" CssClass="txt-input"></asp:TextBox></td>
            </tr>
            <tr>
                <td style="padding: 6px 0; font-weight: 600; color: #27272a; font-size: 13.5px;">Xác nhận MK (*):</td>
                <td style="padding: 6px 0;"><asp:TextBox ID="txtXacNhanMK" TextMode="Password" runat="server" CssClass="txt-input"></asp:TextBox></td>
            </tr>
            <tr>
                <td style="padding: 6px 0; font-weight: 600; color: #27272a; font-size: 13.5px;">Địa chỉ:</td>
                <td style="padding: 6px 0;"><asp:TextBox ID="txtDiaChi" runat="server" CssClass="txt-input"></asp:TextBox></td>
            </tr>
            <tr>
                <td colspan="2" style="text-align: center; padding: 24px 0 10px 0;">
                    <asp:Button ID="btnDangKy" runat="server" Text="HOÀN TẤT ĐĂNG KÝ" CssClass="btn-luxury" style="min-width: 280px; padding: 12px 36px; font-size: 14px; letter-spacing: 0.8px;" OnClick="btnDangKy_Click" />
                </td>
            </tr>
            <tr>
                <td colspan="2" style="text-align: center;">
                    <asp:Label ID="lblThongBao" runat="server" CssClass="lbl-error" style="display: block; margin-top: 10px;"></asp:Label>
                </td>
            </tr>
        </table>
    </div>
</asp:Content>
