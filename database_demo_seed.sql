-- MALL+ 展示数据增强脚本
-- 使用方式：在 Navicat 连接 webapp_db 后直接执行。
-- 说明：不改表结构，只补分类和商品。image_path 支持 https 高清图，项目 JSP 已兼容。

USE webapp_db;

INSERT INTO category (category_id, category_name, icon_path) VALUES
(1, '数码科技', ''),
(2, '潮流服饰', ''),
(3, '美妆护肤', ''),
(4, '居家生活', ''),
(5, '运动户外', ''),
(6, '旅行出行', ''),
(7, '品质食品', '')
ON DUPLICATE KEY UPDATE
category_name = VALUES(category_name),
icon_path = VALUES(icon_path);

INSERT INTO product (product_id, category_id, product_name, price, stock, image_path) VALUES
(101, 1, 'AURA X1 旗舰影像手机', 3999.00, 88, 'https://images.unsplash.com/photo-1598327105666-5b89351aff97?auto=format&fit=crop&w=1200&q=88'),
(102, 1, 'ECHO Pro 主动降噪耳机', 699.00, 160, 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=1200&q=88'),
(103, 1, 'NOVA Watch 智能健康手表', 1299.00, 96, 'https://images.unsplash.com/photo-1546868871-7041f2a55e12?auto=format&fit=crop&w=1200&q=88'),
(104, 1, '轻薄高性能笔记本电脑', 5899.00, 45, 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=1200&q=88'),
(105, 1, '便携蓝牙音箱', 329.00, 210, 'https://images.unsplash.com/photo-1608043152269-423dbba4e7e1?auto=format&fit=crop&w=1200&q=88'),

(201, 2, '城市机能风夹克', 459.00, 120, 'https://images.unsplash.com/photo-1520975916090-3105956dac38?auto=format&fit=crop&w=1200&q=88'),
(202, 2, '复古低帮运动鞋', 399.00, 180, 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=1200&q=88'),
(203, 2, '轻奢通勤托特包', 699.00, 72, 'https://images.unsplash.com/photo-1584917865442-de89df76afd3?auto=format&fit=crop&w=1200&q=88'),
(204, 2, '春夏基础款衬衫', 199.00, 240, 'https://images.unsplash.com/photo-1603252109303-2751441dd157?auto=format&fit=crop&w=1200&q=88'),
(205, 2, '高街廓形卫衣', 259.00, 166, 'https://images.unsplash.com/photo-1578587018452-892bacefd3f2?auto=format&fit=crop&w=1200&q=88'),

(301, 3, '高光保湿护肤礼盒', 369.00, 130, 'https://images.unsplash.com/photo-1596462502278-27bfdc403348?auto=format&fit=crop&w=1200&q=88'),
(302, 3, '轻雾持妆粉底液', 189.00, 150, 'https://images.unsplash.com/photo-1522335789203-aabd1fc54bc9?auto=format&fit=crop&w=1200&q=88'),
(303, 3, '香氛身体护理套装', 239.00, 112, 'https://images.unsplash.com/photo-1608248597279-f99d160bfcbc?auto=format&fit=crop&w=1200&q=88'),

(401, 4, '香氛静音加湿器', 229.00, 140, 'https://images.unsplash.com/photo-1556228578-8c89e6adf883?auto=format&fit=crop&w=1200&q=88'),
(402, 4, '胶囊咖啡机', 799.00, 84, 'https://images.unsplash.com/photo-1517668808822-9ebb02f2a0e6?auto=format&fit=crop&w=1200&q=88'),
(403, 4, '北欧陶瓷餐具套装', 299.00, 116, 'https://images.unsplash.com/photo-1523413651479-597eb2da0ad6?auto=format&fit=crop&w=1200&q=88'),
(404, 4, '智能空气炸锅', 399.00, 78, 'https://images.unsplash.com/photo-1585515320310-259814833e62?auto=format&fit=crop&w=1200&q=88'),

(501, 5, '轻量跑步训练鞋', 469.00, 138, 'https://images.unsplash.com/photo-1460353581641-37baddab0fa2?auto=format&fit=crop&w=1200&q=88'),
(502, 5, '专业瑜伽垫', 159.00, 210, 'https://images.unsplash.com/photo-1592432678016-e910b452f9a2?auto=format&fit=crop&w=1200&q=88'),
(503, 5, '户外保温水杯', 129.00, 260, 'https://images.unsplash.com/photo-1602143407151-7111542de6e8?auto=format&fit=crop&w=1200&q=88'),

(601, 6, '轻量万向轮旅行箱', 499.00, 98, 'https://images.unsplash.com/photo-1553531889-e6cf4d692b1b?auto=format&fit=crop&w=1200&q=88'),
(602, 6, '防泼水通勤双肩包', 269.00, 132, 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?auto=format&fit=crop&w=1200&q=88'),
(603, 6, '旅行收纳六件套', 89.00, 300, 'https://images.unsplash.com/photo-1502920917128-1aa500764cbd?auto=format&fit=crop&w=1200&q=88'),

(701, 7, '每日坚果礼盒', 99.00, 280, 'https://images.unsplash.com/photo-1606923829579-0cb981a83e2e?auto=format&fit=crop&w=1200&q=88'),
(702, 7, '精品挂耳咖啡组合', 129.00, 190, 'https://images.unsplash.com/photo-1447933601403-0c6688de566e?auto=format&fit=crop&w=1200&q=88'),
(703, 7, '低糖黑巧礼盒', 119.00, 168, 'https://images.unsplash.com/photo-1549007994-cb92caebd54b?auto=format&fit=crop&w=1200&q=88')
ON DUPLICATE KEY UPDATE
category_id = VALUES(category_id),
product_name = VALUES(product_name),
price = VALUES(price),
stock = VALUES(stock),
image_path = VALUES(image_path);
