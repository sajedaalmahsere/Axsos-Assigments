package com.axsos.savetravels.services;

import java.util.List;


import org.springframework.stereotype.Service;
import java.util.Optional;

import com.axsos.savetravels.models.Expense;
import com.axsos.savetravels.repositories.ExpenseRepository;

@Service
public class ExpenseService {
	
	private final ExpenseRepository expenseRepository;
	
	public ExpenseService(ExpenseRepository expenseRepository) {
		this.expenseRepository = expenseRepository;
	}
	
	public List<Expense> allExpenses() {
		return expenseRepository.findAll();
	}
	
	public Expense createExpense(Expense expense) {
		return expenseRepository.save(expense);
	}
	
	public Expense findExpense(Long id) {
		Optional<Expense> optionalExpense = expenseRepository.findById(id);
		if (optionalExpense.isPresent()) {
			return optionalExpense.get();
		}
		else {
			return null;
		}
	}
	
	public Expense updateExpense(Long id, String name, String vendor, double amount, String desc) {
		Expense expense = findExpense(id);
		expense.setName(name);
		expense.setVendor(vendor);
		expense.setAmount(amount);
		expense.setDesc(desc);
		return expenseRepository.save(expense);
	}
	
	public void deleteById(Long id) {
		 Optional<Expense> optionalExpense = expenseRepository.findById(id);
		   if(optionalExpense.isPresent()) {
			   expenseRepository.deleteById(id);
	       }
		 
	 }
	
}
