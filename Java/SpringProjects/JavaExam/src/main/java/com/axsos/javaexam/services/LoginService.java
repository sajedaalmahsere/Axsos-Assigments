package com.axsos.javaexam.services;

import java.util.Optional;

import org.mindrot.jbcrypt.BCrypt;
import org.springframework.stereotype.Service;
import org.springframework.validation.BindingResult;

import com.axsos.javaexam.models.LoginUser;
import com.axsos.javaexam.models.User;
import com.axsos.javaexam.repositories.LoginRepository;

@Service
public class LoginService {
	
	private final LoginRepository loginRepo;
	
	public LoginService(LoginRepository loginRepo) {
		this.loginRepo = loginRepo;
	}
	
	public User register(User user , BindingResult result) {
		Optional <User> potentialUser = loginRepo.findByEmail(user.getEmail());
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
		
		return loginRepo.save(user);
	}
	
	public User login(LoginUser newLogin, BindingResult result) {
		Optional<User> potentialUser = loginRepo.findByEmail(newLogin.getEmail());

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
		Optional<User> optionalUser = loginRepo.findById(id);
		return optionalUser.isPresent() ? optionalUser.get() : null;
	}
}
