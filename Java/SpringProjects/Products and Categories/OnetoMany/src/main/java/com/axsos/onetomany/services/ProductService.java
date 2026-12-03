package com.axsos.onetomany.services;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.axsos.onetomany.models.Category;
import com.axsos.onetomany.models.Product;
import com.axsos.onetomany.repositories.CategoryRepository;
import com.axsos.onetomany.repositories.ProductRepository;

@Service
public class ProductService {
	
	private final ProductRepository productrepository;
	private final CategoryRepository categoryrepository;
	
	public ProductService(ProductRepository productrepository, CategoryRepository categoryrepository) {
		this.productrepository = productrepository;
		this.categoryrepository = categoryrepository;
	}
	
	public Product findProduct(Long id) {
		Optional <Product> optionalProduct = productrepository.findById(id);
		if (optionalProduct.isPresent()) {
			return optionalProduct.get();
		}
		else {
			return null;
		}
	}
	
	public List <Product> allProducts(){
		return productrepository.findAll();
	}
	
	public Product creatProduct(Product product) {
		return productrepository.save(product);
	}
	
	public Product addProducttoCategory(Long productid, Long categoryid) {
		Product product =  productrepository.findById(productid).orElse(null);
		Category category =  categoryrepository.findById(categoryid).orElse(null);
		
		if (product == null || category == null ) {
			return null;
		}
		else {
			product.getCategories().add(category);
			productrepository.save(product);
			return product;
		}
	}
	
	public List<Category> getAvailableCategories(
	        Product product, List<Category> allCategories) {

	    List<Category> availableCategories = new ArrayList<>();

	    for (Category category : allCategories) {
	        boolean alreadyAssigned = false;

	        for (Category assigned : product.getCategories()) {
	            if (category.getId().equals(assigned.getId())) {
	                alreadyAssigned = true;
	                break;
	            }
	        }

	        if (!alreadyAssigned) {
	            availableCategories.add(category);
	        }
	    }

	    return availableCategories;
	}
	
	public List<Product> getAvailableProducts(
			//so we can check which products are already assigned.
			//so we can compare against every product in the database.
	        Category category, List<Product> allProducts) {

	    List<Product> availableProducts = new ArrayList<>();

	    for (Product product : allProducts) {

	        boolean alreadyAssigned = false;

	        for (Product assigned : category.getProducts()) {
	            if (product.getId().equals(assigned.getId())) {
	                alreadyAssigned = true;
	                break;
	            }
	        }

	        if (!alreadyAssigned) {
	            availableProducts.add(product);
	        }
	    }

	    return availableProducts;
	}
	
	
	
}
