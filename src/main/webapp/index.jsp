
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Shopping Mall - 首页</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/static/css/home.css" />
</head>

<body>
<%
    String u = (String) session.getAttribute("loginUser");
%>

<!-- 顶部导航 -->
<header class="topbar">
    <div class="container topbar-inner">
        <a class="brand" href="<%=request.getContextPath()%>/category">

        <span class="brand-mark"></span>
            <span class="brand-name">Shopping Mall</span>
        </a>

        <nav class="nav">
            <a class="active" href="<%=request.getContextPath()%>/category">首页</a>

            <a href="#category">分类</a>
            <a href="#hot">热门</a>
            <a href="<%=request.getContextPath()%>/cartList">🛒 购物车</a>
            <a href="<%=request.getContextPath()%>/orderList">我的订单</a>

        </nav>

        <div class="search">
            <span class="search-ico">🔎</span>
            <input id="searchInput" type="text" placeholder="搜索商品、品牌、关键词…" />
        </div>

        <div class="user">
            <% if (u == null) { %>
            <a class="btn" href="<%=request.getContextPath()%>/login.jsp">登录</a>
            <a class="btn btn-primary" href="<%=request.getContextPath()%>/register.jsp">注册</a>
            <% } else { %>
            <span class="pill">👋 你好，<b><%=u%></b></span>
            <a class="btn btn-primary" href="<%=request.getContextPath()%>/logout">退出</a>
            <% } %>
        </div>
    </div>
</header>

