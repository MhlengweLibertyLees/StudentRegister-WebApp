package com.student.entity;

import com.student.entity.Student;
import javax.annotation.Generated;
import javax.persistence.metamodel.ListAttribute;
import javax.persistence.metamodel.SingularAttribute;
import javax.persistence.metamodel.StaticMetamodel;

@Generated(value="EclipseLink-2.5.2.v20140319-rNA", date="2026-04-17T12:17:39")
@StaticMetamodel(Course.class)
public class Course_ { 

    public static volatile SingularAttribute<Course, Integer> duration;
    public static volatile SingularAttribute<Course, String> courseName;
    public static volatile SingularAttribute<Course, String> courseCode;
    public static volatile ListAttribute<Course, Student> students;
    public static volatile SingularAttribute<Course, Long> courseId;

}