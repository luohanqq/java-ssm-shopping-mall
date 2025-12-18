<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8"/>
    <title>下单成功</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/static/css/home.css"/>
    <style>
        .box{max-width:800px;margin:40px auto;background:#fff;border-radius:16px;padding:20px;
            box-shadow:0 8px 24px rgba(0,0,0,.06);}
        .btn{display:inline-block;margin-top:12px;padding:10px 16px;border-radius:14px;background:#111827;color:#fff;text-decoration:none;}
        .muted{color:#6b7280;}
    </style>
</head>
<body>
<div class="box">
    <h2>✅ 下单成功</h2>
    <p class="muted">订单号：<b>${orderId}</b></p>
    <p class="muted">订单金额：<b>￥${totalAmount}</b></p>

    <a class="btn" href="<%=request.getContextPath()%>/cartList">返回购物车</a>
    <a class="btn" href="<%=request.getContextPath()%>/category">继续购物</a>
</div>
</body>
</html>
