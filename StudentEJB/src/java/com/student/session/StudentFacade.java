package com.student.session;

import com.student.entity.Student;
import java.util.List;
import javax.ejb.Stateless;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;

@Stateless
public class StudentFacade implements StudentFacadeLocal {

    @PersistenceContext(unitName = "StudentEJBPU")
    private EntityManager em;

    @Override
    public void create(Student student) {
        em.persist(student);
    }

    @Override
    public void edit(Student student) {
        em.merge(student);
    }

    @Override
    public void remove(Student student) {
        em.remove(em.merge(student));
    }

    @Override
    public Student find(Object id) {
        return em.find(Student.class, id);
    }

    @Override
    public List<Student> findAll() {
        return em.createNamedQuery("Student.findAll", Student.class).getResultList();
    }

    @Override
    public Student findByStudentNumber(String studentNumber) {
        try {
            return em.createNamedQuery("Student.findByStudentNumber", Student.class)
                     .setParameter("studentNumber", studentNumber)
                     .getSingleResult();
        } catch (Exception e) {
            return null;
        }
    }

    @Override
    public List<Student> findByCourse(String courseCode) {
        return em.createNamedQuery("Student.findByCourse", Student.class)
                 .setParameter("courseCode", courseCode)
                 .getResultList();
    }
}
