<%@ Page Title="Báo cáo thống kê" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Admin_ThongKe.aspx.cs" Inherits="BanNuocHoa.Admin_ThongKe" ResponseEncoding="utf-8" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!-- HEADER ADMIN BANNER -->
    <div style="background: #ffffff; border: 1px solid #e4e4e7; border-radius: 12px; padding: 24px 32px; margin-bottom: 28px; box-shadow: 0 4px 20px rgba(0, 0, 0, 0.03);">
        <span style="display: inline-block; background: #f4f4f5; color: #18181b; border: 1px solid #e4e4e7; padding: 4px 14px; border-radius: 4px; font-weight: 600; font-size: 11px; letter-spacing: 1.5px; text-transform: uppercase; margin-bottom: 8px;">
            EXECUTIVE ANALYTICS
        </span>
        <h2 style="color: #111111; font-size: 26px; font-weight: 800; margin: 0 0 5px 0; font-family: 'Playfair Display', Georgia, serif;">BÁO CÁO THỐNG KÊ KINH DOANH</h2>
        <p style="color: #71717a; font-size: 13.5px; margin: 0;">Tổng hợp doanh số, số lượng đơn hàng và chỉ số vận hành showroom nước hoa</p>
    </div>
    
    <!-- 3 THẺ KPI THỐNG KÊ NOIR & WHITE -->
    <div style="display: flex; gap: 20px; margin-bottom: 30px;">
        <!-- Card 1: Tổng Sản Phẩm -->
        <div style="flex: 1; background: #ffffff; padding: 24px 28px; border-radius: 12px; box-shadow: 0 4px 20px rgba(0, 0, 0, 0.03); border: 1px solid #e4e4e7; display: flex; align-items: center; justify-content: space-between;">
            <div>
                <span style="color: #71717a; font-size: 12px; font-weight: 700; text-transform: uppercase; letter-spacing: 1px;">Tổng Sản Phẩm</span>
                <div style="font-size: 32px; font-weight: 800; color: #111111; margin-top: 5px;">
                    <asp:Label ID="lblTongSP" runat="server">0</asp:Label> <span style="font-size: 15px; font-weight: 600; color: #71717a;">loại</span>
                </div>
            </div>
            <div style="width: 52px; height: 52px; border-radius: 10px; background: #f4f4f5; display: flex; align-items: center; justify-content: center; border: 1px solid #e4e4e7;">
                <i class="bi bi-box-seam" style="font-size: 24px; color: #18181b;"></i>
            </div>
        </div>

        <!-- Card 2: Doanh Thu Đã Giao -->
        <div style="flex: 1; background: #ffffff; padding: 24px 28px; border-radius: 12px; box-shadow: 0 4px 20px rgba(0, 0, 0, 0.03); border: 1px solid #e4e4e7; display: flex; align-items: center; justify-content: space-between;">
            <div>
                <span style="color: #71717a; font-size: 12px; font-weight: 700; text-transform: uppercase; letter-spacing: 1px;">Doanh Thu Hoàn Tất</span>
                <div style="font-size: 30px; font-weight: 800; color: #111111; margin-top: 5px;">
                    <asp:Label ID="lblDoanhThu" runat="server">0</asp:Label> <span style="font-size: 15px; font-weight: 600; color: #71717a;">đ</span>
                </div>
            </div>
            <div style="width: 52px; height: 52px; border-radius: 10px; background: #f4f4f5; display: flex; align-items: center; justify-content: center; border: 1px solid #e4e4e7;">
                <i class="bi bi-cash-stack" style="font-size: 24px; color: #18181b;"></i>
            </div>
        </div>

        <!-- Card 3: Tổng Số Đơn Hàng -->
        <div style="flex: 1; background: #ffffff; padding: 24px 28px; border-radius: 12px; box-shadow: 0 4px 20px rgba(0, 0, 0, 0.03); border: 1px solid #e4e4e7; display: flex; align-items: center; justify-content: space-between;">
            <div>
                <span style="color: #71717a; font-size: 12px; font-weight: 700; text-transform: uppercase; letter-spacing: 1px;">Tổng Đơn Hàng</span>
                <div style="font-size: 32px; font-weight: 800; color: #111111; margin-top: 5px;">
                    <asp:Label ID="lblTongDon" runat="server">0</asp:Label> <span style="font-size: 15px; font-weight: 600; color: #71717a;">đơn</span>
                </div>
            </div>
            <div style="width: 52px; height: 52px; border-radius: 10px; background: #f4f4f5; display: flex; align-items: center; justify-content: center; border: 1px solid #e4e4e7;">
                <i class="bi bi-bag-check" style="font-size: 24px; color: #18181b;"></i>
            </div>
        </div>
    </div>

    <!-- BẢNG PHÂN BỔ TRẠNG THÁI -->
    <div style="background: #ffffff; padding: 28px; border-radius: 12px; box-shadow: 0 4px 20px rgba(0, 0, 0, 0.03); border: 1px solid #e4e4e7;">
        <h3 style="color: #111111; font-size: 17px; font-weight: 800; margin: 0 0 15px 0; text-align: center; font-family: 'Playfair Display', Georgia, serif;">
            CHI TIẾT PHÂN BỔ ĐƠN HÀNG THEO TRẠNG THÁI
        </h3>
        <asp:GridView ID="gvThongKeTrangThai" runat="server" CssClass="grid-luxury" style="max-width: 750px; margin: 0 auto;"></asp:GridView>
    </div>
</asp:Content>
