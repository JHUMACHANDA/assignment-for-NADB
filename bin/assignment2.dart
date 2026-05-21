import 'dart:io';

void main() {
  final List<Map<String, dynamic>> students = [];

  while (true) {
    print("1 for add, 2 for show, 3 for remove,4 for quit");

    final String? choice = stdin.readLineSync();
    if (choice == '1') {
      addStudent(students);

    } else if (choice == '2') {
      print(students);

    } else if (choice == '3') {
      stdout.write("Enter student index to remove: ");
      int index = int.parse(stdin.readLineSync()!);

      students.removeAt(index);

      print("Student Removed");
      print(students);

    } else if (choice == '4') {
      print("Program Closed");
      break;

    } else {
      print("Invalid Choice");
    }


  }
}

void addStudent(List<Map<String, dynamic>> students) {
  stdout.write("Name: ");
  final String? name = stdin.readLineSync();

  stdout.write("Marks: ");
  final int marks = int.parse(stdin.readLineSync()!);

  students.add({
    "name": name,
    "score": marks,
  });

  print(students);
}