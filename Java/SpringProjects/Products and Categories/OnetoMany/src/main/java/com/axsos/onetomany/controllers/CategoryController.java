package com.axsos.onetomany.controllers;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;

import com.axsos.onetomany.models.Category;
import com.axsos.onetomany.models.Product;
import com.axsos.onetomany.services.CategoryService;
import com.axsos.onetomany.services.ProductService;

import jakarta.validation.Valid;

@Controller
public class CategoryController {
	
	private final CategoryService categoryservice;
	private final ProductService productservice;
	
	public CategoryController( CategoryService categoryservice,ProductService productservice) {
		this.categoryservice =  categoryservice;
		this.productservice = productservice;
	}
	
	@GetMapping("/newcategory")
	public String newCategory(@ModelAttribute("category") Category category) {
		return "newCategory.jsp";
	}
	
	@PostMapping("/newcategory")
	public String createCategory(@Valid @ModelAttribute("category") Category category, 
			Model model, 
			BindingResult result) {
		if (result.hasErrors()) {
			return "newCategory.jsp";
		}
		else {
			model.addAttribute("category", new Category());
			categoryservice.createCategory(category);
			return "redirect:/";
		}
	}
	
	@GetMapping("/categories/{id}")
	public String showCategory(@PathVariable("id") Long id, Model model) {
		Category category = categoryservice.findCategory(id);
		List<Product> allProducts = productservice.allProducts();
		List<Product> availableProducts =
		        productservice.getAvailableProducts(category, allProducts);
		model.addAttribute("products", availableProducts);
	    model.addAttribute("category", category);

	    return "showCategory.jsp";
	}
	
	
}
