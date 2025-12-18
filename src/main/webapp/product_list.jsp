<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>商品列表</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/static/css/home.css" />
    <style>
        /* 不想写新CSS就加一点点，让它能看 */
        .pl-wrap { margin: 20px auto; }
        .pl-head { display:flex; align-items:center; justify-content:space-between; margin: 10px 0 16px; }
        .pl-sort a { margin-left:10px; padding:8px 12px; border-radius:12px; background:#f3f4f6; display:inline-block; }
        .pl-sort a.active { background:#111827; color:#fff; }
        .pl-grid { display:grid; grid-template-columns: repeat(4, minmax(0, 1fr)); gap:16px; }
        .pl-card { background:#fff; border-radius:16px; overflow:hidden; box-shadow: 0 8px 24px rgba(0,0,0,.06); }
        .pl-img { width:100%; height:180px; object-fit:cover; display:block; background:#f3f4f6; }
        .pl-body { padding:12px 14px; }
        .pl-title { font-weight:700; margin-bottom:6px; }
        .pl-sub { color:#6b7280; font-size:12px; margin-bottom:10px; }
        .pl-foot { display:flex; align-items:center; justify-content:space-between; }
        .pl-price { font-weight:800; }
        .pl-btn { padding:8px 12px; border-radius:12px; background:#111827; color:#fff; display:inline-block; }
        @media (max-width: 1100px){ .pl-grid{ grid-template-columns: repeat(3,1fr);} }
        @media (max-width: 800px){ .pl-grid{ grid-template-columns: repeat(2,1fr);} }
        @media (max-width: 520px){ .pl-grid{ grid-template-columns: 1fr;} }
    </style>
</head>

<body>

<div class="container pl-wrap">

    <div class="pl-head">
        <div>
            <h2 style="margin:0;">商品列表</h2>
            <div style="color:#6b7280;font-size:13px;">
                当前分类ID：${cid}
                <c:if test="${not empty sort}">，排序：${sort}</c:if>
            </div>
        </div>

        <div class="pl-sort">
            <a href="<%=request.getContextPath()%>/productList?cid=${cid}&sort=asc"
               class="<c:if test='${sort=="asc"}'>active</c:if>">价格↑</a>
            <a href="<%=request.getContextPath()%>/productList?cid=${cid}&sort=desc"
               class="<c:if test='${sort=="desc"}'>active</c:if>">价格↓</a>
            <a href="<%=request.getContextPath()%>/category" style="margin-left:10px;">返回首页</a>
        </div>
    </div>

    <c:if test="${empty productList}">
        <div style="padding:16px;border-radius:12px;background:#f9fafb;color:#6b7280;">
            当前分类暂无商品，请先往 product 表插入测试数据。
        </div>
    </c:if>

    <div class="pl-grid">
        <c:forEach items="${productList}" var="p">
            <div class="pl-card">
                <img class="pl-img" src="<%=request.getContextPath()%>${p.imagePath}" alt="${p.productName}">
                <div class="pl-body">
                    <div class="pl-title">${p.productName}</div>
                    <div class="pl-sub">分类：${p.categoryName} ｜ 库存：${p.stock}</div>
                    <div class="pl-foot">
                        <div class="pl-price">￥${p.price}</div>

                        <!-- 下一步4.1：详情页Servlet写好后就能用 -->
                        <a class="pl-btn" href="<%=request.getContextPath()%>/productDetail?pid=${p.productId}">
                            查看详情
                        </a>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>

</div>

</body>
</html>
