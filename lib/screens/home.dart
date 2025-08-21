import 'package:flutter/material.dart';
import 'package:newtodoapp/constants/colors.dart';
import 'package:newtodoapp/model/todo.dart';
import 'package:newtodoapp/widgets/todo_item.dart';

class Home extends StatefulWidget {
  Home({Key? key}) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final todosList = ToDo.todoList();
  final _todoController=TextEditingController();
  List<ToDo> _foundToDo=[];
  //
  @override
  void initState(){
    _foundToDo=todosList;
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tdBGColor,
      appBar: _buildAppBar(),
      body: Stack(
        children: [
          Container(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 30, right: 30),
                    child: Container(
                      height: 40,
                      width: double.infinity,
                      padding: EdgeInsets.only(left: 10, right: 10, bottom: 5),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              onChanged:(value)=> _runFilter(value) ,
                              decoration: InputDecoration(
                                  border: InputBorder.none,
                                  hintText: "Search",
                                  hintStyle: TextStyle(
                                    color: Colors.black.withOpacity(0.2),
                                    fontSize: 20,
                                  )),
                            ),
                          ),
                          Icon(Icons.search),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 50),
                  Expanded(
                    child: ListView(
                      children: [
                        Container(
                          margin: EdgeInsets.only(bottom: 15),
                          child: Text("ALL ToDo'S",
                              style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.black)),
                        ),
                        for (ToDo todo in _foundToDo.reversed)
                          todo_item(
                            todo: todo,
                            onToDoChanged: _handleToDoChange,
                            oneDeleteItem:  _deleteToDoItem,

                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    margin: EdgeInsets.only(
                      bottom: 20,
                      right: 20,
                      left: 20,
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey,
                          offset: Offset(0.0, 0.0),
                          blurRadius: 10.0,
                          spreadRadius: 0,
                        ),
                      ],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: TextField(
                      controller: _todoController,
                      decoration: InputDecoration(
                        hintText: "Add a New ToDo Item",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),

                //create + icon
                Container(
                  margin: EdgeInsets.only(bottom: 20, right: 20),
                  child: ElevatedButton(
                    child: Text(
                      '+',
                      style: TextStyle(fontSize: 40),
                    ),
                    //butoon er style
                    style: ElevatedButton.styleFrom(
                      backgroundColor: tdBlue,
                      foregroundColor: Colors.white,
                      minimumSize: Size(60, 60),
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                    ),
                    onPressed: () {
                      _addToDoItem(_todoController.text);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  //create a function to handle the state of todo text
  void _handleToDoChange(ToDo todo){
    setState(() {
      todo.isDone=!todo.isDone;
    });

  }

  // create a delete funtion
  void _deleteToDoItem(String id){
    setState(() {
      todosList.removeWhere( (item)=> item.id==id);
    });

  }
  //create a function for add to do item
  void _addToDoItem(String toDo){
    setState(() {
      todosList.add(ToDo(
              id: DateTime.now().millisecondsSinceEpoch.toString(),
              todoText: toDo));
    });
 _todoController.clear();
  }

  //run filter function
  void _runFilter(String enteredKeyword){
  List<ToDo> result=[];
  if(enteredKeyword.isEmpty){
     result=todosList;
  }
  else{
    result=todosList
        .where((item)=> item.todoText!
        .toLowerCase()
        .contains(enteredKeyword.toLowerCase())).toList() ;
  }
  setState(() {
    _foundToDo=result;
  });
  }
// app bar function ke alada kore dichi
  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: tdBGColor,
      elevation: 0,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(Icons.menu, color: tdBlack, size: 30),
          //for profile pic
          Container(
            height: 42,
            width: 40,
            child: ClipOval(
                child: Image.asset(
              'assets/images/porfile.jpg',
              fit: BoxFit.cover,
            )),
          )
        ],
      ),
    );
  }
}
