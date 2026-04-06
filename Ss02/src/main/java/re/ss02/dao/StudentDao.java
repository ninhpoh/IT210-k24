package re.ss02.dao;

import re.ss02.model.Student;
import java.util.ArrayList;
import java.util.List;

public class StudentDao {
    public List<Student> getAllStudents() {
        List<Student> students = new ArrayList<>();
        students.add(new Student(1, "Nguyen Van A", 8.5));
        students.add(new Student(2, "Tran Thi B", 7.2));
        students.add(new Student(3, "Le Van C", 9.0));
        students.add(new Student(4, "Pham Thi D", 6.8));
        return students;
    }
}
