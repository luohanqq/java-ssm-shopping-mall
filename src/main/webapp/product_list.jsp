<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>商品列表 - MALL+</title>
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
        <div class="search">
            <input id="searchInput" type="text" placeholder="在当前列表中搜索"/>
        </div>
    </div>
</header>

<main class="container page-shell">
    <div class="page-head">
        <div>
            <h1 class="page-title">商品列表</h1>
            <div class="section-sub">
                当前分类 ID：${cid}
                <c:if test="${not empty sort}">，排序：${sort}</c:if>
            </div>
        </div>

        <div class="toolbar">
            <a class="btn btn-ghost" href="<%=request.getContextPath()%>/productList?cid=${cid}&sort=asc">价格从低到高</a>
            <a class="btn btn-ghost" href="<%=request.getContextPath()%>/productList?cid=${cid}&sort=desc">价格从高到低</a>
            <a class="btn btn-primary" href="<%=request.getContextPath()%>/category">返回首页</a>
        </div>
    </div>

    <section class="campaign-grid" style="margin-bottom:18px;">
        <a class="campaign" href="<%=request.getContextPath()%>/member">
            <img src="https://images.unsplash.com/photo-1523381294911-8d3cead13475?auto=format&fit=crop&w=1200&q=88" alt="会员价">
            <div class="campaign-content">
                <span class="eyebrow">VIP PRICE</span>
                <b>会员价专区</b>
                <p>黑金会员享受专属折扣与包邮券。</p>
            </div>
        </a>
        <a class="campaign" href="<%=request.getContextPath()%>/productList?cid=${cid}&sort=asc">
            <img src="https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=1200&q=88" alt="低价好物">
            <div class="campaign-content">
                <span class="eyebrow">VALUE</span>
                <b>低价好物</b>
                <p>按价格从低到高排序，适合快速选购。</p>
            </div>
        </a>
        <a class="campaign" href="<%=request.getContextPath()%>/cartList">
            <img src="https://images.unsplash.com/photo-1512436991641-6745cdb1723f?auto=format&fit=crop&w=1200&q=88" alt="购物车">
            <div class="campaign-content">
                <span class="eyebrow">CHECKOUT</span>
                <b>购物车结算</b>
                <p>加入商品后可勾选结算并创建订单。</p>
            </div>
        </a>
    </section>

    <div class="shop-layout">
        <aside class="panel filter-panel">
            <h2 class="section-title" style="font-size:22px;">购物助手</h2>
            <div class="section-sub">这些是展示型筛选入口，提升商城完整感。</div>
            <div class="filter-list">
                <div class="filter-item"><span>会员专享</span><b>8.8折</b></div>
                <div class="filter-item"><span>满减券</span><b>￥80</b></div>
                <div class="filter-item"><span>包邮门槛</span><b>￥99</b></div>
                <div class="filter-item"><span>售后保障</span><b>7天</b></div>
            </div>
            <a class="btn btn-dark" style="width:100%;margin-top:14px;" href="<%=request.getContextPath()%>/member">查看会员权益</a>
        </aside>

        <section>
            <c:if test="${empty productList}">
                <div class="empty">
                    当前分类暂时没有商品。请执行项目根目录下的 database_demo_seed.sql，商品会立刻变丰富。
                </div>
            </c:if>

            <div class="pl-grid">
                <c:forEach items="${productList}" var="p">
                    <c:set var="imgSrc" value="${p.imagePath}"/>
                    <c:if test="${not fn:startsWith(p.imagePath, 'http')}">
                        <c:set var="imgSrc" value="${pageContext.request.contextPath}${p.imagePath}"/>
                    </c:if>
                    <article class="pl-card" data-search-card data-title="${p.productName} ${p.categoryName}">
                        <a href="<%=request.getContextPath()%>/productDetail?pid=${p.productId}">
                            <img class="pl-img" src="${imgSrc}" alt="${p.productName}">
                        </a>
                        <div class="pl-body">
                            <div class="card-kicker">${p.categoryName} · 会员可积分</div>
                            <div class="pl-title">${p.productName}</div>
                            <div class="pl-sub">库存：${p.stock} 件 · 支持购物车、订单、会员权益展示</div>
                            <div class="pl-foot">
                                <div>
                                    <div class="pl-price">￥${p.price}</div>
                                    <div class="muted">黑金会员约 8.8 折</div>
                                </div>
                                <a class="btn btn-primary" href="<%=request.getContextPath()%>/productDetail?pid=${p.productId}">
                                    查看详情
                                </a>
                            </div>
                        </div>
                    </article>
                </c:forEach>
            </div>
        </section>
    </div>
</main>

<script src="<%=request.getContextPath()%>/static/js/home.js"></script>
</body>
</html>
