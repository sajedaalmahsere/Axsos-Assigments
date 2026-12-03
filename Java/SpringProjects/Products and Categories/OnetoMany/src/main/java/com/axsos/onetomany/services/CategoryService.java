package com.axsos.onetomany.services;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.axsos.onetomany.models.Category;
import com.axsos.onetomany.models.Product;
import com.axsos.onetomany.repositories.CategoryRepository;


@Service
public class CategoryService {
	
	private final CategoryRepository categoryrepository;
	
	public CategoryService(CategoryRepository categoryrepository) {
		this.categoryrepository = categoryrepository;
	}
	
	public List <Category> allCategories(){
		return categoryrepository.findAll();
	}
	
	public Category createCategory(Category category) {
		return categoryrepository.save(category);
	}
	
	public Category findCategory(Long id) {
		Optional <Category> optionalCategory = categoryrepository.findById(id);
		if (optionalCategory.isPresent()) {
			return optionalCategory.get();
		}
		else {
			return null;
		}
	}
	
}
