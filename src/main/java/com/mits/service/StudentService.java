package com.mits.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.mits.model.Student;
import com.mits.repository.StudentRepository;

@Service
public class StudentService {

    @Autowired
    private StudentRepository repo;

    public Student saveStudent(Student student) {
        return repo.save(student);
    }

    public List<Student> viewAllStudents() {
        return repo.findAll();
    }


	public Student editStudent(Integer id) {
		Optional<Student>student=repo.findById(id);
		return student.get();
	}

	public void deleteStudent(int id) {
	    repo.deleteById(id);
	}
}