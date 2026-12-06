package com.axsos.bookclub.controllers;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import com.axsos.bookclub.models.LoginUser;
import com.axsos.bookclub.models.User;
import com.axsos.bookclub.services.LogRegService;

import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;

@Controller
public class LogRegController {
	
	private final LogRegService logregservicr;
	
	public LogRegController(LogRegService logregservicr) {
		this.logregservicr = logregservicr;
	}
	
	@GetMapping("/")
	public String renderLogReg(@ModelAttribute ("register") User register,
			@ModelAttribute ("login") LoginUser login,
			Model model) {
		model.addAttribute("register", new User());
		model.addAttribute("login", new LoginUser());
		return "reg_log.jsp";
	}
	
	@PostMapping("/register")
	public String register(@Valid @ModelAttribute ("register") User register,
			BindingResult result, Model model, HttpSession session) {
		User user = logregservicr.register(register, result);
		if (result.hasErrors()) {
			model.addAttribute("login" ,new LoginUser());
			return "reg_log.jsp";
		}
		session.setAttribute("userId", user.getId());
		return "redirect:/books";
	}
	
	@PostMapping("/login")
	public String login(@Valid @ModelAttribute("login") LoginUser login,
			BindingResult result, Model model, HttpSession session) {
		User user = logregservicr.login(login, result);
		
		if (result.hasErrors()) {
			model.addAttribute("register", new User());
			return "reg_log.jsp";
		} 
		session.setAttribute("userId", user.getId());
		return "redirect:/books";
	}
	
}
