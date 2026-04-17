package com.student.session;

import com.student.entity.Course;
import java.util.List;
import javax.ejb.Stateless;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;

@Stateless
public class CourseFacade implements CourseFacadeLocal {

    @PersistenceContext(unitName = "StudentEJBPU")
    private EntityManager em;

    @Override
    public void create(Course course) {
        em.persist(course);
    }

    @Override
    public void edit(Course course) {
        em.merge(course);
    }

    @Override
    public void remove(Course course) {
        em.remove(em.merge(course));
    }

    @Override
    public Course find(Object id) {
        return em.find(Course.class, id);
    }

    @Override
    public List<Course> findAll() {
        return em.createNamedQuery("Course.findAll", Course.class).getResultList();
    }

    @Override
    public Course findByCourseCode(String courseCode) {
        try {
            return em.createNamedQuery("Course.findByCourseCode", Course.class)
                     .setParameter("courseCode", courseCode)
                     .getSingleResult();
        } catch (Exception e) {
            return null;
        }
    }
}
