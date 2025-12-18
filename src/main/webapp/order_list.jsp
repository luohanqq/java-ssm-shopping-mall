<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>我的订单</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/static/css/home.css"/>
    <style>
        .wrap{max-width:1000px;margin:30px auto;}
        .card{background:#fff;border-radius:16px;padding:16px;box-shadow:0 8px 24px rgba(0,0,0,.06);margin-bottom:14px;}
        .head{display:flex;justify-content:space-between;gap:10px;flex-wrap:wrap;}
        .muted{color:#6b7280;font-size:12px;}
        .status{padding:6px 10px;border-radius:999px;background:#f3f4f6;font-size:12px;}
        .items{margin-top:12px;border-top:1px solid #eee;padding-top:10px;}
        .row{display:grid;grid-template-columns:1fr 120px 120px 120px;gap:10px;padding:8px 0;border-bottom:1px solid #f7f7f7;align-items:center;}
        .row.head{font-weight:800;border-bottom:1px solid #eee;}
        .price{font-weight:800;}
        .btn{display:inline-block;margin-top:10px;padding:10px 16px;border-radius:14px;background:#111827;color:#fff;text-decoration:none;}
    </style>
</head>

<body>
<div class="wrap">
    <h2>📦 我的订单</h2>

    <c:if test="${empty orderList}">
        <div class="card">
            <div class="muted">暂无订单，先去购物吧～</div>
            <a class="btn" href="<%=request.getContextPath()%>/category">去逛逛</a>
        </div>
    </c:if>

    <c:forEach items="${orderList}" var="o">
        <div class="card">
            <div class="head">
                <div>
                    <div><b>订单号：</b>${o.orderId}</div>
                    <div class="muted"><b>下单时间：</b>${o.createTime}</div>
                </div>
                <div style="text-align:right;">
                    <div class="price">￥${o.totalAmount}</div>
                    <div class="status">${o.status}</div>
                </div>
            </div>

            <div class="items">
                <div class="row head">
                    <div>商品</div><div>单价</div><div>数量</div><div>小计</div>
                </div>

                <c:forEach items="${o.items}" var="it">
                    <div class="row">
                        <div>${it.productName}</div>
                        <div>￥${it.price}</div>
                        <div>${it.quantity}</div>
                        <div>￥${it.price * it.quantity}</div>
                    </div>
                </c:forEach>
            </div>
        </div>
    </c:forEach>

    <a class="btn" href="<%=request.getContextPath()%>/category">继续购物</a>
</div>
</body>
</html>
