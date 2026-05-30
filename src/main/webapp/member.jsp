<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>会员中心 - MALL+</title>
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
            <a href="<%=request.getContextPath()%>/productList?cid=0">商品</a>
            <a class="active" href="<%=request.getContextPath()%>/member">会员</a>
            <a href="<%=request.getContextPath()%>/cartList">购物车</a>
            <a href="<%=request.getContextPath()%>/orderList">订单</a>
        </nav>
        <div class="top-actions">
            <a class="btn btn-primary" href="<%=request.getContextPath()%>/productList?cid=0">去购物</a>
        </div>
    </div>
</header>

<main class="container page-shell">
    <section class="member-band member-hero">
        <div>
            <span class="eyebrow">VIP CENTER</span>
            <h2>${memberName}，欢迎来到会员中心</h2>
            <p style="color:rgba(255,255,255,.78);line-height:1.8;">这里集中展示会员等级、成长值、积分、优惠券、专属权益和近期任务，让商城从“商品展示”升级为“用户运营系统”。</p>
            <div class="progress" style="margin-top:18px;"><span style="width:${growthValue}%;"></span></div>
            <div style="margin-top:8px;color:rgba(255,255,255,.72);font-size:13px;">距离下一等级还差 ${100 - growthValue}% 成长值</div>
        </div>
        <div class="member-card">
            <div class="member-level">${memberLevel}</div>
            <p style="color:rgba(255,255,255,.78);line-height:1.8;">专享价、生日礼、积分兑换、免邮券、优先客服。</p>
            <a class="btn btn-accent" href="#coupons">领取权益</a>
        </div>
    </section>

    <section class="section stat-grid">
        <div class="stat-card"><span class="muted">可用积分</span><strong>${memberPoints}</strong><div class="muted">购物可抵扣现金</div></div>
        <div class="stat-card"><span class="muted">待使用优惠券</span><strong>3</strong><div class="muted">满减、包邮、品类券</div></div>
        <div class="stat-card"><span class="muted">本月节省</span><strong>￥126</strong><div class="muted">会员折扣累计</div></div>
        <div class="stat-card"><span class="muted">专属服务</span><strong>24h</strong><div class="muted">客服优先响应</div></div>
    </section>

    <section id="coupons" class="section">
        <div class="section-head">
            <div>
                <h2 class="section-title">会员专属券包</h2>
                <div class="section-sub">用于展示促销、积分和会员权益模块。</div>
            </div>
        </div>
        <div class="coupon-row">
            <div class="coupon"><strong>￥50</strong><b>黑金生日礼</b><p>生日月消费满 299 可用。</p></div>
            <div class="coupon"><strong>￥80</strong><b>数码升级券</b><p>手机、耳机、手表等数码商品可用。</p></div>
            <div class="coupon"><strong>免邮</strong><b>会员包邮券</b><p>每月自动发放 2 张。</p></div>
        </div>
    </section>

    <section class="section">
        <div class="section-head">
            <div>
                <h2 class="section-title">成长任务</h2>
                <div class="section-sub">增加“功能丰富”的感受，答辩时也更好讲。</div>
            </div>
        </div>
        <div class="feature-strip">
            <div class="feature"><b>完善资料</b><span>奖励 100 积分，提升会员画像完整度。</span></div>
            <div class="feature"><b>完成首单</b><span>奖励 300 积分和一张满减券。</span></div>
            <div class="feature"><b>加入购物车</b><span>收藏心仪商品，提升复购转化。</span></div>
            <div class="feature"><b>查看订单</b><span>形成从购买到履约的闭环体验。</span></div>
        </div>
    </section>
</main>
</body>
</html>
