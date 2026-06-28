package com.mits.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.mits.model.Student;
import com.mits.service.StudentService;

@Controller
public class StudentController {
	@Autowired
	private StudentService service;
	@RequestMapping("/")
	public String home()
	{
		return "dashboard";
	}
	@RequestMapping("/deleteStudent")
	public String deleteStudent(@RequestParam int id) {
	    service.deleteStudent(id);
	    return "redirect:/students";
	}
	
	@RequestMapping("/register")
	public String registerStudent()
	{
		return "register";
	}
	@RequestMapping("/save")
	public ModelAndView saveStudent(@ModelAttribute Student student)
	{
		Student s1=service.saveStudent(student);
		ModelAndView mav=new ModelAndView("success");
		mav.addObject("student","student registered successfully...");
		return mav;
	}
	@RequestMapping("/students")
	public ModelAndView viewAllStudents()
	{
		List<Student> students=service.viewAllStudents();
		ModelAndView mav=new ModelAndView("students");
		mav.addObject("students",students);
		return mav;
	
	}
	@RequestMapping("/editStudent")
	public ModelAndView updateStudent(@RequestParam Integer id) {
		Student student  = service.editStudent(id);
		ModelAndView mav = new ModelAndView("editStudent");
		mav.addObject("student",student);
		return mav;
	}
	
	@RequestMapping("/updateStudent")
	public ModelAndView updateStudent(@ModelAttribute Student student)
	{
		Student students=service.saveStudent(student);
		ModelAndView mav=new ModelAndView("redirect:/students");
		mav.addObject("students",students);
		return mav;
	}
	
}