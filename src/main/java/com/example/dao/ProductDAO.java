package com.example.dao;

import java.util.List;
import com.example.dto.ProductDTO;

public interface ProductDAO {
    ProductDTO save(ProductDTO product);
    List<ProductDTO> findAll();
    ProductDTO findById(Long id);
    ProductDTO update(Long id, ProductDTO product);
    boolean delete(Long id);
}
