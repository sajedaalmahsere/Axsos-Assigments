package com.axsos.javaexam.repositories;

import java.util.Optional;

import org.springframework.data.repository.CrudRepository;

import com.axsos.javaexam.models.User;

public interface LoginRepository extends CrudRepository<User, Long> {

	Optional<User> findByEmail(String email);

}
