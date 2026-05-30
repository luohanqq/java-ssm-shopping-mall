<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>MALL+ 智选商城</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/static/css/home.css"/>
</head>
<body>
<%
    String u = (String) session.getAttribute("loginUser");
%>

<header class="topbar">
    <div class="container topbar-inner">
        <a class="brand" href="<%=request.getContextPath()%>/category">
            <span class="brand-mark"></span>
            <span class="brand-name">MALL+</span>
        </a>

        <nav class="nav">
            <a class="active" href="<%=request.getContextPath()%>/category">首页</a>
            <a href="#category">分类</a>
            <a href="#campaign">活动</a>
            <a href="#hot">精选</a>
            <a href="<%=request.getContextPath()%>/member">会员</a>
            <a href="<%=request.getContextPath()%>/cartList">购物车</a>
            <a href="<%=request.getContextPath()%>/orderList">订单</a>
        </nav>

        <div class="search">
            <input id="searchInput" type="text" placeholder="搜索商品、场景或关键词"/>
        </div>

        <div class="top-actions">
            <% if (u == null) { %>
            <a class="mini-link" href="<%=request.getContextPath()%>/login.jsp">登录</a>
            <a class="btn btn-primary" href="<%=request.getContextPath()%>/register.jsp">注册</a>
            <% } else { %>
            <span class="pill">你好，<b><%=u%></b></span>
            <a class="btn btn-primary" href="<%=request.getContextPath()%>/logout">退出</a>
            <% } %>
        </div>
    </div>
</header>

