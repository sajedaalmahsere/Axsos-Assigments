package com.axsos.javaexam.controllers;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import com.axsos.javaexam.models.LoginUser;
import com.axsos.javaexam.models.User;
import com.axsos.javaexam.services.LoginService;

import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;

@Controller
public class LoginController {
	
	private final LoginService loginService;
	
	public LoginController(LoginService loginService) {
		this.loginService = loginService;
	}
	
	@GetMapping("/")
	public String render(@ModelAttribute ("register") User register,
			@ModelAttribute ("login") LoginUser login,
			Model model) {
		model.addAttribute("register", new User());
		model.addAttribute("login", new LoginUser());
		return "Login.jsp";
	}
	
	@PostMapping("/register")
	public String register(@Valid @ModelAttribute ("register") User register,
			BindingResult result, Model model, HttpSession session) {
		User user = loginService.register(register, result);
		if (result.hasErrors()) {
			model.addAttribute("login" ,new LoginUser());
			return "Login.jsp";
		}
		session.setAttribute("userId", user.getId());
		return "redirect:/dashboard";
	}
	
	@PostMapping("/login")
	public String login(@Valid @ModelAttribute("login") LoginUser login,
			BindingResult result, Model model, HttpSession session) {
		User user = loginService.login(login, result);
		
		if (result.hasErrors()) {
			model.addAttribute("register", new User());
			return "Login.jsp";
		} 
		session.setAttribute("userId", user.getId());
		return "redirect:/dashboard";
	}
	
	@GetMapping("/logout")
	public String logout(HttpSession session) {
		session.invalidate(); 
		return "redirect:/";
	}
	
}
