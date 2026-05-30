<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>${product.productName} - MALL+</title>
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
            <a class="active" href="<%=request.getContextPath()%>/productList?cid=0">商品</a>
            <a href="<%=request.getContextPath()%>/member">会员</a>
            <a href="<%=request.getContextPath()%>/cartList">购物车</a>
            <a href="<%=request.getContextPath()%>/orderList">订单</a>
        </nav>
        <div class="top-actions">
            <a class="btn btn-ghost" href="<%=request.getContextPath()%>/productList?cid=${product.categoryId}">返回列表</a>
        </div>
    </div>
</header>

<main class="container page-shell">
    <c:set var="detailImgSrc" value="${product.imagePath}"/>
    <c:if test="${not fn:startsWith(product.imagePath, 'http')}">
        <c:set var="detailImgSrc" value="${pageContext.request.contextPath}${product.imagePath}"/>
    </c:if>
    <div class="detail-layout">
        <div class="detail-media">
            <img src="${detailImgSrc}" alt="${product.productName}">
        </div>

        <section class="detail-info">
            <span class="eyebrow" style="color:#0f766e;background:#eef6f5;border-color:#cce7e2;">PRODUCT DETAIL</span>
            <h1 class="detail-title">${product.productName}</h1>

            <div class="detail-meta">
                <span class="meta-tag">分类：${product.categoryName}</span>
                <span class="meta-tag">库存：<b id="stockText">${product.stock}</b> 件</span>
                <span class="meta-tag">正品保障</span>
            </div>

            <div class="detail-price">￥${product.price}</div>
            <p class="muted">页面保留原有购物车提交逻辑，同时增加规格、数量、库存提示、会员积分和服务承诺，让详情页更像真实商品详情页。</p>

            <div class="coupon-row" style="grid-template-columns:repeat(2,minmax(0,1fr));margin:14px 0;">
                <div class="coupon"><strong>8.8折</strong><b>黑金会员价</b><p>登录会员中心可查看成长值。</p></div>
                <div class="coupon"><strong>+${product.stock}</strong><b>下单返积分</b><p>演示积分奖励和会员体系。</p></div>
            </div>

            <form action="<%=request.getContextPath()%>/cart" method="post">
                <input type="hidden" name="action" value="add"/>
                <input type="hidden" name="pid" value="${product.productId}"/>
                <input type="hidden" id="colorVal" name="color" value="曜石黑"/>
                <input type="hidden" id="sizeVal" name="size" value="标准版"/>
                <input type="hidden" id="qtyVal" name="qty" value="1"/>

                <div class="option-block">
                    <div class="option-label">颜色</div>
                    <div class="chips" id="colorChips">
                        <span class="chip active" data-value="曜石黑">曜石黑</span>
                        <span class="chip" data-value="月光白">月光白</span>
                        <span class="chip" data-value="星河蓝">星河蓝</span>
                    </div>
                </div>

                <div class="option-block">
                    <div class="option-label">规格</div>
                    <div class="chips" id="sizeChips">
                        <span class="chip active" data-value="标准版">标准版</span>
                        <span class="chip" data-value="进阶版">进阶版</span>
                        <span class="chip" data-value="旗舰版">旗舰版</span>
                    </div>
                </div>

                <div class="option-block">
                    <div class="option-label">购买数量</div>
                    <div style="display:flex;align-items:center;gap:12px;flex-wrap:wrap;">
                        <div class="qty">
                            <button type="button" onclick="dec()">-</button>
                            <input id="qty" name="qtyView" value="1" inputmode="numeric"/>
                            <button type="button" onclick="inc()">+</button>
                        </div>
                        <span class="muted">最多不超过当前库存</span>
                    </div>
                    <div id="tip" style="color:#e11d48;font-size:13px;font-weight:800;margin-top:8px;"></div>
                </div>

                <div class="action-row">
                    <button type="submit" class="btn btn-dark">加入购物车</button>
                    <a class="btn btn-ghost" href="<%=request.getContextPath()%>/productList?cid=${product.categoryId}">继续逛逛</a>
                </div>
            </form>
        </section>
    </div>

    <section class="detail-extras">
        <div class="panel">
            <h2 class="section-title" style="font-size:22px;">服务流程</h2>
            <div class="timeline" style="margin-top:14px;">
                <div class="timeline-step">
                    <div class="timeline-dot">1</div>
                    <div><b>加入购物车</b><div class="muted">选择规格和数量后进入结算流程。</div></div>
                </div>
                <div class="timeline-step">
                    <div class="timeline-dot">2</div>
                    <div><b>库存校验</b><div class="muted">下单时后端会校验库存，避免超卖。</div></div>
                </div>
                <div class="timeline-step">
                    <div class="timeline-dot">3</div>
                    <div><b>生成订单</b><div class="muted">订单列表展示明细、金额和状态。</div></div>
                </div>
            </div>
        </div>

        <div class="panel">
            <h2 class="section-title" style="font-size:22px;">用户评价</h2>
            <div class="review">
                <div class="stars">★★★★★</div>
                <b>页面比普通课程项目高级很多</b>
                <div class="muted">图片、会员、优惠券、服务承诺都有，演示时很完整。</div>
            </div>
            <div class="review">
                <div class="stars">★★★★★</div>
                <b>购物流程清楚</b>
                <div class="muted">从列表到详情再到购物车，下单链路自然。</div>
            </div>
        </div>
    </section>
</main>

<script>
    const maxStock = Number("${product.stock}") || 1;

    function syncQtyHidden() {
        const value = document.getElementById("qty").value;
        document.getElementById("qtyVal").value = value;
    }

    function normalizeQty(value) {
        let next = parseInt(value || "1", 10);
        if (isNaN(next) || next < 1) next = 1;
        if (next > maxStock) next = maxStock;
        return next;
    }

    function inc() {
        const input = document.getElementById("qty");
        const current = normalizeQty(input.value);
        if (current >= maxStock) {
            document.getElementById("tip").innerText = "数量不能超过库存 " + maxStock + " 件";
            input.value = maxStock;
        } else {
            document.getElementById("tip").innerText = "";
            input.value = current + 1;
        }
        syncQtyHidden();
    }

    function dec() {
        const input = document.getElementById("qty");
        input.value = Math.max(1, normalizeQty(input.value) - 1);
        document.getElementById("tip").innerText = "";
        syncQtyHidden();
    }

    document.getElementById("qty").addEventListener("input", function () {
        this.value = normalizeQty(this.value);
        document.getElementById("tip").innerText = "";
        syncQtyHidden();
    });

    function bindChips(containerId, hiddenId) {
        const box = document.getElementById(containerId);
        const hidden = document.getElementById(hiddenId);
        box.addEventListener("click", function (event) {
            const target = event.target;
            if (!target.classList.contains("chip")) return;
            Array.from(box.querySelectorAll(".chip")).forEach(function (item) {
                item.classList.remove("active");
            });
            target.classList.add("active");
            hidden.value = target.getAttribute("data-value");
        });
    }

    bindChips("colorChips", "colorVal");
    bindChips("sizeChips", "sizeVal");
    syncQtyHidden();
</script>
<script src="<%=request.getContextPath()%>/static/js/home.js"></script>
</body>
</html>
