package com.axsos.bookclub.services;

import java.util.Optional;

import org.mindrot.jbcrypt.BCrypt;
import org.springframework.stereotype.Service;
import org.springframework.validation.BindingResult;

import com.axsos.bookclub.models.LoginUser;
import com.axsos.bookclub.models.User;
import com.axsos.bookclub.repositories.LogRegRepositories;

@Service
public class LogRegService {
	
	private final LogRegRepositories logregRepo;
	
	public LogRegService(LogRegRepositories logregRepo) {
		this.logregRepo = logregRepo;
	}
	
	public User register(User user , BindingResult result) {
		Optional <User> potentialUser = logregRepo.findByEmail(user.getEmail());
		if(potentialUser.isPresent()) {
			result.rejectValue("email", "Matches", "An account with that email already exists!");
		}
		
		if(user.getPassword() != null && !user.getPassword().equals(user.getConfirm())) {
			result.rejectValue("confirm", "Matches", "The confirm password must match the password!");
		}
		
		if (result.hasErrors()) {
			return null;
		}
		
		String hashed = BCrypt.hashpw(user.getPassword(), BCrypt.gensalt());
		user.setPassword(hashed);
		
		return logregRepo.save(user);
	}
	
	public User login(LoginUser newLogin, BindingResult result) {
		Optional<User> potentialUser = logregRepo.findByEmail(newLogin.getEmail());

		if (!potentialUser.isPresent()) {
			result.rejectValue("email", "Matches", "User not found!");
			return null;
		}

		User user = potentialUser.get();

		if (!BCrypt.checkpw(newLogin.getPassword(), user.getPassword())) {
			result.rejectValue("password", "Matches", "Invalid password!");
		}

		if (result.hasErrors()) {
			return null;
		}

		return user;
		}
	
	public User findById(Long id) {
		Optional<User> optionalUser = logregRepo.findById(id);
		return optionalUser.isPresent() ? optionalUser.get() : null;
	}
	}
	
