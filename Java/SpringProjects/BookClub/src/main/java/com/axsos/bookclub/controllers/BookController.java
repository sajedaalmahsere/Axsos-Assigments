package com.axsos.bookclub.controllers;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;

import com.axsos.bookclub.models.Book;
import com.axsos.bookclub.models.User;
import com.axsos.bookclub.services.BookService;
import com.axsos.bookclub.services.LogRegService;

import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;

@Controller
public class BookController {
	
	private final BookService bookService;
	private final LogRegService logregservicr;
	public BookController(BookService bookService, LogRegService logregservicr) {
		this.bookService = bookService;
		this.logregservicr = logregservicr;
	}
	
	@GetMapping("/books")
	public String allBooks(Model model,HttpSession session) {
		Long userId = (Long) session.getAttribute("userId");
		if (userId == null) {
			return "redirect:/";
		}

		model.addAttribute("books", bookService.allBooks());
		model.addAttribute("user", logregservicr.findById(userId));
		return "allbooks.jsp";
		
	}
	
	@GetMapping("/logout")
	public String logout(HttpSession session) {
		session.invalidate(); 
		return "redirect:/";
	}
	
	@GetMapping("/books/new")
	public String createBook(@ModelAttribute ("book") Book book, HttpSession session) {
		   Long userId = (Long) session.getAttribute("userId");

		    if (userId == null) {
		        return "redirect:/";
		    }
		    
		    return "newbook.jsp";
	}
	
	@PostMapping("/books/new")
	public String create(@Valid @ModelAttribute ("book") Book book, 
			BindingResult result, 
			Model model,
			HttpSession session) {
		// 1. Get the logged-in user's ID
	    Long userId = (Long) session.getAttribute("userId");

	    // 2. Check if the user is logged in
	    if (userId == null) {
	        return "redirect:/";
	    }

	    // 3. Check validation errors
	    if (result.hasErrors()) {
	        return "newbook.jsp";
	    }

	    // 4. Retrieve the user from the database
	    User user = logregservicr.findById(userId);

	    // 5. Associate the user with the book
	    book.setUser(user);

	    // 6. Save the book
	    bookService.createBook(book);

	    return "redirect:/books";
	}
	
	@GetMapping ("/books/{id}")
	public String details(@PathVariable ("id") Long id, Model model ) {
		Book book = bookService.findBook(id);
		model.addAttribute("book", book);
		return "details.jsp";
	}
	
	@DeleteMapping("/books/delete/{id}")
	public String delete(@PathVariable ("id") Long id, HttpSession session ) {
		Long userId = (Long) session.getAttribute("userId");
		if (session.getAttribute("userId") == null ) {
			return "redirect:/";
		}
		else{
			Book book =bookService.findBook(id);
			if (book == null || !book.getUser().getId().equals(userId)) {
				return "redirect:/books";
			}
			bookService.deleteById(id);
			return "redirect:/books";
		}
	}
	
	@GetMapping("/books/edit/{id}")
	public String editBook(@PathVariable ("id") Long id, HttpSession session, Model model) {
		Long userId = (Long) session.getAttribute("userId");
		if (session.getAttribute("userId") == null ) {
			return "redirect:/";
		}
		Book book =bookService.findBook(id);
		if (book == null) {
	        return "redirect:/books";
	       }
	    if (!book.getUser().getId().equals(userId)) {
	            return "redirect:/books";
	      }
	    model.addAttribute("book", book);
	    return "edit.jsp";    
	}
	
	@PutMapping("/books/edit/{id}")
	public String updateBook(
	        @PathVariable("id") Long id,
	        HttpSession session,
	        Model model,
	        @Valid @ModelAttribute("book") Book book,
	        BindingResult result) {
	    Long userId = (Long) session.getAttribute("userId");
	    if (userId == null) {
	        return "redirect:/";
	    }
	    Book booky = bookService.findBook(id);
	    if (booky == null || booky.getUser() == null ||
	            !booky.getUser().getId().equals(userId)) {
	        return "redirect:/books";
	    }
	    if (result.hasErrors()) {
	        return "edit.jsp";
	    }
	    booky.setTitle(book.getTitle());
	    booky.setAuthor(book.getAuthor());
	    booky.setDescription(book.getDescription());
	    bookService.updateBook(booky);
	    return "redirect:/books/" + id;
	}
	
}
