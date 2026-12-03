package com.axsos.onetomany.repositories;

import java.util.List;

import org.springframework.data.repository.CrudRepository;

import com.axsos.onetomany.models.Product;

public interface ProductRepository extends CrudRepository<Product,Long> {
	
	 List <Product> findAll();
	
}
