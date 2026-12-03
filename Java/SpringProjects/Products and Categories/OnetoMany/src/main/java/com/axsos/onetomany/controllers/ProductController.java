package com.axsos.onetomany.controllers;

import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.axsos.onetomany.models.Category;
import com.axsos.onetomany.models.Product;
import com.axsos.onetomany.services.CategoryService;
import com.axsos.onetomany.services.ProductService;

import jakarta.validation.Valid;

@Controller
public class ProductController {
	private final ProductService productservice;
	private final CategoryService categoryservice;
	
	public ProductController( ProductService productservice, CategoryService categoryservice) {
		this.productservice =  productservice;
		this.categoryservice = categoryservice;
	}
	
	@GetMapping("/newproduct")
	public String newProduct(@ModelAttribute("product") Product product) {
		return "newProduct.jsp";
	}
	
	@PostMapping("/newproduct")
	public String createProduct(@Valid @ModelAttribute("product") Product product, 
			Model model, 
			BindingResult result) {
		if (result.hasErrors()) {
			return "newProduct.jsp";
		}
		else {
			model.addAttribute("product", new Product());
			productservice.creatProduct(product);
			return "redirect:/";
		}
	}
	
	@GetMapping("/products/{id}")
	public String show(@PathVariable("id") Long id, Model model) {
	    Product product = productservice.findProduct(id);
	    List<Category> allCategories = categoryservice.allCategories();
	    List<Category> availableCategories =
	            productservice.getAvailableCategories(product, allCategories);
	    model.addAttribute("product", product);
	    model.addAttribute("categories", availableCategories);
	    return "show.jsp";
	}
	
	@PostMapping("/products/{productid}")
	public String addCategory(@PathVariable ("productid") Long productid, 
							Model model , 
							@RequestParam ("categoryid") Long categoryid
							) {
		Product product =  productservice.addProducttoCategory(productid, categoryid);
		model.addAttribute("product",product);
		model.addAttribute("category",categoryservice.allCategories());
		return "redirect:/products/{productid}";
	}
	
}
