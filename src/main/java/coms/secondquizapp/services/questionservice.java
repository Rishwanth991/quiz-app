package coms.secondquizapp.services;

import java.util.List;

import coms.secondquizapp.model.questions;

public interface questionservice {
    public void addquestions(questions qobj);
    public List<questions> getAllquestions();
}
