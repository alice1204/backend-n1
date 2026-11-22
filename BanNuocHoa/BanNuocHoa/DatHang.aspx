<%@ Page Title="Đặt hàng" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DatHang.aspx.cs" Inherits="BanNuocHoa.DatHang" ResponseEncoding="utf-8" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!-- TIÊU ĐỀ KHU VỰC ĐẶT HÀNG -->
    <div style="text-align: center; margin-bottom: 28px; padding-top: 10px;">
        <span style="display: inline-block; background: #f4f4f5; color: #18181b; border: 1px solid #e4e4e7; padding: 5px 16px; border-radius: 4px; font-weight: 600; font-size: 11px; letter-spacing: 2px; margin-bottom: 12px; text-transform: uppercase;">
            CHECKOUT - ĐẶT HÀNG AN TOÀN
        </span>
        <h2 style="color: #111111; font-size: 30px; font-weight: 800; margin: 0 0 8px 0; font-family: 'Playfair Display', Georgia, serif;">
            XÁC NHẬN ĐƠN HÀNG NƯỚC HOA
        </h2>
        <p style="color: #71717a; font-size: 14px; margin: 0;">Vui lòng kiểm tra danh sách sản phẩm và thông tin người nhận trước khi hoàn tất</p>
    </div>

    <!-- KHUNG FORM ĐẶT HÀNG SANG TRỌNG -->
    <div style="max-width: 680px; margin: 0 auto; background: #ffffff; padding: 36px 40px; border-radius: 12px; box-shadow: 0 4px 25px rgba(0, 0, 0, 0.04); border: 1px solid #e4e4e7;">
        
        <!-- HIDDEN FIELD LƯU TRỮ GIỎ HÀNG DẠNG JSON TỪ LOCALSTORAGE -->
        <asp:HiddenField ID="hfCartJson" runat="server" />

        <!-- 1. TRƯỜNG HỢP MUA TỪ GIỎ HÀNG (NHIỀU SẢN PHẨM) -->
        <asp:Panel ID="pnlCartOrder" runat="server" Visible="false">
            <div style="background: #fafafa; padding: 20px 22px; border-radius: 8px; margin-bottom: 24px; border: 1px solid #e4e4e7;">
                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 10px;">
                    <div style="font-size: 11.5px; color: #71717a; font-weight: 700; letter-spacing: 1px; text-transform: uppercase;">
                        DANH SÁCH NƯỚC HOA TRONG GIỎ HÀNG:
                    </div>
                    <a href="SanPham.aspx" style="font-size: 12px; color: #18181b; font-weight: 600; text-decoration: none;">
                        + Chọn thêm nước hoa
                    </a>
                </div>
                <div id="cartPreviewContainer">
                    <!-- Được render tự động bằng Javascript -->
                </div>
            </div>
        </asp:Panel>

        <!-- 2. TRƯỜNG HỢP MUA NGAY 1 SẢN PHẨM TRỰC TIẾP -->
        <asp:Panel ID="pnlSingleProduct" runat="server" Visible="true">
            <div style="background: #fafafa; padding: 18px 22px; border-radius: 8px; margin-bottom: 24px; border: 1px solid #e4e4e7;">
                <div style="font-size: 11.5px; color: #71717a; font-weight: 700; letter-spacing: 1px; text-transform: uppercase; margin-bottom: 6px;">Sản phẩm đã chọn:</div>
                <div style="font-size: 18px; font-weight: 800; color: #111111; margin-bottom: 6px;">
                    <asp:Label ID="lblTenSP" runat="server"></asp:Label>
                </div>
                <div style="display: flex; gap: 20px; font-size: 14px; color: #52525b;">
                    <div>Đơn giá: <b style="color: #111111; font-size: 16px;"><asp:Label ID="lblGiaBan" runat="server"></asp:Label> đ</b></div>
                    <div>Tồn kho: <b><asp:Label ID="lblTonKho" runat="server"></asp:Label></b> chai</div>
                </div>
            </div>
        </asp:Panel>

        <table style="width: 100%;">
            <tr id="trSoLuong" runat="server">
                <td style="width: 160px; padding: 8px 0; font-weight: 600; color: #27272a; font-size: 13.5px;">Số lượng mua (*):</td>
                <td style="padding: 8px 0;">
                    <asp:TextBox ID="txtSoLuong" Text="1" runat="server" CssClass="txt-input" style="width: 100px; font-weight: 700; text-align: center;"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td style="width: 160px; padding: 8px 0; font-weight: 600; color: #27272a; font-size: 13.5px;">Tên người nhận (*):</td>
                <td style="padding: 8px 0;"><asp:TextBox ID="txtTenNguoiNhan" runat="server" CssClass="txt-input"></asp:TextBox></td>
            </tr>
            <tr>
                <td style="padding: 8px 0; font-weight: 600; color: #27272a; font-size: 13.5px;">Số điện thoại (*):</td>
                <td style="padding: 8px 0;"><asp:TextBox ID="txtSoDienThoai" runat="server" CssClass="txt-input"></asp:TextBox></td>
            </tr>
            <tr>
                <td style="padding: 8px 0; font-weight: 600; color: #27272a; font-size: 13.5px; vertical-align: top;">Địa chỉ giao hàng (*):</td>
                <td style="padding: 8px 0;"><asp:TextBox ID="txtDiaChiGiao" TextMode="MultiLine" Rows="2" runat="server" CssClass="txt-input"></asp:TextBox></td>
            </tr>
            <tr>
                <td style="padding: 8px 0; font-weight: 600; color: #27272a; font-size: 13.5px;">Phương thức trả:</td>
                <td style="padding: 8px 0;">
                    <asp:DropDownList ID="ddlThanhToan" runat="server" CssClass="txt-input" style="width: 100%;">
                        <asp:ListItem Text="Thanh toán khi nhận hàng (COD)" Value="COD" Selected="True"></asp:ListItem>
                        <asp:ListItem Text="Chuyển khoản ngân hàng" Value="ChuyenKhoan"></asp:ListItem>
                    </asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td style="padding: 8px 0; font-weight: 600; color: #27272a; font-size: 13.5px;">Ghi chú đơn hàng:</td>
                <td style="padding: 8px 0;"><asp:TextBox ID="txtGhiChu" placeholder="Ví dụ: Giao giờ hành chính..." runat="server" CssClass="txt-input"></asp:TextBox></td>
            </tr>
            <tr>
                <td></td>
                <td style="padding: 20px 0 10px 0;">
                    <asp:Button ID="btnDatHang" runat="server" Text="XÁC NHẬN ĐẶT HÀNG NGAY" CssClass="btn-luxury" style="width: 100%; font-size: 14px; padding: 12px;" OnClick="btnDatHang_Click" />
                </td>
            </tr>
            <tr>
                <td colspan="2" style="text-align: center;">
                    <asp:Label ID="lblThongBao" runat="server" CssClass="lbl-error" style="display:block; margin-top: 10px;"></asp:Label>
                </td>
            </tr>
        </table>
    </div>

    <!-- SCRIPT ĐỒNG BỘ GIỎ HÀNG SANG CHECKOUT NẾU FROM CART -->
    <script>
        document.addEventListener("DOMContentLoaded", function () {
            var urlParams = new URLSearchParams(window.location.search);
            var isFromCart = urlParams.get("fromCart") === "1";

            if (isFromCart) {
                var raw = localStorage.getItem("haute_perfume_cart_v1");
                var cart = [];
                try {
                    cart = raw ? JSON.parse(raw) : [];
                } catch (e) {
                    cart = [];
                }

                if (!cart || cart.length === 0) {
                    alert("Giỏ hàng của bạn đang trống! Đang đưa bạn về trang sản phẩm...");
                    window.location.href = "SanPham.aspx";
                    return;
                }

                // Gán JSON vào HiddenField để server C# deserialize
                var hf = document.getElementById("<%= hfCartJson.ClientID %>");
                if (hf) {
                    hf.value = JSON.stringify(cart);
                }

                // Render giao diện preview tóm tắt sản phẩm trong giỏ
                var container = document.getElementById("cartPreviewContainer");
                if (container) {
                    var totalAmount = 0;
                    var totalQty = 0;
                    var html = '<table style="width: 100%; border-collapse: collapse; margin-top: 8px;">';
                    html += '<thead><tr style="border-bottom: 2px solid #18181b; font-size: 11px; text-transform: uppercase; color: #71717a;"><th style="text-align: left; padding: 6px 0;">Sản phẩm</th><th style="text-align: center; padding: 6px;">SL</th><th style="text-align: right; padding: 6px 0;">Tạm tính</th></tr></thead><tbody>';

                    cart.forEach(function (item) {
                        var lineTotal = item.qty * item.price;
                        totalAmount += lineTotal;
                        totalQty += item.qty;
                        html += '<tr style="border-bottom: 1px solid #f0f0f2; font-size: 13px;">' +
                            '<td style="padding: 10px 0; display: flex; align-items: center; gap: 10px;">' +
                                '<img src="Images/' + item.img + '" style="width: 44px; height: 44px; object-fit: cover; border-radius: 4px; border: 1px solid #e4e4e7;" onerror="this.src=\'Images/sp_chanel.jpg\'" />' +
                                '<div>' +
                                    '<div style="font-weight: 700; color: #18181b;">' + item.name + '</div>' +
                                    '<div style="font-size: 11px; color: #a1a1aa; text-transform: uppercase;">' + (item.brand || "HAUTE") + ' &bull; ' + item.price.toLocaleString("vi-VN") + ' đ</div>' +
                                '</div>' +
                            '</td>' +
                            '<td style="text-align: center; padding: 10px; font-weight: 700; color: #18181b;">' + item.qty + '</td>' +
                            '<td style="text-align: right; padding: 10px 0; font-weight: 700; color: #111111;">' + lineTotal.toLocaleString("vi-VN") + ' đ</td>' +
                        '</tr>';
                    });

                    html += '</tbody></table>';
                    html += '<div style="margin-top: 14px; padding-top: 12px; border-top: 1px solid #e4e4e7; display: flex; justify-content: space-between; align-items: center;">' +
                        '<span style="font-size: 13px; font-weight: 600; color: #71717a;">Tổng số lượng: <b style="color: #111111;">' + totalQty + ' chai</b></span>' +
                        '<span style="font-size: 14px; font-weight: 600; color: #71717a;">Tổng thanh toán: <b style="font-size: 19px; color: #18181b; font-weight: 800;">' + totalAmount.toLocaleString("vi-VN") + ' đ</b></span>' +
                    '</div>';

                    container.innerHTML = html;
                }
            }
        });
    </script>
</asp:Content>
