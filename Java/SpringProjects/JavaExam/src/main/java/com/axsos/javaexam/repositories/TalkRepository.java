package com.axsos.javaexam.repositories;

import java.util.List;

import org.springframework.data.repository.CrudRepository;

import com.axsos.javaexam.models.Talk;

public interface TalkRepository extends CrudRepository<Talk,Long> {
	
	List<Talk> findAll();
	}

