<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>我的购物车</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/static/css/home.css"/>

    <style>
        .cart-wrap{max-width:1000px;margin:30px auto;}
        .cart-card{background:#fff;border-radius:16px;padding:16px;box-shadow:0 8px 24px rgba(0,0,0,.06);}

        /* 顶部工具栏：全选 + 总价 +（可选：结算按钮） */
        .cart-toolbar{display:flex;align-items:center;justify-content:space-between;gap:12px;margin:10px 0 14px;}
        .checkall{display:flex;align-items:center;gap:8px;font-weight:700;}
        .sumline{color:#111827;font-weight:700;}
        .btn-dark{padding:10px 14px;border-radius:12px;border:0;background:#111827;color:#fff;cursor:pointer;}
        .btn-light{padding:8px 12px;border-radius:12px;border:1px solid #e5e7eb;background:#fff;cursor:pointer;}

        /* 表头 + 行 */
        .cart-head{display:grid;grid-template-columns:60px 1.2fr 120px 200px 140px 100px;gap:12px;align-items:center;
            font-weight:700;border-bottom:1px solid #eee;padding:10px 0;}
        .cart-row{display:grid;grid-template-columns:60px 1.2fr 120px 200px 140px 100px;gap:12px;align-items:center;
            padding:12px 0;border-bottom:1px solid #f1f1f1;}

        .col-name{display:flex;align-items:center;gap:10px;}
        .thumb{width:72px;height:54px;object-fit:cover;border-radius:10px;background:#f3f4f6;}
        .name{font-weight:800;}
        .muted{color:#6b7280;font-size:12px;}
        .price{font-weight:700;}
        .qtyInput{width:90px;height:34px;border-radius:10px;border:1px solid #e5e7eb;text-align:center;}

        .empty{padding:40px;text-align:center;color:#999;}
        .cart-foot{display:flex;justify-content:space-between;align-items:center;margin-top:16px;}
        .btn{padding:10px 16px;border-radius:14px;background:#111827;color:#fff;}
        .total{font-size:18px;font-weight:900;}
    </style>
</head>

<body>
<div class="cart-wrap">
    <h2>🛒 我的购物车</h2>

    <div class="cart-card">

        <c:if test="${empty cartList}">
            <div class="empty">购物车还是空的，快去选购商品吧～</div>
        </c:if>

        <c:if test="${not empty cartList}">
            <!-- 工具栏：放进卡片里（不会跑到左上角） -->
            <div class="cart-toolbar">
                <label class="checkall">
                    <input type="checkbox" id="checkAll"> 全选
                </label>

                <div class="sumline">
                    已选 <span id="selCount">0</span> 件，
                    总价：￥<span id="totalPrice">0.00</span>
                </div>

                <!-- 预留：后面做订单结算用（不影响现在） -->
                <form id="checkoutForm" action="<%=request.getContextPath()%>/order" method="post">
                    <input type="hidden" name="action" value="create">
                    <input type="hidden" id="selectedPids" name="pids" value="">
                    <button type="submit" class="btn-dark">去结算</button>
                </form>
            </div>

            <div class="cart-head">
                <div>选择</div>
                <div>商品</div>
                <div>单价</div>
                <div>数量</div>
                <div>小计</div>
                <div>操作</div>
            </div>

            <c:forEach items="${cartList}" var="c">
                <div class="cart-row" data-pid="${c.productId}">
                    <!-- 选择 -->
                    <div>
                        <input type="checkbox" class="itemCheck"
                               <c:if test="${c.checked}">checked</c:if>>
                    </div>

                    <!-- 商品 -->
                    <div class="col-name">
                        <img class="thumb" src="<%=request.getContextPath()%>${c.imagePath}" alt="${c.productName}">
                        <div>
                            <div class="name">${c.productName}</div>
                            <div class="muted">（修改数量后自动保存）</div>
                        </div>
                    </div>

                    <!-- 单价 -->
                    <div class="price col-price">￥${c.price}</div>

                    <!-- 数量：onchange 自动提交（qty=0 交给 UpdateCartServlet 删除） -->
                    <div>
                        <form action="<%=request.getContextPath()%>/updateCart" method="post" class="qtyForm">
                            <input type="hidden" name="pid" value="${c.productId}">
                            <input type="number" name="qty" class="qtyInput" value="${c.quantity}" min="0">
                        </form>
                        <div class="muted">改为 0 自动删除</div>
                    </div>

                    <!-- 小计（EL 计算） -->
                    <div class="price col-sub">￥${c.price * c.quantity}</div>

                    <!-- 删除 -->
                    <div>
                        <form action="<%=request.getContextPath()%>/deleteCart" method="post">
                            <input type="hidden" name="pid" value="${c.productId}">
                            <button type="submit" class="btn-light">删除</button>
                        </form>
                    </div>
                </div>
            </c:forEach>

            <div class="cart-foot">
                <div class="total">提示：库存会在“下单结算”时扣减</div>
                <a class="btn" href="<%=request.getContextPath()%>/category">继续购物</a>
            </div>
        </c:if>

    </div>
</div>

<script>
    const checkAll = document.getElementById("checkAll");
    const items = Array.from(document.querySelectorAll(".itemCheck"));
    const totalBox = document.getElementById("totalPrice");
    const selCountBox = document.getElementById("selCount");
    const selectedPidsInput = document.getElementById("selectedPids");

    function calc() {
        let total = 0;
        let cnt = 0;
        let pids = [];

        items.forEach(cb => {
            const row = cb.closest(".cart-row");
            const pid = row.dataset.pid;

            const priceText = row.querySelector(".col-price").innerText.replace("￥", "");
            const price = parseFloat(priceText) || 0;

            const qtyInput = row.querySelector(".qtyInput");
            const qty = parseInt((qtyInput && qtyInput.value) ? qtyInput.value : "0");

            if (cb.checked && qty > 0) {
                cnt += qty;
                total += price * qty;
                pids.push(pid);
            }
        });

        selCountBox.innerText = cnt;
        totalBox.innerText = total.toFixed(2);
        if (selectedPidsInput) selectedPidsInput.value = pids.join(",");
    }

    // 全选
    if (checkAll) {
        checkAll.addEventListener("change", () => {
            items.forEach(cb => cb.checked = checkAll.checked);
            calc();
        });
    }

    // 单项勾选
    items.forEach(cb => cb.addEventListener("change", () => {
        if (checkAll) checkAll.checked = items.length > 0 && items.every(x => x.checked);
        calc();
    }));

    // 数量修改：change 后先刷新总价，然后提交表单更新数据库
    document.querySelectorAll(".qtyInput").forEach(input => {
        input.addEventListener("change", function () {
            calc();
            const f = this.closest("form");
            if (f) f.submit();
        });
    });

    // 初始化
    if (checkAll) checkAll.checked = items.length > 0 && items.every(x => x.checked);
    calc();
</script>
</body>
</html>
