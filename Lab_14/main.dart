import 'dart:io';

class Student {
  String id;
  String name;
  int age;

  Student({required this.id, required this.name, required this.age});

  @override
  String toString() {
    return 'ID: $id, Name: $name, Age: $age';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Student && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

class StudentManagementSystem {
  dynamic storage;
  String storageType;

  StudentManagementSystem({required this.storage, required this.storageType});

  void listAllStudents() {
    print('\n--- All Students ---');
    if (_isEmpty()) {
      print('No students found.');
      return;
    }

    if (storageType == 'List') {
      for (var student in storage) {
        print(student);
      }
    } else if (storageType == 'Set') {
      for (var student in storage) {
        print(student);
      }
    } else if (storageType == 'Map') {
      for (var entry in storage.entries) {
        print(entry.value);
      }
    }
    print('');
  }

  void addNewStudent() {
    print('\n--- Add New Student ---');
    stdout.write('Enter student ID: ');
    String id = stdin.readLineSync() ?? '';

    if (_studentExists(id)) {
      print('Student with ID $id already exists!');
      return;
    }

    stdout.write('Enter student name: ');
    String name = stdin.readLineSync() ?? '';

    stdout.write('Enter student age: ');
    int? age = int.tryParse(stdin.readLineSync() ?? '');

    if (age == null) {
      print('Invalid age!');
      return;
    }

    Student student = Student(id: id, name: name, age: age);

    if (storageType == 'List') {
      storage.add(student);
    } else if (storageType == 'Set') {
      storage.add(student);
    } else if (storageType == 'Map') {
      storage[id] = student;
    }

    print('Student added successfully!');
  }

  void updateStudent() {
    print('\n--- Update Student ---');
    if (_isEmpty()) {
      print('No students found.');
      return;
    }

    stdout.write('Enter student ID to update: ');
    String id = stdin.readLineSync() ?? '';

    if (!_studentExists(id)) {
      print('Student with ID $id not found!');
      return;
    }

    Student? student = _getStudentById(id);
    if (student == null) return;

    print('Current student: $student');
    print('Enter new details (press Enter to keep current value):');

    stdout.write('Enter new name: ');
    String name = stdin.readLineSync() ?? '';
    if (name.isEmpty) name = student.name;

    stdout.write('Enter new age: ');
    String ageInput = stdin.readLineSync() ?? '';
    int age = ageInput.isEmpty ? student.age : (int.tryParse(ageInput) ?? student.age);

    Student updatedStudent = Student(id: id, name: name, age: age);

    if (storageType == 'List') {
      int index = storage.indexWhere((s) => s.id == id);
      storage[index] = updatedStudent;
    } else if (storageType == 'Set') {
      storage.remove(student);
      storage.add(updatedStudent);
    } else if (storageType == 'Map') {
      storage[id] = updatedStudent;
    }

    print('Student updated successfully!');
  }

  void deleteStudents() {
    print('\n--- Delete Student(s) ---');
    if (_isEmpty()) {
      print('No students found.');
      return;
    }

    stdout.write('Enter student ID to delete: ');
    String id = stdin.readLineSync() ?? '';

    if (!_studentExists(id)) {
      print('Student with ID $id not found!');
      return;
    }

    Student? student = _getStudentById(id);
    if (student == null) return;

    if (storageType == 'List') {
      storage.removeWhere((s) => s.id == id);
    } else if (storageType == 'Set') {
      storage.remove(student);
    } else if (storageType == 'Map') {
      storage.remove(id);
    }

    print('Student deleted successfully!');
  }

  bool _isEmpty() {
    if (storageType == 'List' || storageType == 'Set') {
      return storage.isEmpty;
    } else {
      return storage.isEmpty;
    }
  }

  bool _studentExists(String id) {
    if (storageType == 'List') {
      return storage.any((s) => s.id == id);
    } else if (storageType == 'Set') {
      return storage.any((s) => s.id == id);
    } else {
      return storage.containsKey(id);
    }
  }

  Student? _getStudentById(String id) {
    if (storageType == 'List') {
      try {
        return storage.firstWhere((s) => s.id == id);
      } catch (e) {
        return null;
      }
    } else if (storageType == 'Set') {
      try {
        return storage.firstWhere((s) => s.id == id);
      } catch (e) {
        return null;
      }
    } else {
      return storage[id];
    }
  }
}

void main() {
  dynamic storage;
  String storageType = '';
  bool exit = false;

  while (!exit) {
    print('\n${'=' * 50}');
    print('Student Management System');
    print('Storage:');
    print('1. List');
    print('2. Set');
    print('3. Map');
    print('0. Exit');
    print('${'=' * 50}');
    stdout.write('Select your option: ');

    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        storage = <Student>[];
        storageType = 'List';
        _runStudentMenu(storage, storageType);
        break;
      case '2':
        storage = <Student>{};
        storageType = 'Set';
        _runStudentMenu(storage, storageType);
        break;
      case '3':
        storage = <String, Student>{};
        storageType = 'Map';
        _runStudentMenu(storage, storageType);
        break;
      case '0':
        exit = true;
        print('Exiting...');
        break;
      default:
        print('Invalid option! Please try again.');
    }
  }
}

void _runStudentMenu(dynamic storage, String storageType) {
  StudentManagementSystem sms = StudentManagementSystem(
    storage: storage,
    storageType: storageType,
  );

  bool back = false;

  while (!back) {
    print('\n${'=' * 50}');
    print('Student Management System [Storage: $storageType]');
    print('1. List all students');
    print('2. Add new student');
    print('3. Update an existing student');
    print('4. Delete (a) student(s)');
    print('5. Back');
    print('${'=' * 50}');
    stdout.write('Select your option: ');

    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        sms.listAllStudents();
        break;
      case '2':
        sms.addNewStudent();
        break;
      case '3':
        sms.updateStudent();
        break;
      case '4':
        sms.deleteStudents();
        break;
      case '5':
        back = true;
        break;
      default:
        print('Invalid option! Please try again.');
    }
  }
}

