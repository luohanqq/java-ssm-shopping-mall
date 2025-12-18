<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>商品详情</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/static/css/home.css" />
    <style>
        .pd-wrap{max-width:1100px;margin:20px auto;}
        .pd-card{background:#fff;border-radius:18px;box-shadow:0 8px 24px rgba(0,0,0,.06);overflow:hidden;}
        .pd-main{display:grid;grid-template-columns:420px 1fr;gap:18px;padding:18px;}
        .pd-img{width:100%;height:360px;object-fit:cover;background:#f3f4f6;border-radius:14px;}
        .pd-title{font-size:22px;font-weight:800;margin:0 0 8px;}
        .pd-sub{color:#6b7280;font-size:13px;margin-bottom:14px;}
        .pd-price{font-size:22px;font-weight:900;margin:10px 0;}
        .pd-row{margin:12px 0;}
        .chips{display:flex;gap:10px;flex-wrap:wrap;}
        .chip{padding:8px 12px;border-radius:999px;background:#f3f4f6;cursor:pointer;user-select:none;}
        .chip.active{background:#111827;color:#fff;}
        .qty{display:flex;align-items:center;gap:10px;}
        .qty button{width:36px;height:36px;border-radius:12px;border:0;background:#111827;color:#fff;cursor:pointer;}
        .qty input{width:70px;height:36px;border-radius:12px;border:1px solid #e5e7eb;text-align:center;}
        .pd-actions{display:flex;gap:12px;margin-top:18px;}
        .pd-actions a, .pd-actions button{padding:10px 14px;border-radius:14px;border:0;cursor:pointer;}
        .btn-dark{background:#111827;color:#fff;}
        .btn-light{background:#f3f4f6;}
        @media (max-width:900px){.pd-main{grid-template-columns:1fr;}}
    </style>
</head>

<body>

<div class="pd-wrap">
    <div style="margin-bottom:12px;">
        <a href="<%=request.getContextPath()%>/productList?cid=${product.categoryId}" style="color:#111827;">← 返回列表</a>
    </div>

    <div class="pd-card">
        <div class="pd-main">
            <div>
                <img class="pd-img" src="<%=request.getContextPath()%>${product.imagePath}" alt="${product.productName}">
            </div>

            <div>
                <h1 class="pd-title">${product.productName}</h1>
                <div class="pd-sub">分类：${product.categoryName} ｜ 库存：<b id="stockText">${product.stock}</b></div>

                <div class="pd-price">￥${product.price}</div>

                <!-- 规格切换：前端模拟（颜色/尺寸） -->
                <div class="pd-row">
                    <div style="font-weight:700;margin-bottom:8px;">颜色</div>
                    <div class="chips" id="colorChips">
                        <span class="chip active" data-value="黑色">黑色</span>
                        <span class="chip" data-value="白色">白色</span>
                        <span class="chip" data-value="蓝色">蓝色</span>
                    </div>
                </div>

                <div class="pd-row">
                    <div style="font-weight:700;margin-bottom:8px;">尺寸</div>
                    <div class="chips" id="sizeChips">
                        <span class="chip active" data-value="S">S</span>
                        <span class="chip" data-value="M">M</span>
                        <span class="chip" data-value="L">L</span>
                    </div>
                </div>

                <!-- 数量控制：不超过库存 -->
                <div class="pd-row">
                    <div style="font-weight:700;margin-bottom:8px;">购买数量</div>
                    <div class="qty">
                        <button type="button" onclick="dec()">-</button>
                        <input id="qty" name="qty" value="1" />
                        <button type="button" onclick="inc()">+</button>
                        <span style="color:#6b7280;font-size:13px;">最大不超过库存</span>
                    </div>
                    <div id="tip" style="color:#ef4444;font-size:12px;margin-top:6px;"></div>
                </div>

                <!-- 加入购物车：先把表单搭好，下一步4.3 CartServlet 接 -->
                <form action="<%=request.getContextPath()%>/cart" method="post" style="margin-top:6px;">
                    <input type="hidden" name="action" value="add"/>
                    <input type="hidden" name="pid" value="${product.productId}"/>

                    <input type="hidden" id="colorVal" name="color" value="黑色"/>
                    <input type="hidden" id="sizeVal" name="size" value="S"/>

                    <input type="hidden" id="qtyVal" name="qty" value="1"/>

                    <div class="pd-actions">
                        <button type="submit" class="btn-dark">加入购物车</button>
                        <a class="btn-light" href="<%=request.getContextPath()%>/productList?cid=${product.categoryId}">继续逛</a>
                    </div>
                </form>

                <div style="color:#6b7280;font-size:12px;margin-top:10px;">
                    说明：规格切换采用 JavaScript 前端交互实现；数量限制不超过库存。
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    const maxStock = ${product.stock};

    function syncQtyHidden(){
        const v = document.getElementById('qty').value;
        document.getElementById('qtyVal').value = v;
    }

    function inc(){
        const ipt = document.getElementById('qty');
        let v = parseInt(ipt.value || '1');
        if (isNaN(v) || v < 1) v = 1;

        if (v >= maxStock) {
            document.getElementById('tip').innerText = '数量不能超过库存(' + maxStock + ')';
            ipt.value = maxStock;
        } else {
            document.getElementById('tip').innerText = '';
            ipt.value = v + 1;
        }
        syncQtyHidden();
    }

    function dec(){
        const ipt = document.getElementById('qty');
        let v = parseInt(ipt.value || '1');
        if (isNaN(v) || v < 1) v = 1;

        if (v <= 1) {
            ipt.value = 1;
        } else {
            ipt.value = v - 1;
        }
        document.getElementById('tip').innerText = '';
        syncQtyHidden();
    }

    // 允许用户手输，也要限制范围
    document.getElementById('qty').addEventListener('input', function(){
        let v = parseInt(this.value || '1');
        if (isNaN(v) || v < 1) v = 1;
        if (v > maxStock) v = maxStock;
        this.value = v;
        document.getElementById('tip').innerText = '';
        syncQtyHidden();
    });

    // 规格切换：chips 点击切换 active + 更新隐藏域
    function bindChips(containerId, hiddenId){
        const box = document.getElementById(containerId);
        const hidden = document.getElementById(hiddenId);
        box.addEventListener('click', (e)=>{
            const t = e.target;
            if(!t.classList.contains('chip')) return;

            [...box.querySelectorAll('.chip')].forEach(x=>x.classList.remove('active'));
            t.classList.add('active');
            hidden.value = t.getAttribute('data-value');
        });
    }
    bindChips('colorChips', 'colorVal');
    bindChips('sizeChips', 'sizeVal');

    // 初始化
    syncQtyHidden();
</script>

</body>
</html>
