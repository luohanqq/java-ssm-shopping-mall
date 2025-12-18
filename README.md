# Java SSM 商城系统

基于 Servlet + SSM（Spring / SpringMVC / MyBatis）的 Java Web 商城系统，包含购物车、订单管理、性能优化与静态化功能。

## 技术栈
- Java
- Servlet / JSP
- Spring / SpringMVC / MyBatis
- MySQL
- Druid
- Freemarker
- Tomcat

## 功能
- 用户登录 / 注册
- 商品分类与列表
- 商品详情
- 购物车管理
- 订单生成与订单列表
- 登录过滤
- MyBatis 二级缓存
- 商品列表静态化

## 运行环境
- JDK 8+
- Maven
- MySQL 5.7 / 8.0
- Tomcat 9

## 启动方式
1. 导入数据库 SQL
2. 修改 jdbc.properties
3. mvn clean package
4. 部署到 Tomcat
5. 访问 /category
