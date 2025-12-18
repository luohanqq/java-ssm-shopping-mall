package dao;

import entity.Product;
import util.DBUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class ProductDao {

    /**
     * @param cid  分类id，0 表示全部
     * @param sort asc/desc/null，按价格排序
     */
    public List<Product> findByCategory(int cid, String sort) {
        List<Product> list = new ArrayList<>();

        // sort 白名单
        String order = "ASC";
        if ("desc".equalsIgnoreCase(sort)) order = "DESC";
        if ("asc".equalsIgnoreCase(sort)) order = "ASC";

        String sql =
                "SELECT p.product_id, p.category_id, p.product_name, p.price, p.stock, p.image_path, " +
                        "       c.category_name " +
                        "FROM product p " +
                        "JOIN category c ON p.category_id = c.category_id " +
                        "WHERE (? = 0 OR p.category_id = ?) " +
                        "ORDER BY p.price " + order;

        try (Connection conn = DBUtil.getConnection();   // 如果你不是 getConnection，请改成你自己的
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, cid);
            ps.setInt(2, cid);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Product p = new Product();
                    p.setProductId(rs.getInt("product_id"));
                    p.setCategoryId(rs.getInt("category_id"));
                    p.setProductName(rs.getString("product_name"));
                    p.setPrice(rs.getBigDecimal("price"));
                    p.setStock(rs.getInt("stock"));
                    p.setImagePath(rs.getString("image_path"));
                    p.setCategoryName(rs.getString("category_name"));
                    list.add(p);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    public Product findById(int pid) {
        Product p = null;
        String sql =
                "SELECT p.product_id, p.category_id, p.product_name, p.price, p.stock, p.image_path, " +
                        "       c.category_name " +
                        "FROM product p " +
                        "JOIN category c ON p.category_id = c.category_id " +
                        "WHERE p.product_id = ?";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, pid);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    p = new Product();
                    p.setProductId(rs.getInt("product_id"));
                    p.setCategoryId(rs.getInt("category_id"));
                    p.setProductName(rs.getString("product_name"));
                    p.setPrice(rs.getBigDecimal("price"));
                    p.setStock(rs.getInt("stock"));
                    p.setImagePath(rs.getString("image_path"));
                    p.setCategoryName(rs.getString("category_name"));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return p;
    }

}
