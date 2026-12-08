package coms.secondquizapp.services;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import coms.secondquizapp.model.questions;
import coms.secondquizapp.repo.questionrepo;
@Service
public class questionserviceimpl implements questionservice {
	questions qr;
     @Autowired
     questionrepo qre;
	@Override
	public void addquestions(questions qobj) {
		qre.save(qobj);
		
	}
	@Override
	public List<questions> getAllquestions() {
		
		return qre.findAll();
	}

}
