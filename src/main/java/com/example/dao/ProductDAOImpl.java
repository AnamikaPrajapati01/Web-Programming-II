package com.example.dao;

import java.sql.PreparedStatement;
import java.sql.Statement;
import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import com.example.dto.ProductDTO;

@Repository
public class ProductDAOImpl implements ProductDAO {

    private static final Logger logger = LoggerFactory.getLogger(ProductDAOImpl.class);

    private final JdbcTemplate jdbcTemplate;

    private final RowMapper<ProductDTO> rowMapper = (rs, rowNum) -> new ProductDTO(
            rs.getLong("id"),
            rs.getString("name"),
            rs.getString("description"),
            rs.getBigDecimal("price"),
            rs.getString("image_url")
    );

    public ProductDAOImpl(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
        initTable();
    }

    private void initTable() {
        try {
            jdbcTemplate.execute(
                "CREATE TABLE IF NOT EXISTS products (" +
                "id          BIGINT AUTO_INCREMENT PRIMARY KEY, " +
                "name        VARCHAR(255) NOT NULL, " +
                "description TEXT NOT NULL, " +
                "price       DECIMAL(10, 2) NOT NULL, " +
                "image_url   VARCHAR(500) NOT NULL" +
                ")"
            );
            logger.info("Products table initialized successfully");
        } catch (Exception e) {
            logger.error("Failed to initialize products table: {}", e.getMessage(), e);
            throw e;
        }
    }

    @Override
    public ProductDTO save(ProductDTO product) {
        String sql = "INSERT INTO products (name, description, price, image_url) VALUES (?, ?, ?, ?)";
        try {
            KeyHolder keyHolder = new GeneratedKeyHolder();
            jdbcTemplate.update(connection -> {
                PreparedStatement ps = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
                ps.setString(1, product.getName());
                ps.setString(2, product.getDescription());
                ps.setBigDecimal(3, product.getPrice());
                ps.setString(4, product.getImageUrl());
                return ps;
            }, keyHolder);

            Long generatedId = keyHolder.getKey().longValue();
            product.setId(generatedId);
            return product;
        } catch (Exception e) {
            logger.error("Database error while saving product: {}", e.getMessage(), e);
            throw e;
        }
    }

    @Override
    public List<ProductDTO> findAll() {
        try {
            return jdbcTemplate.query("SELECT * FROM products", rowMapper);
        } catch (Exception e) {
            logger.error("Database error while fetching all products: {}", e.getMessage(), e);
            throw e;
        }
    }

    @Override
    public ProductDTO findById(Long id) {
        try {
            List<ProductDTO> results = jdbcTemplate.query("SELECT * FROM products WHERE id = ?", rowMapper, id);
            return results.isEmpty() ? null : results.get(0);
        } catch (Exception e) {
            logger.error("Database error while fetching product with id {}: {}", id, e.getMessage(), e);
            throw e;
        }
    }

    @Override
    public ProductDTO update(Long id, ProductDTO product) {
        try {
            int rows = jdbcTemplate.update(
                "UPDATE products SET name = ?, description = ?, price = ?, image_url = ? WHERE id = ?",
                product.getName(), product.getDescription(), product.getPrice(), product.getImageUrl(), id
            );
            if (rows == 0) return null;
            product.setId(id);
            return product;
        } catch (Exception e) {
            logger.error("Database error while updating product with id {}: {}", id, e.getMessage(), e);
            throw e;
        }
    }

    @Override
    public boolean delete(Long id) {
        try {
            int rows = jdbcTemplate.update("DELETE FROM products WHERE id = ?", id);
            return rows > 0;
        } catch (Exception e) {
            logger.error("Database error while deleting product with id {}: {}", id, e.getMessage(), e);
            throw e;
        }
    }
}
