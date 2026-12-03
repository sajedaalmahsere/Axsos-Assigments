package com.axsos.onetomany.repositories;

import java.util.List;

import org.springframework.data.repository.CrudRepository;

import com.axsos.onetomany.models.Category;

public interface CategoryRepository extends CrudRepository<Category,Long> {
	
	 List <Category> findAll();
}
