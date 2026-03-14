import 'package:flutter/material.dart';
import 'package:hive_project/function/function.dart';
import 'package:hive_project/homepage1.dart';
import 'package:hive_project/model/model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Homepage2 extends StatefulWidget {
  const Homepage2({super.key});

  @override
  State<Homepage2> createState() => _Homepage2State();
}

class _Homepage2State extends State<Homepage2> {
  TextEditingController? get ageController => null;

  @override
void initState() {
  super.initState();
  getAllstudent();
}

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
       backgroundColor:Colors.pink, 
       actions: [
        IconButton(onPressed: ()async{
          final logout =await SharedPreferences.getInstance();
          logout.setBool('login',false);
          Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>Homepage1()));
        }, icon: Icon(Icons.logout))
       ],
      ),
      body: ValueListenableBuilder(
        valueListenable: studentNotifier, 
        builder: (context,value,child){
          return ListView.builder(
            itemCount: value.length,
            itemBuilder: (context,index){
            final Student = value[index];
            return SizedBox(
              height: 100,
              child: ListTile(
                leading: CircleAvatar(),
                title: Text(Student.name),
                subtitle: Text(Student.age),
                trailing: Row(
                   mainAxisSize: MainAxisSize.min,
                   children: [
                    IconButton(onPressed: (){
                      deletstudent(index);
                    },icon: Icon(Icons.delete),
                     ),
                     IconButton(onPressed: (){
                      showUpdate(index, Student);
                     },
                      icon: Icon(Icons.edit))
                   ],
                ),
              ),
            );
            });
        }),
      floatingActionButton: FloatingActionButton(onPressed: (){
       showAppbar();
      },child: Icon(Icons.add),),
    );
  }
  Future<void> showAppbar()async{
    TextEditingController namecontroller =TextEditingController();
    TextEditingController agecontroller =TextEditingController();
   await showDialog(
    context:context ,
    builder: (context)=>AlertDialog(
    title: Text('+Add Student'),
    content: SingleChildScrollView(
      child: Column(
        children: [
          TextField(
            controller: namecontroller,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              label: Text('name')
            ),
          ),
          SizedBox(height: 20,),
            TextField(
              controller: agecontroller,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              label: Text('age')
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(onPressed: (){
                 Navigator.pop(context);
              }, child: Text('cancel')),
              TextButton(onPressed: ()async{
               if(namecontroller.text.isNotEmpty&&
                agecontroller.text.isNotEmpty){
                  final save = Student(
                    name: namecontroller.text,
                    age: agecontroller.text,
                  );
                  await addStudent(save);
                  namecontroller.clear();
                  agecontroller.clear();
                  Navigator.pop(context);

                }              

              }, child: Text("save"))
            ],
          )
        ],
      ),
    ),

    ));
  }
  Future<void> showUpdate(int index ,Student student)async{
    TextEditingController namecontroller = TextEditingController(
    text: student.name
    );
    TextEditingController ageController = TextEditingController(
       text:  student.age,
    );
     await showDialog(context: context, 
     builder: (context)=>AlertDialog(
title:  const Text('Update Student'),
content: Column(
  mainAxisSize: MainAxisSize.min,
  children: [
    TextField(
      controller: namecontroller,
      decoration:const InputDecoration(
        isDense: true,
        border: OutlineInputBorder(),
        labelText: "Name"
      ),
    ),
    const SizedBox(height: 10,),
    TextField(
      controller:ageController ,
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        isDense: true,
        labelText: 'Age'
      ),      
    )
  ],
),
actions: [
TextButton(onPressed: (){

  Navigator.pop(context);
}, child: 
const Text('Cancel')),
TextButton(onPressed: ()async{
  if(namecontroller.text.isNotEmpty&&
  ageController.text.isNotEmpty
  ){
    final updatedstudent = Student(
       name :namecontroller.text,
       age: ageController.text,
    );
   await updateStudent(index, updatedstudent);
    Navigator.pop(context);
  }
}, child: const Text('Save' ))
],
     ));
  }
  
  void ShowUpdate(int index, Student student) {}
}