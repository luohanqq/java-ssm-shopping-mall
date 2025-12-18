<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8"/>
    <title>商品列表（静态页）</title>
    <style>
        body{font-family:Arial;background:#f5f6fa;}
        .wrap{max-width:1000px;margin:30px auto;}
        .grid{display:grid;grid-template-columns:repeat(4,1fr);gap:16px;}
        .card{background:#fff;border-radius:12px;padding:12px;
            box-shadow:0 6px 16px rgba(0,0,0,.08);}
        img{width:100%;height:160px;object-fit:cover;border-radius:10px;}
        .name{font-weight:700;margin:8px 0;}
        .price{color:#e11d48;font-weight:800;}
    </style>
</head>
<body>

<div class="wrap">
    <h2>🛍 商品列表（静态化页面）</h2>

    <div class="grid">
        <#list productList as p>
            <div class="card">
                <img src="${p.imagePath}" alt="${p.productName}">
                <div class="name">${p.productName}</div>
                <div class="price">￥${p.price}</div>
                <div>库存：${p.stock}</div>
            </div>
        </#list>
    </div>
</div>

</body>
</html>