<main class="container">
    <!-- Hero -->
    <section class="hero">
        <div class="hero-left">
            <h1>冬季上新 · 精选好物<br/>限时优惠进行中</h1>
            <p>真情服务，方便万家
            </p>
            <div class="hero-actions">
                <a class="btn btn-primary" href="#hot">去逛热门</a>
                <a class="btn" href="#category">浏览分类</a>
            </div>

            <div class="badges">
                <span class="badge">🚚 满 99 包邮</span>
                <span class="badge">🛡️ 正品保障</span>
                <span class="badge">💳 支持分期</span>
            </div>

        </div>

        <div class="hero-right">
            <div class="hero-slider" id="heroSlider">
                <div class="hero-slider-track">
                    <img class="hero-img" src="static/image/test.png" alt="banner 1">
                    <img class="hero-img" src="static/image/love.png" alt="banner 2">
                    <img class="hero-img" src="static/image/test.png" alt="banner 5">
                </div>

                <!-- 左右按钮 -->
                <button class="hero-slider-btn prev">‹</button>
                <button class="hero-slider-btn next">›</button>
            </div>
        </div>

    </section>




    <!-- 分类 -->
    <section id="category" class="section">
        <div class="section-head">
            <div>
                <div class="section-title">商品分类</div>
                <div class="section-sub">点一下快速筛选</div>
            </div>
            <div class="section-sub">支持：分类 + 搜索联动</div>
        </div>

        <div class="cats" id="catBar">
            <!-- 全部：cid=0 表示不按分类筛选 -->
            <a class="cat active"
               href="<%=request.getContextPath()%>/productList?cid=0">全部</a>

            <!-- 动态分类：从 request 里拿到 categoryList -->
            <c:forEach items="${categoryList}" var="c">
                <a class="cat"
                   href="<%=request.getContextPath()%>/productList?cid=${c.categoryId}">
                        ${c.categoryName}
                </a>
            </c:forEach>
        </div>

    </section>

    <!-- 商品 -->
    <section id="hot" class="section">
        <div class="section-head">
            <div>
                <div class="section-title">热门商品</div>
                <div class="section-sub">大家都在买</div>
            </div>
        </div>

        <div class="grid" id="productGrid">
            <article class="card" data-category="digital" data-title="旗舰智能手机 120Hz 高刷屏">
                <img class="card-img" src="https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?auto=format&fit=crop&w=1200&q=80" alt="手机">
                <div class="card-body">
                    <div class="card-title">旗舰智能手机</div>
                    <div class="card-desc">120Hz 高刷屏 / 长续航 / 影像升级</div>
                    <div class="card-foot">
                        <div class="price">￥4999</div>
                        <button class="add">加入购物车</button>
                    </div>
                </div>
            </article>

            <article class="card" data-category="digital" data-title="主动降噪耳机 30小时续航">
                <img class="card-img" src="https://img.alicdn.com/i3/2215480742032/O1CN01dMfjdq1QshcRaFP5D_!!2215480742032.jpg" alt="耳机">
                <div class="card-body">
                    <div class="card-title">主动降噪耳机</div>
                    <div class="card-desc">沉浸音效 / 30 小时续航 / 轻量佩戴</div>
                    <div class="card-foot">
                        <div class="price">￥799</div>
                        <button class="add">加入购物车</button>
                    </div>
                </div>
            </article>

            <article class="card" data-category="clothes" data-title="冬季保暖外套 抗风显瘦">
                <img class="card-img" src="https://images.unsplash.com/photo-1520975916090-3105956dac38?auto=format&fit=crop&w=1200&q=80" alt="外套">
                <div class="card-body">
                    <div class="card-title">冬季保暖外套</div>
                    <div class="card-desc">抗风保暖 / 多色可选 / 版型显瘦</div>
                    <div class="card-foot">
                        <div class="price">￥359</div>
                        <button class="add">加入购物车</button>
                    </div>
                </div>
            </article>

            <article class="card" data-category="home" data-title="智能空气炸锅 低脂烹饪">
                <img class="card-img" src="https://tse3-mm.cn.bing.net/th/id/OIP-C.etKQJAQdUE-CsjsJrQlWhgHaHa?w=205&h=206&c=7&r=0&o=7&cb=ucfimg2&dpr=1.5&pid=1.7&rm=3&ucfimg=1" alt="空气炸锅">
                <div class="card-body">
                    <div class="card-title">智能空气炸锅</div>
                    <div class="card-desc">低脂烹饪 / 4L 容量 / 一键菜单</div>
                    <div class="card-foot">
                        <div class="price">￥299</div>
                        <button class="add">加入购物车</button>
                    </div>
                </div>
            </article>

            <article class="card" data-category="food" data-title="每日坚果礼包 营养组合">
                <img class="card-img" src="https://m.360buyimg.com/mobilecms/s750x750_jfs/t24187/286/2626382123/286711/8243b0e6/5b88af74N104a80ca.jpg!q80.dpg" alt="坚果">
                <div class="card-body">
                    <div class="card-title">每日坚果礼包</div>
                    <div class="card-desc">营养组合 / 独立小包 / 轻松带走</div>
                    <div class="card-foot">
                        <div class="price">￥59</div>
                        <button class="add">加入购物车</button>
                    </div>
                </div>
            </article>

            <article class="card" data-category="home" data-title="香氛加湿器 氛围灯">
                <img class="card-img" src="https://images.unsplash.com/photo-1556228578-8c89e6adf883?auto=format&fit=crop&w=1200&q=80" alt="加湿器">
                <div class="card-body">
                    <div class="card-title">香氛加湿器</div>
                    <div class="card-desc">静音雾化 / 氛围灯 / 卧室必备</div>
                    <div class="card-foot">
                        <div class="price">￥129</div>
                        <button class="add">加入购物车</button>
                    </div>
                </div>
            </article>

            <article class="card" data-category="digital" data-title="轻薄笔记本 办公学习">
                <img class="card-img" src="https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=1200&q=80" alt="笔记本">
                <div class="card-body">
                    <div class="card-title">轻薄笔记本</div>
                    <div class="card-desc">高性能轻薄 / 续航给力 / 办公学习</div>
                    <div class="card-foot">
                        <div class="price">￥5899</div>
                        <button class="add">加入购物车</button>
                    </div>
                </div>
            </article>

            <article class="card" data-category="clothes" data-title="百搭运动鞋 舒适缓震">
                <img class="card-img" src="https://doc-fd.zol-img.com.cn/t_s2000x2000/g7/M00/07/0F/ChMkK2d4ZnGIEND9AAKePxhjOhUAAnflwFjMhMAAp5X786.jpg">
                <div class="card-body">
                    <div class="card-title">百搭运动鞋</div>
                    <div class="card-desc">舒适缓震 / 轻盈透气 / 通勤百搭</div>
                    <div class="card-foot">
                        <div class="price">￥299</div>
                        <button class="add">加入购物车</button>
                    </div>
                </div>
            </article>
        </div>
    </section>

    <footer class="footer">
        <div>
            <a href="#">关于我们</a>
            <a href="#">帮助中心</a>
            <a href="#">客服热线：400-888-8888</a>
        </div>
        <div class="footer-copy">© 2025 Jishou University
           Han Luo 版权所有</div>
    </footer>
</main>

<script src="<%=request.getContextPath()%>/static/js/home.js"></script>
</body>
</html>
