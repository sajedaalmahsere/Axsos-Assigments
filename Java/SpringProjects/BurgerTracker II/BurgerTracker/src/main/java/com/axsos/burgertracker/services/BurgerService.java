package com.axsos.burgertracker.services;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;
import com.axsos.burgertracker.models.Burger;
import com.axsos.burgertracker.repositories.BurgerRepo;

@Service
public class BurgerService {
	 private final BurgerRepo burgerRepository;
	 
	 public BurgerService(BurgerRepo burgerRepository) {
		 this.burgerRepository = burgerRepository;
	 }
	 
	 public List<Burger> allBurgers(){
		 return (List<Burger>) burgerRepository.findAll();
	 }
	 
	 public Burger createBurger(Burger burger) {
		 return burgerRepository.save(burger);
	 }
	 
	 public Burger findBurger(Long id) {
		 Optional<Burger> optionalBurger = burgerRepository.findById(id);
		 if(optionalBurger.isPresent()) {
	            return optionalBurger.get();
	        } else {
	            return null;
	        }
	 }
	 
	 public void deleteById(Long id) {
		 Optional<Burger> optionalBurger = burgerRepository.findById(id);
		   if(optionalBurger.isPresent()) {
			   burgerRepository.deleteById(id);
	       }
		 
	 }
	 
	 public Burger updateBurger(Long id, String name, String resturantName,Integer rating , String note ) {
		 Burger burger = findBurger(id);
		 burger.setBurgerName(name);
		 burger.setResturantName(resturantName);
	     burger.setRating(rating);
	     burger.setNote(note);
	     return burgerRepository.save(burger);
	   }
}
