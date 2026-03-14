

import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:hive_project/model/model.dart';

ValueNotifier<List<Student>>studentNotifier =ValueNotifier([]);

Future<void>getAllstudent()async{
final studentData =Hive.box<Student>('Student_box');
studentNotifier.value = studentData.values.toList();
}
Future<void> addStudent(Student student)async{
final studentData =Hive.box<Student>('Student_box');
await studentData.add(student);
await getAllstudent();
}
Future<void>updateStudent(int id ,Student student)async{
final studentData = Hive.box<Student>('Student_box');
await studentData.putAt(id,student );
await  getAllstudent();
}
Future<void> deletstudent(int index)async{
    final studentData =Hive.box<Student>('Student_box');
    await studentData .deleteAt(index);
    await getAllstudent();
}