package com.example.service;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import com.example.dao.ProductDAO;
import com.example.dto.ProductDTO;
import com.example.model.Product;

@Service
public class ProductService {

    private static final Logger logger = LoggerFactory.getLogger(ProductService.class);

    private final ProductDAO productDAO;

    public ProductService(ProductDAO productDAO) {
        this.productDAO = productDAO;
    }

    public Product addProduct(String name, String description, BigDecimal price, String imageUrl) {
        logger.info("Adding new product: name={}", name);
        ProductDTO dto = new ProductDTO(name, description, price, imageUrl);
        ProductDTO saved = productDAO.save(dto);
        logger.info("Product added successfully with id: {}", saved.getId());
        return toProduct(saved);
    }

    public List<Product> getAllProducts() {
        List<ProductDTO> dtos = productDAO.findAll();
        List<Product> products = new ArrayList<>();
        for (ProductDTO dto : dtos) {
            products.add(toProduct(dto));
        }
        return products;
    }

    public Product getProductById(Long id) {
        ProductDTO dto = productDAO.findById(id);
        if (dto == null) {
            return null;
        }
        return toProduct(dto);
    }

    public Product updateProduct(Long id, Product updated) {
        ProductDTO dto = new ProductDTO(
            updated.getName(), updated.getDescription(),
            updated.getPrice(), updated.getImageUrl()
        );
        ProductDTO result = productDAO.update(id, dto);
        if (result == null) {
            return null;
        }
        return toProduct(result);
    }

    public boolean deleteProduct(Long id) {
        return productDAO.delete(id);
    }

    private Product toProduct(ProductDTO dto) {
        Product p = new Product(dto.getName(), dto.getDescription(), dto.getPrice(), dto.getImageUrl());
        p.setId(dto.getId());
        return p;
    }
}
