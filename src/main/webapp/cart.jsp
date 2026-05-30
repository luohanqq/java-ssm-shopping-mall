<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>我的购物车 - MALL+</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/static/css/home.css"/>
</head>

<body>
<header class="topbar">
    <div class="container topbar-inner">
        <a class="brand" href="<%=request.getContextPath()%>/category">
            <span class="brand-mark"></span>
            <span class="brand-name">MALL+</span>
        </a>
        <nav class="nav">
            <a href="<%=request.getContextPath()%>/category">首页</a>
            <a href="<%=request.getContextPath()%>/productList?cid=0">商品</a>
            <a href="<%=request.getContextPath()%>/member">会员</a>
            <a class="active" href="<%=request.getContextPath()%>/cartList">购物车</a>
            <a href="<%=request.getContextPath()%>/orderList">订单</a>
        </nav>
        <div class="top-actions">
            <a class="btn btn-ghost" href="<%=request.getContextPath()%>/productList?cid=0">继续购物</a>
        </div>
    </div>
</header>

<main class="container page-shell">
    <div class="page-head">
        <div>
            <h1 class="page-title">我的购物车</h1>
            <div class="section-sub">勾选商品后实时汇总，总价会随数量变化自动更新。</div>
        </div>
    </div>

    <c:if test="${not empty msg}">
        <div class="empty" style="margin-bottom:16px;color:#e11d48;border-color:rgba(225,29,72,.28);">
                ${msg}
        </div>
    </c:if>

    <c:if test="${empty cartList}">
        <div class="panel empty">
            购物车还是空的。先去挑几件喜欢的商品，让页面动起来。
            <div style="margin-top:18px;">
                <a class="btn btn-primary" href="<%=request.getContextPath()%>/category">去首页看看</a>
            </div>
        </div>
    </c:if>

    <c:if test="${not empty cartList}">
        <div class="cart-layout">
            <section class="panel">
                <div class="cart-head">
                    <div>选择</div>
                    <div>商品</div>
                    <div>单价</div>
                    <div>数量</div>
                    <div>小计</div>
                    <div>操作</div>
                </div>

                <div class="cart-table">
                    <c:forEach items="${cartList}" var="c">
                        <c:set var="cartImgSrc" value="${c.imagePath}"/>
                        <c:if test="${not fn:startsWith(c.imagePath, 'http')}">
                            <c:set var="cartImgSrc" value="${pageContext.request.contextPath}${c.imagePath}"/>
                        </c:if>
                        <div class="cart-row" data-pid="${c.productId}" data-price="${c.price}">
                            <div>
                                <input type="checkbox" class="itemCheck" <c:if test="${c.checked}">checked</c:if>>
                            </div>

                            <div class="col-name">
                                <img class="thumb" src="${cartImgSrc}" alt="${c.productName}">
                                <div>
                                    <div class="name">${c.productName}</div>
                                    <div class="muted">修改数量后自动保存 · 下单预计返积分</div>
                                </div>
                            </div>

                            <div class="price col-price">￥${c.price}</div>

                            <div>
                                <form action="<%=request.getContextPath()%>/updateCart" method="post" class="qtyForm">
                                    <input type="hidden" name="pid" value="${c.productId}">
                                    <input type="number" name="qty" class="qtyInput" value="${c.quantity}" min="0">
                                </form>
                            </div>

                            <div class="price col-sub">￥${c.price * c.quantity}</div>

                            <div>
                                <form action="<%=request.getContextPath()%>/deleteCart" method="post">
                                    <input type="hidden" name="pid" value="${c.productId}">
                                    <button type="submit" class="btn btn-ghost" style="min-height:36px;padding:0 12px;">删除</button>
                                </form>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </section>

            <aside class="panel summary">
                <div class="section-title" style="font-size:22px;">结算摘要</div>

                <label class="summary-line" style="align-items:center;cursor:pointer;">
                    <span>全选商品</span>
                    <input type="checkbox" id="checkAll">
                </label>

                <div class="summary-line">
                    <span>已选数量</span>
                    <b><span id="selCount">0</span> 件</b>
                </div>

                <div class="summary-total">
                    <span>合计</span>
                    <span style="color:#e11d48;">￥<span id="totalPrice">0.00</span></span>
                </div>

                <form id="checkoutForm" action="<%=request.getContextPath()%>/order" method="post">
                    <input type="hidden" name="action" value="create">
                    <input type="hidden" id="selectedPids" name="pids" value="">
                    <button type="submit" class="btn btn-dark" style="width:100%;">去结算</button>
                </form>

                <p class="muted" style="margin-bottom:0;">库存会在下单结算时校验并扣减。</p>
                <div class="cart-perks">
                    <div class="cart-perk"><b>会员权益</b> 黑金会员预计享 8.8 折和专属客服。</div>
                    <div class="cart-perk"><b>优惠券</b> 满 199 减 30、数码专区减 80。</div>
                    <div class="cart-perk"><b>配送服务</b> 满 99 包邮，支持 7 天无理由。</div>
                </div>
            </aside>
        </div>
    </c:if>
</main>

<script>
    const checkAll = document.getElementById("checkAll");
    const items = Array.from(document.querySelectorAll(".itemCheck"));
    const totalBox = document.getElementById("totalPrice");
    const selCountBox = document.getElementById("selCount");
    const selectedPidsInput = document.getElementById("selectedPids");

    function calc() {
        let total = 0;
        let count = 0;
        const pids = [];

        items.forEach(function (checkbox) {
            const row = checkbox.closest(".cart-row");
            const price = parseFloat(row.getAttribute("data-price")) || 0;
            const qtyInput = row.querySelector(".qtyInput");
            const qty = parseInt(qtyInput && qtyInput.value ? qtyInput.value : "0", 10) || 0;

            row.querySelector(".col-sub").innerText = "￥" + (price * qty).toFixed(2);

            if (checkbox.checked && qty > 0) {
                count += qty;
                total += price * qty;
                pids.push(row.getAttribute("data-pid"));
            }
        });

        if (selCountBox) selCountBox.innerText = count;
        if (totalBox) totalBox.innerText = total.toFixed(2);
        if (selectedPidsInput) selectedPidsInput.value = pids.join(",");
    }

    if (checkAll) {
        checkAll.addEventListener("change", function () {
            items.forEach(function (checkbox) {
                checkbox.checked = checkAll.checked;
            });
            calc();
        });
    }

    items.forEach(function (checkbox) {
        checkbox.addEventListener("change", function () {
            if (checkAll) checkAll.checked = items.length > 0 && items.every(function (item) { return item.checked; });
            calc();
        });
    });

    document.querySelectorAll(".qtyInput").forEach(function (input) {
        input.addEventListener("change", function () {
            calc();
            const form = this.closest("form");
            if (form) form.submit();
        });
    });

    if (checkAll) checkAll.checked = items.length > 0 && items.every(function (item) { return item.checked; });
    calc();
</script>
<script src="<%=request.getContextPath()%>/static/js/home.js"></script>
</body>
</html>
