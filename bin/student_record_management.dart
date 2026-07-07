import '../lib/models/student.dart';
import '../lib/services/student_service.dart';
import '../lib/utils/input_helper.dart';



void main(){

  StudentService service = StudentService();


  while(true){

    print("\n==============================");
    print(" Student Record Management ");
    print("==============================");


    print("1. Add Student");
    print("2. View Students");
    print("3. Search Student");
    print("4. Update Student");
    print("5. Delete Student");
    print("6. Exit");


    int choice =
    InputHelper.getInt("Enter your choice: ");



    switch(choice){

      case 1:
        addStudent(service);
        break;


      case 2:
        service.viewStudents();
        break;


      case 3:
        searchStudent(service);
        break;


      case 4:
        updateStudent(service);
        break;


      case 5:
        deleteStudent(service);
        break;


      case 6:
        print("Thank you for using the system.");
        return;


     default:

print("Please select option between 1 and 6.");

    }

  }

}


// ===============================
// ADD STUDENT FUNCTION
// ===============================

void addStudent(StudentService service){


 int id;

while(true){

  id = InputHelper.getInt("Enter Student ID: ");


  if(id > 0){

    break;

  }


  print("Student ID must be greater than zero.");

}

  String name =
  InputHelper.getString("Enter Student Name: ");


  int age;


while(true){

  age =
  InputHelper.getInt("Enter Student Age: ");



  if(age >= 5 && age <= 100){

    break;

  }


  print("Please enter a valid age.");

}


  String course =
  InputHelper.getString("Enter Course: ");



  Student student = Student(

    id: id,
    name: name,
    age: age,
    course: course,

  );


bool result = service.addStudent(student);


if(result){

  print("Student added successfully");

}
else{

  print("Student ID already exists");

}

}



// ===============================
// SEARCH STUDENT FUNCTION
// ===============================

void searchStudent(StudentService service){


  int id =
  InputHelper.getInt("Enter Student ID: ");


  Student? student =
  service.searchStudent(id);



  if(student != null){

    student.displayStudent();

  }
  else{

    print("Student not found");

  }


}



// ===============================
// DELETE STUDENT FUNCTION
// ===============================

void deleteStudent(StudentService service){


  int id =
  InputHelper.getInt("Enter Student ID: ");



  bool result =
  service.deleteStudent(id);



  if(result){

    print("Student deleted successfully");

  }
  else{

    print("Student not found");

  }


}



// ===============================
// UPDATE STUDENT FUNCTION
// ===============================

void updateStudent(StudentService service){


  int id =
  InputHelper.getInt("Enter Student ID: ");



  String name =
  InputHelper.getString("Enter New Name: ");



 int age;


while(true){

  age =
  InputHelper.getInt("Enter New Age: ");



  if(age >= 5 && age <= 100){

    break;

  }


  print("Please enter a valid age.");

}


  String course =
  InputHelper.getString("Enter New Course: ");



  bool result =
  service.updateStudent(
    id,
    name,
    age,
    course,
  );



  if(result){

    print("Student updated successfully");

  }
  else{

    print("Student not found");

  }


}