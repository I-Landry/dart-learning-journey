import 'dart:io';

List<String> studentNames = [];
List<double> studentMarks = [];
bool isRunning = true;
const double passingMark = 50;
void main() {
  displayMenu();
}

void displayMenu() {
  while (isRunning) {
    print("==================================");
    print("    STUDENT MANAGEMENT SYSTEM");
    print("==================================");
    String menu = '''
    1. Add Student
    2. View Students
    3. Search Student
    4. Calculate Average
    5. Show Top Student
    6. Statistics
    7. Exit
    ''';
    print(menu);
    print("Choose an Option: ");
    int? option = int.tryParse(stdin.readLineSync()!);
    switch (option) {
      case 1:
        addStudent();
        break;
      case 2:
        viewStudents();
        break;
      case 3:
        searchStudent();
        break;
      case 4:
        print("Average is : ${calculateAverage().toStringAsFixed(2)}");
        break;
      case 5:
        showTopStudent();
        break;
      case 6:
        statistics();
        break;
      case 7:
        print("Thank you for being with us!");
        isRunning = false;

        break;
      default:
        print("Invalid Option!");
    }
  }
}

void addStudent() {
  print('Enter student name: ');
  String? name = stdin.readLineSync();
  if (name == null || name.trim().isEmpty) {
    print("Student name cannot be empty.");
    return;
  }
  print('Enter student mark: ');
  double? mark = double.tryParse(stdin.readLineSync()!);
  if (mark != null) {
    studentNames.add(name);
    studentMarks.add(mark);
    print("Student added successfully.");
  } else {
    print("Invalid number!");
  }
}

void viewStudents() {
  if (studentNames.isNotEmpty) {
    for (int i = 0; i < studentNames.length; i++) {
      print("======================");
      print("Student #${i + 1}");
      print("Name: ${studentNames[i]}");
      print("Mark: ${studentMarks[i]}");
    }
  } else {
    print("No students available.");
  }
}

void searchStudent() {
  print("Enter student name to search: ");
  String? searchName = stdin.readLineSync();
  if (searchName != null) {
    searchName = searchName.toLowerCase().trim();
    List<String> lowerNames = studentNames
        .map((name) => name.toLowerCase())
        .toList();
    int index = lowerNames.indexOf(searchName);
    if (index != -1) {
      print("=================");
      print("Student found");
      print("Name: ${studentNames[index]}");
      print("Mark: ${studentMarks[index]}");
    } else {
      print("=================");
      print("Student not found!");
    }
  }
}

double calculateAverage() {
  double sum = 0;
  if (studentMarks.isNotEmpty) {
    for (double mark in studentMarks) {
      sum += mark;
    }
  } else {
    print("No student records found.");
  }
  if (studentMarks.isEmpty) {
    return 0;
  }
  return (sum / studentMarks.length);
}

void showTopStudent() {
  if (studentMarks.isEmpty) {
    print("No students available.");
    return;
  }
  double max = studentMarks.first;
  for (int i = 0; i < studentMarks.length; i++) {
    if (studentMarks[i] > max) {
      max = studentMarks[i];
    }
  }
  int index = studentMarks.indexOf(max);
  if (index != -1) {
    print("Top Student");
    print("Name: ${studentNames[index]}");
    print("Mark: ${studentMarks[index]}");
  }
}

void statistics() {
  if (studentMarks.isEmpty) {
    print("No students available.");
    return;
  }
  double max = studentMarks.first;
  double min = studentMarks.first;
  int passed = 0, failed = 0;
  for (int i = 0; i < studentMarks.length; i++) {
    if (studentMarks[i] > max) {
      max = studentMarks[i];
    }
    if (studentMarks[i] < min) {
      min = studentMarks[i];
    }
    if (studentMarks[i] >= passingMark) {
      passed++;
    } else {
      failed++;
    }
  }
  print("==============================");
  print("Total Student ${studentNames.length}");
  print("Highest Mark: $max");
  print("Lowest Mark: $min");
  print("Average Mark: ${calculateAverage().toStringAsFixed(2)}");
  print("Passed Students: $passed");
  print("Failed Students: $failed");
}
