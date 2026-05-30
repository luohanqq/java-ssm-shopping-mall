<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>注册 - MALL+</title>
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
            <h1>创建账号，开启完整购物流程。</h1>
            <p>注册后可加入购物车、提交订单、查看历史订单，演示时更像一套闭环的电商应用。</p>
        </div>
        <span style="color:rgba(255,255,255,.72);font-size:13px;">Modern Java Web Experience</span>
    </section>

    <section class="auth-panel">
        <div class="card">
            <h1 class="h1">创建账号</h1>
            <div class="muted">填写基础信息，马上进入 MALL+。</div>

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
                    <input class="input" type="text" name="username" required/>
                </div>

                <div class="form-item">
                    <label class="label">密码</label>
                    <input class="input" type="password" name="password" required/>
                </div>

                <div class="form-item">
                    <label class="label">手机号</label>
                    <input class="input" type="text" name="phone"/>
                </div>

                <button class="btn" type="submit">注册</button>
            </form>

            <div class="row">
                <span>已有账号？</span>
                <a href="<%=request.getContextPath()%>/login.jsp">去登录</a>
            </div>
        </div>
    </section>
</div>
</body>
</html>
