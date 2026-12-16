package com.axsos.javaexam.services;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.axsos.javaexam.models.Talk;
import com.axsos.javaexam.repositories.TalkRepository;

@Service
public class TalkService {
	
	private final TalkRepository talkRepo;
	
	public TalkService(TalkRepository talkRepo) {
		this.talkRepo = talkRepo;
	}
	
	public List<Talk> allTalks(){
		return talkRepo.findAll();
	}
	
	public Talk createTalk(Talk talk) {
		return talkRepo.save(talk);
	}
	
	public Talk findTalk(Long id) {
		Optional <Talk> optionalTalk = talkRepo.findById(id);
		if (optionalTalk.isPresent()) {
			return optionalTalk.get();
		}
		else {
			return null;
		}
	}
	
	public void deleteById(Long id) {
		Talk talk = findTalk(id);
		if (talk != null) {
			talkRepo.deleteById(id);
		}
	}
	
	public Talk updateTalk(Talk talk) {
        return 	talkRepo.save(talk);
    }
}
