package com.axsos.savetravels.controllers;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;

import com.axsos.savetravels.models.Expense;
import com.axsos.savetravels.services.ExpenseService;

import jakarta.validation.Valid;

@Controller
public class ExpenseController {
	private final ExpenseService expenseService;
	
	public ExpenseController(ExpenseService expenseService) {
		this.expenseService = expenseService;
	}
	
	@GetMapping("/")
	public String render() {
		return "redirect:/expenses";
	}
	
	@GetMapping("/expenses")
	public String expense(@ModelAttribute("expense") Expense expense, Model model) {
		model.addAttribute("expenses", expenseService.allExpenses());
		model.addAttribute("expense", new Expense());
		return "expense.jsp";
	}
	
	@PostMapping("/expenses/addExpense")
	public String addExpense(@Valid @ModelAttribute("expense") Expense expense, BindingResult result) {
		if (result.hasErrors()) {
			return "expense.jsp";
		}
		else {
			expenseService.createExpense(expense);
			return "redirect:/expenses";
		}
	}
	
	@GetMapping("/expenses/{id}/edit")
	public String editExpense(@PathVariable ("id") Long id , Model model) {
		Expense expense = expenseService.findExpense(id);
		model.addAttribute("expense", expense);
		return "edit.jsp";
	}
	
	@PutMapping("/expenses/{id}")
	public String update(
	        @PathVariable("id") Long id,
	        @Valid @ModelAttribute("expense") Expense expense,
	        BindingResult result) {

	    if (result.hasErrors()) {
	        return "edit.jsp";
	    }

	    expenseService.updateExpense(
	        id,
	        expense.getName(),
	        expense.getVendor(),
	        expense.getAmount(),
	        expense.getDesc()
	    );

	    return "redirect:/expenses";
	}
	
	@GetMapping("/expenses/show/{id}")
	public String show(
			@PathVariable("id") Long id,
			Model model) {
		Expense expense = expenseService.findExpense(id);
		model.addAttribute("expense", expense);
		return "show.jsp";
	}
	
	@DeleteMapping("/expenses/{id}")
    public String destroy(@PathVariable("id") Long id) {
        expenseService.deleteById(id);
        return "redirect:/expenses";
    }
	
}
