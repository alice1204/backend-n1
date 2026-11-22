<%@ Page Title="Đăng nhập" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DangNhap.aspx.cs" Inherits="BanNuocHoa.DangNhap" ResponseEncoding="utf-8" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div style="max-width: 440px; margin: 50px auto; background: #ffffff; padding: 42px 36px; border-radius: 12px; box-shadow: 0 4px 25px rgba(0, 0, 0, 0.04); border: 1px solid #e4e4e7;">
        <div style="text-align: center; margin-bottom: 28px;">
            <span style="display: inline-block; background: #f4f4f5; color: #18181b; border: 1px solid #e4e4e7; padding: 4px 14px; border-radius: 4px; font-weight: 600; font-size: 11px; letter-spacing: 2px; margin-bottom: 10px; text-transform: uppercase;">
                AUTHENTICATION
            </span>
            <h2 style="color: #111111; font-size: 26px; font-weight: 800; margin: 0 0 6px 0; font-family: 'Playfair Display', Georgia, serif;">ĐĂNG NHẬP HỆ THỐNG</h2>
            <p style="color: #71717a; font-size: 13.5px; margin: 0;">Chào mừng bạn trở lại với Haute Parfumerie</p>
        </div>

        <div style="margin-bottom: 18px;">
            <label style="display: block; font-weight: 600; color: #27272a; margin-bottom: 6px; font-size: 13.5px;">Tên đăng nhập / Email:</label>
            <asp:TextBox ID="txtTenDangNhap" runat="server" CssClass="txt-input" style="width: 100%; box-sizing: border-box;" placeholder="admin hoặc khach01..."></asp:TextBox>
        </div>

        <div style="margin-bottom: 24px;">
            <label style="display: block; font-weight: 600; color: #27272a; margin-bottom: 6px; font-size: 13.5px;">Mật khẩu:</label>
            <asp:TextBox ID="txtMatKhau" TextMode="Password" runat="server" CssClass="txt-input" style="width: 100%; box-sizing: border-box;" placeholder="Nhập mật khẩu..."></asp:TextBox>
        </div>

        <div style="margin-bottom: 20px; text-align: center;">
            <asp:Button ID="btnDangNhap" runat="server" Text="ĐĂNG NHẬP NGAY" CssClass="btn-luxury" style="width: 100%; box-sizing: border-box; padding: 13px; font-size: 14px; letter-spacing: 0.8px;" OnClick="btnDangNhap_Click" />
        </div>

        <div style="text-align: center;">
            <asp:Label ID="lblThongBao" runat="server" CssClass="lbl-error" style="display: block; margin-bottom: 12px;"></asp:Label>
            <span style="font-size: 13px; color: #71717a;">Chưa có tài khoản? </span>
            <a href="DangKy.aspx" style="color: #111111; font-weight: 700; font-size: 13px; text-decoration: underline;">Đăng ký ngay</a>
        </div>
    </div>
</asp:Content>
