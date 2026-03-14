import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:hive_project/homepage1.dart';
import 'package:hive_project/homepage2.dart';
import 'package:hive_project/model/model.dart';
import 'package:shared_preferences/shared_preferences.dart';


void main() async {
WidgetsFlutterBinding.ensureInitialized();
await Hive.initFlutter();
Hive.registerAdapter(StudentAdapter());
await Hive.openBox<Student>('Student_box');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Future<bool> getpage()async{
    final prefs =await SharedPreferences.getInstance();
    return prefs.getBool('login')??false;
  }


  @override
Widget build(BuildContext context) {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    home: FutureBuilder<bool>(
      future: getpage(),
      builder: (context, snapshot) {

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (snapshot.hasData && snapshot.data == true) {
          return const Homepage2();
        } else {
          return const Homepage1();
        }
      },
    ),
  );
}
}
