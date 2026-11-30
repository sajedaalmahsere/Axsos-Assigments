package com.axsos.userlogin.repositories;

import java.util.Optional;
import org.springframework.data.repository.CrudRepository;


import com.axsos.userlogin.model.User;

public interface UserRepository extends CrudRepository<User, Long> {

	
	Optional<User> findByEmail(String email);
}
