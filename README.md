# Student Record Management System

A console-based Student Record Management System developed using Dart Programming Language.

This project demonstrates Object-Oriented Programming concepts by managing student records using classes, objects, lists, and service-based architecture.

---

## Features

✅ Add Student  
✅ View All Students  
✅ Search Student by ID  
✅ Update Student Information  
✅ Delete Student Record  
✅ Input Validation  
✅ Duplicate Student ID Prevention  
✅ Clean Code Structure  

---

## Technologies Used

- Dart Programming Language
- Object-Oriented Programming (OOP)
- Console Application

---

## Project Architecture

```
student_record_management

│
├── bin
│   └── student_record_management.dart
│        (Application entry point)
│
├── lib
│
│   ├── models
│   │     └── student.dart
│   │          (Student data model)
│   │
│   ├── services
│   │     └── student_service.dart
│   │          (Business logic and CRUD operations)
│   │
│   ├── utils
│   │     └── input_helper.dart
│   │          (User input handling)
│   │
│   └── constants
│         └── app_constants.dart
│              (Application messages)
│
└── pubspec.yaml
```

---

## OOP Concepts Implemented

### Classes and Objects

Student information is represented using a Student class.

### Encapsulation

Student operations are handled through StudentService.

### Lists

Student records are stored using Dart Lists.

### Functions

Separate functions are used for each operation.

---

## How to Run

### 1. Clone Repository

```
git clone YOUR_REPOSITORY_URL
```

### 2. Navigate to Project

```
cd student_record_management
```

### 3. Install Dependencies

```
dart pub get
```

### 4. Run Application

```
dart run
```

---

## Application Menu

```
==============================
 Student Record Management
==============================

1. Add Student
2. View Students
3. Search Student
4. Update Student
5. Delete Student
6. Exit
```

---

## Future Improvements

- Database integration using SQLite
- User authentication
- Flutter GUI version
- Firebase cloud storage
- Export student records

---

## Developer

Muhammad Akash Hasnain
