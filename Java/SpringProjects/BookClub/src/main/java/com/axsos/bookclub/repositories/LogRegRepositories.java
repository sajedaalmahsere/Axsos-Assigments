package com.axsos.bookclub.repositories;

import java.util.Optional;

import org.springframework.data.repository.CrudRepository;

import com.axsos.bookclub.models.User;

public interface LogRegRepositories extends CrudRepository<User,Long> {

	Optional<User> findByEmail(String email);

}
