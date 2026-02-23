import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:myapp/pages/Todolist.dart';
import 'package:myapp/pages/dialog_box.dart';

List Todolists = [
  ["Learn HTML", false],
  ["Learn Flutter", false],
];

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('todos');
  final box = Hive.box('todos');
  final saved = box.get('list');
  if (saved != null) {
    Todolists = List.from(saved);
  }
  runApp(MaterialApp(home: MyApp(), debugShowCheckedModeBanner: false));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _controller = TextEditingController();
  void CheckboxChange(bool? value,int index){
    setState(() {
      Todolists[index][1]=!Todolists[index][1];
      Hive.box('todos').put('list', Todolists);
    });
  }
  void floatFun(){
    setState(() {
      showDialog(context: context, builder: (context){return DialogBox(controller: _controller, onSave: () {
        setState(() {
          Todolists.add([_controller.text,false]);
          Hive.box('todos').put('list', Todolists);
        });
        _controller.clear();
        Navigator.of(context).pop();
      });});
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return MyappMain();
      
    
  }
  Widget MyappMain() {
    return Scaffold(
      appBar: AppBar(
        title: Text('TO DO'),
        titleTextStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        centerTitle: true,
        backgroundColor: Colors.yellow,
      ),
      floatingActionButton: FloatingActionButton(onPressed: floatFun, child: Icon(Icons.add), backgroundColor: Colors.yellow,),
      backgroundColor: Colors.yellow[200],
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView.builder(itemCount: Todolists.length, itemBuilder: (context, index) {
          return Todolist(
            isDone: Todolists[index][1],
            TextData: Todolists[index][0],
            onChanged: (value) => CheckboxChange(value, index),
            onDelete: () {
              setState(() {
                Todolists.removeAt(index);
                Hive.box('todos').put('list', Todolists);
              });
            },
          );
        }),
      ),
    );
  }
}