<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>下单成功 - MALL+</title>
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
            <a href="<%=request.getContextPath()%>/cartList">购物车</a>
            <a href="<%=request.getContextPath()%>/member">会员</a>
            <a class="active" href="<%=request.getContextPath()%>/orderList">订单</a>
        </nav>
    </div>
</header>

<main class="container page-shell">
    <section class="panel success-box">
        <div class="success-mark">✓</div>
        <h1 class="page-title">下单成功</h1>
        <p class="muted">您的订单已创建成功，可在“我的订单”中随时查看详细状态。</p>

        <div style="max-width:430px;margin:22px auto;text-align:left;">
            <div class="summary-line">
                <span class="muted">订单号</span>
                <b>${orderId}</b>
            </div>
            <div class="summary-total">
                <span>支付金额</span>
                <span style="color:#e11d48;">￥${totalAmount}</span>
            </div>
        </div>

        <div class="action-row" style="justify-content:center;">
            <a class="btn btn-dark" href="<%=request.getContextPath()%>/orderList">查看订单</a>
            <a class="btn btn-ghost" href="<%=request.getContextPath()%>/category">继续购物</a>
        </div>
    </section>
</main>
</body>
</html>
