package com.axsos.onetomany.controllers;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import com.axsos.onetomany.models.Category;
import com.axsos.onetomany.models.Product;
import com.axsos.onetomany.services.CategoryService;
import com.axsos.onetomany.services.ProductService;

@Controller
public class HomeController {
	
	private final ProductService productservice;
	private final CategoryService categoryservice;
	
	public HomeController(ProductService productservice, CategoryService categoryservice) {
		this.productservice =  productservice;
		this.categoryservice = categoryservice;
	}
	
	@GetMapping("/")
	public String home( Model model) {
		model.addAttribute("product", productservice.allProducts());
		model.addAttribute("category", categoryservice.allCategories());
		return "home.jsp";
	}
	


}
