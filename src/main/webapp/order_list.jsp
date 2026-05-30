<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>我的订单 - MALL+</title>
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
            <a href="<%=request.getContextPath()%>/cartList">购物车</a>
            <a class="active" href="<%=request.getContextPath()%>/orderList">订单</a>
        </nav>
        <div class="top-actions">
            <a class="btn btn-primary" href="<%=request.getContextPath()%>/category">继续购物</a>
        </div>
    </div>
</header>

<main class="container page-shell">
    <div class="page-head">
        <div>
            <h1 class="page-title">我的订单</h1>
            <div class="section-sub">查看订单金额、下单时间、状态与详细商品清单。</div>
        </div>
    </div>

    <section class="member-band" style="margin-bottom:18px;">
        <div>
            <span class="eyebrow">ORDER SERVICE</span>
            <h2>订单履约中心</h2>
            <p style="color:rgba(255,255,255,.78);line-height:1.8;">结合订单状态、会员服务、售后保障，让订单页看起来像真实商城的用户中心。</p>
        </div>
        <div class="member-card">
            <div class="member-level">VIP SUPPORT</div>
            <p style="color:rgba(255,255,255,.78);">黑金会员享 24 小时优先客服和售后加速。</p>
        </div>
    </section>

    <c:if test="${empty orderList}">
        <div class="panel empty">
            暂无订单记录，从精选好物开始创建第一笔订单。
            <div style="margin-top:18px;">
                <a class="btn btn-primary" href="<%=request.getContextPath()%>/category">去购物</a>
            </div>
        </div>
    </c:if>

    <c:forEach items="${orderList}" var="o">
        <article class="panel order-card">
            <div class="order-head">
                <div>
                    <b>订单号：${o.orderId}</b>
                    <div class="muted" style="margin-top:6px;">下单时间：${o.createTime}</div>
                </div>
                <div style="text-align:right;">
                    <div class="price">￥${o.totalAmount}</div>
                    <span class="status">${o.status}</span>
                </div>
            </div>

            <div style="margin-top:12px;">
                <div class="order-row head">
                    <div>商品</div>
                    <div>单价</div>
                    <div>数量</div>
                    <div>小计</div>
                </div>
                <c:forEach items="${o.items}" var="it">
                    <div class="order-row">
                        <div>${it.productName}</div>
                        <div>￥${it.price}</div>
                        <div>${it.quantity}</div>
                        <div><b>￥${it.price * it.quantity}</b></div>
                    </div>
                </c:forEach>
            </div>
        </article>
    </c:forEach>
</main>

<script src="<%=request.getContextPath()%>/static/js/home.js"></script>
</body>
</html>
