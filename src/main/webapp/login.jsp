<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8" />
    <title>登录</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/static/css/auth.css">
</head>
<body>
<div class="auth-wrap">
    <div class="card">
        <h1 class="h1">用户登录</h1>
        <div class="muted">请输入你的账号密码登录系统</div>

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
            <a href="<%=request.getContextPath()%>/register.jsp">去注册</a>
        </div>
    </div>
</div>
</body>
</html>
