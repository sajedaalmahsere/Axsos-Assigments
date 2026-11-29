package com.axsos.burgertracker.controllers;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.axsos.burgertracker.models.Burger;
import com.axsos.burgertracker.services.BurgerService;

@Controller
public class BurgerController {
	
	private final BurgerService burgerservice;
	
	public BurgerController(BurgerService burgerservice) {
		this.burgerservice = burgerservice;
	}
	
	@GetMapping("/")
	public String burgers(Model model, @ModelAttribute("burger") Burger burger) {
		model.addAttribute("burgers",burgerservice.allBurgers() );
		return "burger.jsp";
	}
	
	@PostMapping("/addburger")
	public String addBurger(Model model, 
			@RequestParam (value="burgerName") String burgerName,
			@RequestParam (value="resturantName") String resturantName,
			@RequestParam (value="rating") int rating,
			@RequestParam (value="note") String note,
			@ModelAttribute("burger") Burger burger
			) {
		model.addAttribute("burgerName", burgerName);
		model.addAttribute("resturantName", resturantName);
		model.addAttribute("rating", rating);
		model.addAttribute("note", note);
		burgerservice.createBurger(burger);
		return "redirect:/" ;
	}
}
