package com.axsos.javaexam.controllers;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;

import com.axsos.javaexam.models.Talk;
import com.axsos.javaexam.models.User;
import com.axsos.javaexam.services.LoginService;
import com.axsos.javaexam.services.TalkService;

import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;

@Controller
public class TalkController {
	
	private final TalkService talkService;
	private final LoginService loginService;
	
	public TalkController(TalkService talkService, LoginService loginService) {
		this.talkService = talkService;
		this.loginService = loginService;
	}
	
	@GetMapping("/dashboard")
	public String allTalks(Model model,HttpSession session) {
		Long userId = (Long) session.getAttribute("userId");
		if (userId == null) {
			return "redirect:/";
		}
		
		model.addAttribute("talks", talkService.allTalks());
		model.addAttribute("user", loginService.findById(userId));
		return "dashboard.jsp";
	}
	
	@GetMapping("/talk/new")
	public String createBook(@ModelAttribute ("talk") Talk talk, HttpSession session) {
		   Long userId = (Long) session.getAttribute("userId");

		    if (userId == null) {
		        return "redirect:/";
		    }
		    
		    return "addtalk.jsp";
	}
	
	@PostMapping("/talk/new")
	public String create(@Valid @ModelAttribute ("talk") Talk talk, 
			BindingResult result, 
			Model model,
			HttpSession session) {

	    Long userId = (Long) session.getAttribute("userId");

	    if (userId == null) {
	        return "redirect:/";
	    }

	    if (result.hasErrors()) {
	        return "addtalk.jsp";
	    }

	    User user = loginService.findById(userId);

	    talk.setUser(user);

	    talkService.createTalk(talk);

	    return "redirect:/dashboard";
	}
	
	@GetMapping ("/talk/{id}")
	public String details(@PathVariable ("id") Long id, Model model ) {
		Talk talk = talkService.findTalk(id);
		model.addAttribute("talk", talk);
		return "details.jsp";
	}
	
	@DeleteMapping("/talk/delete/{id}")
	public String delete(@PathVariable ("id") Long id, HttpSession session ) {
		Long userId = (Long) session.getAttribute("userId");
		if (session.getAttribute("userId") == null ) {
			return "redirect:/";
		}
		else{
			Talk talk =talkService.findTalk(id);
			if (talk == null || !talk.getUser().getId().equals(userId)) {
				return "redirect:/dashboard";
			}
			talkService.deleteById(id);
			return "redirect:/dashboard";
		}
	}
	
	@GetMapping("/talk/edit/{id}")
	public String editTalk(@PathVariable ("id") Long id, HttpSession session, Model model) {
		Long userId = (Long) session.getAttribute("userId");
		if (session.getAttribute("userId") == null ) {
			return "redirect:/";
		}
		Talk talk =talkService.findTalk(id);
		if (talk == null) {
	        return "redirect:/dashboard";
	       }
	    if (!talk.getUser().getId().equals(userId)) {
	            return "redirect:/dashboard";
	      }
	    model.addAttribute("talk", talk);
	    return "edit.jsp";    
	}
	
	
	@PutMapping("/talk/edit/{id}")
	public String updateBook(
	        @PathVariable("id") Long id,
	        HttpSession session,
	        Model model,
	        @Valid @ModelAttribute("talk") Talk talk,
	        BindingResult result) {
	    Long userId = (Long) session.getAttribute("userId");
	    if (userId == null) {
	        return "redirect:/";
	    }
	    Talk talkk = talkService.findTalk(id);
	    if (talkk == null || talkk.getUser() == null ||
	            !talkk.getUser().getId().equals(userId)) {
	        return "redirect:/dashboard";
	    }
	    if (result.hasErrors()) {
	        return "edit.jsp";
	    }
	    talkk.setTitle(talk.getTitle());
	    talkk.setDate(talk.getDate());
	    talkk.setDescription(talk.getDescription());
	    talkService.updateTalk(talkk);
	    return "redirect:/talk/" + id;
	}
}
