package coms.secondquizapp.repo;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import coms.secondquizapp.model.questions;
@Repository
public interface questionrepo extends JpaRepository<questions, Integer>{

}
