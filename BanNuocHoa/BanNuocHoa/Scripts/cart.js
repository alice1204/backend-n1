// ========================================================
// HAUTE PARFUMERIE - LUXURY FLOATING CART SYSTEM
// ========================================================
(function () {
    var CART_STORAGE_KEY = "haute_perfume_cart_v1";

    function getCart() {
        try {
            var raw = localStorage.getItem(CART_STORAGE_KEY);
            return raw ? JSON.parse(raw) : [];
        } catch (e) {
            console.error("Cart parse error", e);
            return [];
        }
    }

    function saveCart(cart) {
        try {
            localStorage.setItem(CART_STORAGE_KEY, JSON.stringify(cart));
            renderCartUI();
        } catch (e) {
            console.error("Cart save error", e);
        }
    }

    function formatVND(amount) {
        return (amount || 0).toLocaleString("vi-VN") + " đ";
    }

    function showToast(msg) {
        var toast = document.getElementById("cartToast");
        var toastMsg = document.getElementById("cartToastMsg");
        if (!toast || !toastMsg) return;

        toastMsg.innerHTML = msg;
        toast.classList.add("show");
        if (window._toastTimer) clearTimeout(window._toastTimer);
        window._toastTimer = setTimeout(function () {
            toast.classList.remove("show");
        }, 3200);
    }

    window.toggleCartDrawer = function (forceState) {
        var drawer = document.getElementById("cartDrawer");
        var overlay = document.getElementById("cartOverlay");
        if (!drawer || !overlay) return;

        var isActive = drawer.classList.contains("active");
        var nextState = typeof forceState === "boolean" ? forceState : !isActive;

        if (nextState) {
            drawer.classList.add("active");
            overlay.classList.add("active");
            document.body.style.overflow = "hidden";
        } else {
            drawer.classList.remove("active");
            overlay.classList.remove("active");
            document.body.style.overflow = "";
        }
    };

    window.addToCart = function (product, openDrawer) {
        if (!product || !product.id) return;
        var cart = getCart();
        var existing = cart.find(function (item) { return item.id == product.id; });
        var addedQty = parseInt(product.qty) || 1;

        if (existing) {
            existing.qty += addedQty;
        } else {
            cart.push({
                id: product.id,
                name: product.name,
                brand: product.brand || "",
                price: parseFloat(product.price) || 0,
                img: product.img || "sp_chanel.jpg",
                qty: addedQty
            });
        }

        saveCart(cart);
        showToast("Đã thêm <b>" + product.name + "</b> (" + addedQty + " chai) vào giỏ hàng!");

        if (openDrawer !== false) {
            window.toggleCartDrawer(true);
        }
    };

    window.updateCartQty = function (id, delta) {
        var cart = getCart();
        var item = cart.find(function (i) { return i.id == id; });
        if (!item) return;

        var nextQty = item.qty + delta;
        if (nextQty <= 0) {
            window.removeFromCart(id);
            return;
        }
        item.qty = nextQty;
        saveCart(cart);
    };

    window.setCartQty = function (id, inputEl) {
        var val = parseInt(inputEl.value) || 1;
        if (val < 1) val = 1;
        var cart = getCart();
        var item = cart.find(function (i) { return i.id == id; });
        if (!item) return;
        item.qty = val;
        saveCart(cart);
    };

    window.removeFromCart = function (id) {
        var cart = getCart();
        var item = cart.find(function (i) { return i.id == id; });
        var itemName = item ? item.name : "Sản phẩm";
        cart = cart.filter(function (i) { return i.id != id; });
        saveCart(cart);
        showToast("Đã xóa <b>" + itemName + "</b> khỏi giỏ hàng");
    };

    window.clearCart = function () {
        var cart = getCart();
        if (cart.length === 0) return;
        if (confirm("Bạn có chắc chắn muốn xóa tất cả sản phẩm khỏi giỏ hàng?")) {
            saveCart([]);
            showToast("Đã làm sạch giỏ hàng");
        }
    };

    window.renderCartUI = function () {
        var cart = getCart();
        var totalQty = 0;
        var totalPrice = 0;

        cart.forEach(function (i) {
            totalQty += i.qty;
            totalPrice += i.qty * i.price;
        });

        // Update badge counts on all badges (header, floating bubble, drawer title)
        var badges = document.querySelectorAll(".cart-badge-num");
        badges.forEach(function (b) {
            b.innerText = totalQty;
            b.style.display = totalQty > 0 ? "inline-flex" : "none";
        });

        var container = document.getElementById("cartItemsContainer");
        var subtotalEl = document.getElementById("cartSubtotalText");
        var checkoutBtn = document.getElementById("btnProceedCheckout");

        if (subtotalEl) {
            subtotalEl.innerText = formatVND(totalPrice);
        }

        if (checkoutBtn) {
            checkoutBtn.disabled = cart.length === 0;
            if (cart.length === 0) {
                checkoutBtn.style.opacity = "0.5";
                checkoutBtn.style.cursor = "not-allowed";
            } else {
                checkoutBtn.style.opacity = "1";
                checkoutBtn.style.cursor = "pointer";
            }
        }

        if (!container) return;

        if (cart.length === 0) {
            container.innerHTML = 
                '<div style="text-align: center; padding: 50px 20px; color: #71717a;">' +
                    '<i class="bi bi-bag-x" style="font-size: 48px; color: #d4d4d8; display: block; margin-bottom: 14px;"></i>' +
                    '<div style="font-size: 16px; font-weight: 700; color: #18181b; margin-bottom: 6px;">Giỏ hàng của bạn đang trống</div>' +
                    '<p style="font-size: 13px; margin-bottom: 22px; color: #a1a1aa; line-height: 1.6;">Hãy khám phá các tuyệt tác nước hoa niche độc bản và thêm chai bạn yêu thích vào giỏ nhé.</p>' +
                    '<a href="SanPham.aspx" class="btn-luxury" style="padding: 10px 22px; font-size: 12.5px; text-decoration: none;" onclick="toggleCartDrawer(false)">KHÁM PHÁ NƯỚC HOA NGAY</a>' +
                '</div>';
            return;
        }

        var html = "";
        cart.forEach(function (item) {
            var itemTotal = item.qty * item.price;
            html += 
                '<div class="cart-item-card">' +
                    '<img src="Images/' + item.img + '" alt="' + item.name + '" class="cart-item-thumb" onerror="this.src=\'Images/sp_chanel.jpg\'" />' +
                    '<div class="cart-item-info">' +
                        '<div class="cart-item-brand">' + (item.brand || "HAUTE PARFUMERIE") + '</div>' +
                        '<div class="cart-item-name">' +
                            '<a href="ChiTietSanPham.aspx?MaSP=' + item.id + '" title="' + item.name + '">' + item.name + '</a>' +
                        '</div>' +
                        '<div class="cart-item-price">' + formatVND(item.price) + '</div>' +
                        '<div class="cart-item-actions">' +
                            '<div class="cart-qty-ctrl">' +
                                '<button type="button" onclick="updateCartQty(' + item.id + ', -1)">&minus;</button>' +
                                '<input type="text" value="' + item.qty + '" onchange="setCartQty(' + item.id + ', this)" />' +
                                '<button type="button" onclick="updateCartQty(' + item.id + ', 1)">&plus;</button>' +
                            '</div>' +
                            '<span style="font-size: 13px; font-weight: 700; color: #18181b;">' + formatVND(itemTotal) + '</span>' +
                            '<button type="button" class="cart-item-remove-btn" onclick="removeFromCart(' + item.id + ')" title="Xóa nước hoa này">' +
                                '<i class="bi bi-trash3"></i>' +
                            '</button>' +
                        '</div>' +
                    '</div>' +
                '</div>';
        });

        container.innerHTML = html;
    };

    window.addCatalogItemToCart = function (btn, openDrawer) {
        if (!btn) return;
        var id = parseInt(btn.getAttribute("data-id")) || 0;
        var name = btn.getAttribute("data-name") || "";
        var brand = btn.getAttribute("data-brand") || "";
        var price = parseFloat(btn.getAttribute("data-price")) || 0;
        var img = btn.getAttribute("data-img") || "";
        var qty = parseInt(btn.getAttribute("data-qty")) || 1;
        if (!id) return;
        window.addToCart({ id: id, name: name, brand: brand, price: price, img: img, qty: qty }, openDrawer);
    };

    window.proceedToCheckout = function () {
        var cart = getCart();
        if (cart.length === 0) {
            alert("Giỏ hàng của bạn đang trống! Vui lòng chọn nước hoa trước khi thanh toán.");
            return;
        }
        window.location.href = "DatHang.aspx?fromCart=1";
    };

    // Synchronize across multiple browser tabs
    window.addEventListener("storage", function (e) {
        if (e.key === CART_STORAGE_KEY) {
            renderCartUI();
        }
    });

    // Initial render when DOM is ready
    if (document.readyState === "loading") {
        document.addEventListener("DOMContentLoaded", renderCartUI);
    } else {
        renderCartUI();
    }
})();
