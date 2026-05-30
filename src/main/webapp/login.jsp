<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>登录 - MALL+</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/static/css/auth.css">
</head>
<body>
<div class="auth-wrap">
    <section class="auth-copy">
        <a class="brand" href="<%=request.getContextPath()%>/category">
            <span class="brand-mark">M</span>
            <span>MALL+</span>
        </a>
        <div>
            <h1>欢迎回到你的智选商城。</h1>
            <p>登录后可继续管理购物车、创建订单，并查看完整购买记录。传统 JSP 项目也可以拥有足够现代的第一印象。</p>
        </div>
        <span style="color:rgba(255,255,255,.72);font-size:13px;">Java Web Shopping System</span>
    </section>

    <section class="auth-panel">
        <div class="card">
            <h1 class="h1">账号登录</h1>
            <div class="muted">请输入用户名和密码进入商城系统。</div>

            <%
                String msg = (String) request.getAttribute("msg");
                if (msg != null) {
            %>
            <div class="msg"><%= msg %></div>
            <%
                }
            %>

            <form action="<%=request.getContextPath()%>/login" method="post">
                <div class="form-item">
                    <label class="label">用户名</label>
                    <input class="input" type="text" name="username" value="student" required>
                </div>

                <div class="form-item">
                    <label class="label">密码</label>
                    <input class="input" type="password" name="password" required>
                </div>

                <button class="btn" type="submit">登录</button>
            </form>

            <div class="row">
                <span>还没有账号？</span>
                <a href="<%=request.getContextPath()%>/register.jsp">立即注册</a>
            </div>
        </div>
    </section>
</div>
</body>
</html>
