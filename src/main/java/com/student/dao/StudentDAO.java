
package com.student.dao;

import com.student.model.Student;
import java.util.ArrayList;
import java.util.List;

public class StudentDAO {

    private static List<Student> students = new ArrayList<>();

    static {
        students.add(new Student(101, "Rahul", "rahul@gmail.com", "Computer Science"));
        students.add(new Student(102, "Priya", "priya@gmail.com", "Information Technology"));
        students.add(new Student(103, "Arjun", "arjun@gmail.com", "Electronics"));
    }

    public List<Student> getAllStudents() {
        return students;
    }

    public void addStudent(Student student) {
        students.add(student);
    }

    public Student getStudentById(int id) {
        for (Student student : students) {
            if (student.getId() == id) {
                return student;
            }
        }
        return null;
    }

    public void deleteStudent(int id) {
        students.removeIf(student -> student.getId() == id);
    }
}