<main class="container page-shell">
    <section class="hero">
        <div class="hero-panel">
            <div class="hero-content">
                <span class="eyebrow">MALL+ SUPER APP</span>
                <h1>潮流生活、会员权益、限时大促一次到位。</h1>
                <p>这不再是单薄的商品列表，而是一套有首页运营、会员成长、优惠券、积分、订单、购物车和商品详情的完整商城展示。</p>
                <div class="hero-actions">
                    <a class="btn btn-accent" href="#campaign">进入大促会场</a>
                    <a class="btn" href="<%=request.getContextPath()%>/productList?cid=0">查看全部商品</a>
                </div>
            </div>

            <div class="hero-metrics">
                <div class="metric">
                    <strong>VIP</strong>
                    <span>会员权益</span>
                </div>
                <div class="metric">
                    <strong>50+</strong>
                    <span>商品展示</span>
                </div>
                <div class="metric">
                    <strong>8.8</strong>
                    <span>会员折扣</span>
                </div>
            </div>
        </div>

        <div class="hero-showcase">
            <a class="showcase-main" href="<%=request.getContextPath()%>/productList?cid=0">
                <img src="https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=1200&q=88" alt="潮流穿搭展示">
                <div class="showcase-caption">
                    <div>
                        <b>潮流新品首发</b>
                        <span>服饰、美妆、数码跨品类推荐</span>
                    </div>
                    <span class="btn btn-primary">进入</span>
                </div>
            </a>
            <a class="showcase-side" href="<%=request.getContextPath()%>/cartList">
                <img src="https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?auto=format&fit=crop&w=1200&q=88" alt="购物车与优惠展示">
                <div class="showcase-caption">
                    <div>
                        <b>购物车结算</b>
                        <span>优惠券、会员折扣、订单闭环</span>
                    </div>
                </div>
            </a>
        </div>
    </section>

    <section class="feature-strip" aria-label="服务能力">
        <div class="feature">
            <b>会员成长</b>
            <span>积分、等级、专属券、生日礼展示齐全。</span>
        </div>
        <div class="feature">
            <b>限时活动</b>
            <span>首页会场、秒杀、品牌闪购强化运营感。</span>
        </div>
        <div class="feature">
            <b>高清商品</b>
            <span>支持网络高清图，Navicat 插入 URL 即可展示。</span>
        </div>
        <div class="feature">
            <b>完整闭环</b>
            <span>注册登录、详情、购物车、下单、订单全链路。</span>
        </div>
    </section>

    <section id="campaign" class="section">
        <div class="section-head">
            <div>
                <h2 class="section-title">商城活动会场</h2>
                <div class="section-sub">让页面看起来像真实电商首页，而不是课程草稿。</div>
            </div>
        </div>
        <div class="campaign-grid">
            <a class="campaign tall" href="<%=request.getContextPath()%>/productList?cid=0">
                <img src="https://images.unsplash.com/photo-1607082349566-187342175e2f?auto=format&fit=crop&w=1400&q=88" alt="超级品牌日">
                <div class="campaign-content">
                    <span class="eyebrow">SUPER SALE</span>
                    <b>超级品牌日<br>精选低至 5 折</b>
                    <p>数码、生活方式、潮流服饰多会场联动。</p>
                </div>
            </a>
            <a class="campaign" href="<%=request.getContextPath()%>/member">
                <img src="https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?auto=format&fit=crop&w=1200&q=88" alt="会员福利">
                <div class="campaign-content">
                    <span class="eyebrow">VIP CLUB</span>
                    <b>黑金会员专享</b>
                    <p>专属券、积分、免邮和生日礼。</p>
                </div>
            </a>
            <a class="campaign" href="<%=request.getContextPath()%>/productList?cid=0&sort=asc">
                <img src="https://images.unsplash.com/photo-1441984904996-e0b6ba687e04?auto=format&fit=crop&w=1200&q=88" alt="新品集合">
                <div class="campaign-content">
                    <span class="eyebrow">NEW DROP</span>
                    <b>春夏新品集合</b>
                    <p>按价格排序，快速找到入门好物。</p>
                </div>
            </a>
        </div>
    </section>

    <section class="section member-band">
        <div>
            <span class="eyebrow">MALL+ MEMBER</span>
            <h2>开通会员中心，项目完整度立刻拉满。</h2>
            <p style="color:rgba(255,255,255,.78);line-height:1.8;">展示积分、等级、优惠券、专属客服、免邮券等能力，答辩时可以说明这是围绕用户生命周期设计的会员模块。</p>
            <div class="benefit-grid">
                <div class="benefit"><b>8.8 折</b><span>会员专享价</span></div>
                <div class="benefit"><b>1200</b><span>成长积分</span></div>
                <div class="benefit"><b>3 张</b><span>待使用券</span></div>
                <div class="benefit"><b>24h</b><span>专属客服</span></div>
            </div>
        </div>
        <div class="member-card">
            <div class="member-level">BLACK GOLD</div>
            <p style="color:rgba(255,255,255,.78);line-height:1.8;">当前账号：<%= (u == null ? "游客" : u) %></p>
            <a class="btn btn-accent" href="<%=request.getContextPath()%>/member">进入会员中心</a>
        </div>
    </section>

    <section class="section">
        <div class="section-head">
            <div>
                <h2 class="section-title">可领取优惠券</h2>
                <div class="section-sub">无需新表也能展示丰富促销能力；需要落库时可用我给你的 SQL 扩展。</div>
            </div>
        </div>
        <div class="coupon-row">
            <div class="coupon"><strong>￥30</strong><b>满 199 可用</b><p>新人首单券，适合演示优惠体系。</p></div>
            <div class="coupon"><strong>￥80</strong><b>数码专享券</b><p>手机、耳机、智能设备会场可用。</p></div>
            <div class="coupon"><strong>免邮</strong><b>会员包邮券</b><p>黑金会员每月自动发放。</p></div>
        </div>
    </section>

    <section id="category" class="section">
        <div class="section-head">
            <div>
                <h2 class="section-title">商品分类</h2>
                <div class="section-sub">点击分类进入对应商品列表</div>
            </div>
            <a class="btn btn-ghost" href="<%=request.getContextPath()%>/productList?cid=0">全部商品</a>
        </div>

        <div class="cats">
            <a class="cat active" href="<%=request.getContextPath()%>/productList?cid=0">全部</a>
            <c:forEach items="${categoryList}" var="cat">
                <a class="cat" href="<%=request.getContextPath()%>/productList?cid=${cat.categoryId}">
                        ${cat.categoryName}
                </a>
            </c:forEach>
        </div>
    </section>

    <section class="section">
        <div class="section-head">
            <div>
                <h2 class="section-title">品牌精选</h2>
                <div class="section-sub">品牌墙让首页更像真实商业产品。</div>
            </div>
        </div>
        <div class="brand-wall">
            <div class="brand-tile">AURA</div>
            <div class="brand-tile">NOVA</div>
            <div class="brand-tile">MUSE</div>
            <div class="brand-tile">ECHO</div>
            <div class="brand-tile">KIN</div>
            <div class="brand-tile">LUXE</div>
        </div>
    </section>

    <section id="hot" class="section">
        <div class="section-head">
            <div>
                <h2 class="section-title">今日精选</h2>
                <div class="section-sub">用真实商品图片撑起第一眼观感，搜索框可即时过滤这些推荐项。</div>
            </div>
        </div>

        <div class="grid" id="productGrid">
            <article class="card" data-search-card data-title="旗舰智能手机 影像 高刷">
                <img class="card-img" src="https://images.unsplash.com/photo-1598327105666-5b89351aff97?auto=format&fit=crop&w=1200&q=88" alt="旗舰智能手机">
                <div class="card-body">
                    <div class="card-kicker">DIGITAL</div>
                    <div class="card-title">旗舰智能手机</div>
                    <div class="card-desc">高刷屏幕、长续航、影像升级，适合首页展示科技感。</div>
                    <div class="card-foot">
                        <div class="price">￥3999</div>
                        <a class="btn btn-primary" href="<%=request.getContextPath()%>/productList?cid=0">查看</a>
                    </div>
                </div>
            </article>

            <article class="card" data-search-card data-title="主动降噪耳机 音乐 通勤">
                <img class="card-img" src="https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=1200&q=80" alt="主动降噪耳机">
                <div class="card-body">
                    <div class="card-kicker">AUDIO</div>
                    <div class="card-title">主动降噪耳机</div>
                    <div class="card-desc">通勤、学习、运动多场景适配，强化商城功能丰富度。</div>
                    <div class="card-foot">
                        <div class="price">￥699</div>
                        <a class="btn btn-primary" href="<%=request.getContextPath()%>/productList?cid=0">查看</a>
                    </div>
                </div>
            </article>

            <article class="card" data-search-card data-title="冬季保暖外套 穿搭 服饰">
                <img class="card-img" src="https://images.unsplash.com/photo-1520975916090-3105956dac38?auto=format&fit=crop&w=1200&q=80" alt="冬季保暖外套">
                <div class="card-body">
                    <div class="card-kicker">STYLE</div>
                    <div class="card-title">冬季保暖外套</div>
                    <div class="card-desc">用服饰类目丰富页面层次，呈现更完整的电商气质。</div>
                    <div class="card-foot">
                        <div class="price">￥459</div>
                        <a class="btn btn-primary" href="<%=request.getContextPath()%>/productList?cid=0">查看</a>
                    </div>
                </div>
            </article>

            <article class="card" data-search-card data-title="香氛加湿器 居家 氛围">
                <img class="card-img" src="https://images.unsplash.com/photo-1556228578-8c89e6adf883?auto=format&fit=crop&w=1200&q=80" alt="香氛加湿器">
                <div class="card-body">
                    <div class="card-kicker">HOME</div>
                    <div class="card-title">香氛加湿器</div>
                    <div class="card-desc">居家场景图片更有质感，适合作为页面视觉补充。</div>
                    <div class="card-foot">
                        <div class="price">￥229</div>
                        <a class="btn btn-primary" href="<%=request.getContextPath()%>/productList?cid=0">查看</a>
                    </div>
                </div>
            </article>
            <article class="card" data-search-card data-title="智能手表 运动 健康">
                <img class="card-img" src="https://images.unsplash.com/photo-1546868871-7041f2a55e12?auto=format&fit=crop&w=1200&q=88" alt="智能手表">
                <div class="card-body">
                    <div class="card-kicker">WEARABLE</div>
                    <div class="card-title">智能健康手表</div>
                    <div class="card-desc">运动记录、心率监测、消息提醒，适合数码类扩充。</div>
                    <div class="card-foot">
                        <div class="price">￥1299</div>
                        <a class="btn btn-primary" href="<%=request.getContextPath()%>/productList?cid=0">查看</a>
                    </div>
                </div>
            </article>
            <article class="card" data-search-card data-title="美妆护肤 套装 礼盒">
                <img class="card-img" src="https://images.unsplash.com/photo-1596462502278-27bfdc403348?auto=format&fit=crop&w=1200&q=88" alt="美妆护肤礼盒">
                <div class="card-body">
                    <div class="card-kicker">BEAUTY</div>
                    <div class="card-title">高光护肤礼盒</div>
                    <div class="card-desc">补足美妆品类，让商城看起来更丰富。</div>
                    <div class="card-foot">
                        <div class="price">￥369</div>
                        <a class="btn btn-primary" href="<%=request.getContextPath()%>/productList?cid=0">查看</a>
                    </div>
                </div>
            </article>
            <article class="card" data-search-card data-title="咖啡机 居家 小家电">
                <img class="card-img" src="https://images.unsplash.com/photo-1517668808822-9ebb02f2a0e6?auto=format&fit=crop&w=1200&q=88" alt="咖啡机">
                <div class="card-body">
                    <div class="card-kicker">APPLIANCE</div>
                    <div class="card-title">胶囊咖啡机</div>
                    <div class="card-desc">厨房小家电增强生活方式氛围。</div>
                    <div class="card-foot">
                        <div class="price">￥799</div>
                        <a class="btn btn-primary" href="<%=request.getContextPath()%>/productList?cid=0">查看</a>
                    </div>
                </div>
            </article>
            <article class="card" data-search-card data-title="旅行箱 出行 潮流">
                <img class="card-img" src="https://images.unsplash.com/photo-1553531889-e6cf4d692b1b?auto=format&fit=crop&w=1200&q=88" alt="旅行箱">
                <div class="card-body">
                    <div class="card-kicker">TRAVEL</div>
                    <div class="card-title">轻量旅行箱</div>
                    <div class="card-desc">出行场景商品让首页更像综合商城。</div>
                    <div class="card-foot">
                        <div class="price">￥499</div>
                        <a class="btn btn-primary" href="<%=request.getContextPath()%>/productList?cid=0">查看</a>
                    </div>
                </div>
            </article>
        </div>
    </section>

    <footer class="footer">
        <div>
            <a href="<%=request.getContextPath()%>/category">首页</a>
            <a href="<%=request.getContextPath()%>/cartList">购物车</a>
            <a href="<%=request.getContextPath()%>/orderList">我的订单</a>
            <a href="<%=request.getContextPath()%>/member">会员中心</a>
        </div>
        <div style="margin-top:8px;">© 2026 MALL+ Java Web Shopping System</div>
    </footer>
</main>

<script src="<%=request.getContextPath()%>/static/js/home.js"></script>
</body>
</html>
