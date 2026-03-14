import 'package:flutter/material.dart';
import 'package:hive_project/homepage2.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Homepage1 extends StatefulWidget {
  const Homepage1({super.key});

  @override
  State<Homepage1> createState() => _Homepage1State();
}

class _Homepage1State extends State<Homepage1> {
  final _name =TextEditingController();
  final _email =TextEditingController();
  final _pass =TextEditingController();

  String? name;
  String? email;
  String? password;

  @override
  
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        backgroundColor: Colors.pink,
      ),
      backgroundColor: Colors.pink[100],
      body: Center(
        child: Container(
         
          decoration: BoxDecoration(
            borderRadius:BorderRadius.circular(10),color: Colors.pink[50]
          ),
             width: 300,
             height: 450,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                
                Text('Register Now',style: TextStyle(color: Colors.pink[300],fontSize: 23,fontStyle: FontStyle.italic),),
                SizedBox(height: 20,),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    controller: _name,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      label: Text('name')
                    ),
                  ),
                ),
                SizedBox(height: 20,),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    controller: _email,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      label: Text('email')
                    ),
                  ),
                ),
                 SizedBox(height: 20,),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    controller: _pass,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      label: Text("password")
                    ),
                  ),
                ),
                SizedBox(height: 30,),
                ElevatedButton(onPressed: ()async{
                  if(_name.text.isEmpty||
                  _email.text.isEmpty||
                  _pass.text.isEmpty){
                       ScaffoldMessenger.of(context).
                       showSnackBar(SnackBar(content: Text('fill the column'))
                       );
                      return;
                  }
                  try{
                    final prefs = await SharedPreferences.getInstance();
                    prefs.setString('name',_name.text );
                    prefs.setString('email', _email.text);
                    prefs.setString('pass', _pass.text);
                    prefs.setBool('login', true);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('successfully login'))
                    );
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Homepage2(),
                    )
                    );
                    
                  }catch(e){
                    ScaffoldMessenger.of(context).
                    showSnackBar(SnackBar(content: Text('something went wrong!'))
                    );
                  }

                }, child: Text('login'))

              ],
            ),
          ),
        ),
      )
    );
  }
}