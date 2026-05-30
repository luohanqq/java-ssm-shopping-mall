# 与 Codex 的对话参考

你可以把下面这段作为“我是如何让 AI 辅助完成项目优化”的说明材料。

用户：你现在是一位顶级资深前端 UI/UX 设计师。我的本地 Java Web 项目已经能在 Tomcat 上运行，但页面很丑、商品少、功能像草稿。请直接修改项目文件，不大改技术栈，让它变成现代化、功能丰富的商城。

Codex：我会先读取项目结构，确认 JSP、Servlet、web.xml、DAO 和数据库字段，然后在不破坏 Tomcat 部署的前提下改造页面和必要后端。

用户：除了视觉，还要增加会员、优惠券、更多商品、高清插图。如果需要数据库数据，就给我 Navicat 可执行 SQL。

Codex：我将新增会员中心 Servlet/JSP，补充首页活动会场、会员权益、优惠券、品牌墙、商品列表购物助手、详情页评价和服务流程；同时提供 `database_demo_seed.sql`，用于插入更多分类和高清商品图。

用户：运行 Tomcat 能打开就行。

Codex：我会修正 `web.xml` 显式路由映射，确保 `/category`、`/productList`、`/productDetail`、`/cartList`、`/orderList`、`/member` 等路径都能稳定访问，并用 Maven 打包验证。
