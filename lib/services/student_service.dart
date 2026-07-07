import '../models/student.dart';


class StudentService {


  List<Student> students = [];



bool addStudent(Student student){

  Student? existingStudent = searchStudent(student.id);


  if(existingStudent != null){

    return false;

  }


  students.add(student);


  return true;

}



  void viewStudents(){

    if(students.isEmpty){

      print("No student records found");

      return;

    }


    for(Student student in students){

      student.displayStudent();

    }

  }



  Student? searchStudent(int id){

    for(Student student in students){

      if(student.id == id){

        return student;

      }

    }


    return null;

  }



  bool deleteStudent(int id){

    Student? student = searchStudent(id);


    if(student != null){

      students.remove(student);

      return true;

    }


    return false;

  }




  bool updateStudent(
      int id,
      String name,
      int age,
      String course
  ){

    Student? student = searchStudent(id);


    if(student != null){

      student.name = name;
      student.age = age;
      student.course = course;

      return true;

    }


    return false;

  }



}