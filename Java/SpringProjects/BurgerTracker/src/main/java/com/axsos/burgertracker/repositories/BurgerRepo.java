package com.axsos.burgertracker.repositories;

import org.springframework.data.repository.CrudRepository;

import com.axsos.burgertracker.models.Burger;

public interface BurgerRepo extends CrudRepository <Burger, Long>{
	
	
	
}
