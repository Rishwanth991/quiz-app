
package coms.secondquizapp.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import coms.secondquizapp.model.questions;
import coms.secondquizapp.services.questionservice;
import jakarta.servlet.http.HttpSession;

@Controller
public class questioncontroller {

    @Autowired
    questionservice qs;

    @GetMapping("/addquestion")
    public String showForm(Model model) {

        model.addAttribute("question", new questions());

        return "addquestion";
    }
    @PostMapping("/addquestion")
    public String addquestion(@ModelAttribute questions q) 
    { 
    	qs.addquestions(q);
    	return "redirect:/addquestion";
    	}
    @GetMapping("/quiz")
    public String quiz(Model model, HttpSession session) {

        List<questions> questionList = qs.getAllquestions();

        System.out.println("Questions from DB: " + questionList.size());

        if (questionList == null || questionList.isEmpty()) {
            model.addAttribute("message", "No questions found in database");
            return "quiz";
        }

        session.setAttribute("quizList", questionList);
        session.setAttribute("index", 0);
        session.setAttribute("score", 0);

        model.addAttribute("question", questionList.get(0));
        model.addAttribute("questionNumber", 1);
        model.addAttribute("score", 0);
         return "quiz";
}
    @PostMapping("/answer")
    public String answer(@RequestParam("answer") String answer,Model model,HttpSession session) {

        List<questions> questionList =
                (List<questions>) session.getAttribute("quizList");
           Integer index = (Integer) session.getAttribute("index");
          Integer score =(Integer) session.getAttribute("score");
           // Session data missing
        if (questionList == null || questionList.isEmpty()) {
            return "redirect:/quiz";
        }
          if (index == null) {
            index = 0;
        }
         if (score == null) {
            score = 0;
        }
        // index 5 vachina get(5) cheyyakudadhu
        if (index >= questionList.size()) {

            model.addAttribute("score", score);
            model.addAttribute("totalQuestions",
                    questionList.size());
                  return "quiz";
        }
          // Current question
        questions q = questionList.get(index);
           // Check answer
        if (answer.equals(q.getCorrectanswer())) {
            score++;
        }
        // Move to next question
        index++;
         session.setAttribute("index", index);
        session.setAttribute("score", score);
        // More questions available
        if (index < questionList.size()) {
            model.addAttribute(
                    "question",questionList.get(index));

            model.addAttribute(
                    "questionNumber",index + 1);

            model.addAttribute(
                    "score", score);

            return "quiz";
        }
          // All questions completed
        model.addAttribute("score",score);
          model.addAttribute("totalQuestions",questionList.size());
          System.out.println("Final Score="+score);
        return "quiz";
    }
}