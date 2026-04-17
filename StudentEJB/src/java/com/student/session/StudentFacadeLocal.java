package com.student.session;

import com.student.entity.Student;
import java.util.List;
import javax.ejb.Local;

@Local
public interface StudentFacadeLocal {

    void create(Student student);
    void edit(Student student);
    void remove(Student student);
    Student find(Object id);
    List<Student> findAll();
    Student findByStudentNumber(String studentNumber);
    List<Student> findByCourse(String courseCode);
}
