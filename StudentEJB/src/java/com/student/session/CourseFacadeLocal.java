package com.student.session;

import com.student.entity.Course;
import java.util.List;
import javax.ejb.Local;

@Local
public interface CourseFacadeLocal {

    void create(Course course);
    void edit(Course course);
    void remove(Course course);
    Course find(Object id);
    List<Course> findAll();
    Course findByCourseCode(String courseCode);
}
