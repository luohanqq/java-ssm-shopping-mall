<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8" />
    <title>注册</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/static/css/auth.css">
</head>
<body>
<div class="auth-wrap">
    <div class="card">
        <h1 class="h1">用户注册</h1>
        <div class="muted">创建账号后即可登录</div>

        <%
            String msg = (String) request.getAttribute("msg");
            if (msg != null) {
        %>
        <div class="msg"><%= msg %></div>
        <%
            }
        %>

        <form action="<%=request.getContextPath()%>/register" method="post">
            <div class="form-item">
                <label class="label">用户名</label>
                <input class="input" type="text" name="username" required />
            </div>
            <div class="form-item">
                <label class="label">密码</label>
                <input class="input" type="password" name="password" required />
            </div>
            <div class="form-item">
                <label class="label">手机号</label>
                <input class="input" type="text" name="phone" />
            </div>
            <button class="btn" type="submit">注册</button>
        </form>

        <div class="row">
            <span>已有账号？</span>
            <a href="<%=request.getContextPath()%>/login.jsp">去登录</a>
        </div>
    </div>
</div>
</body>
</html>
