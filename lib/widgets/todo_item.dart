import 'package:flutter/material.dart';
import 'package:newtodoapp/constants/colors.dart';
import 'package:newtodoapp/model/todo.dart';

class todo_item extends StatelessWidget {
  final ToDo todo;
  final onToDoChanged;
  final oneDeleteItem;

  const todo_item({Key? key,required this.todo,required this.onToDoChanged,required this.oneDeleteItem}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
       child: ListTile(
         onTap: () {
           //print("Clicked on the ToDo item");
           onToDoChanged(todo);
         },
         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20) ),
         tileColor: Colors.white,
         contentPadding: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
         leading:Icon(
             todo.isDone? Icons.check_box: Icons.check_box_outline_blank,
             color: tdBlue) ,

         title: Text(
         todo.todoText!,style: TextStyle(
           fontSize: 16,
           color:tdBlack,
           decoration: todo.isDone? TextDecoration.lineThrough: null,
         ),
           
         ),
         trailing: Container(
           padding: EdgeInsets.all(0),
           margin: EdgeInsets.symmetric(vertical: 12),
           height:35,
           width:30,
           decoration: BoxDecoration(
             color: tdRed,
             borderRadius: BorderRadius.circular(5),
           ),
           child:
           IconButton(
             padding: EdgeInsets.only(bottom: 1),
              color: Colors.white,
               iconSize: 18,
               icon: Icon(Icons.delete),
               onPressed:() {
               //print("Clicked on The delete Icon");
                 oneDeleteItem(todo.id);
               },


           ),

         ),
       ),
    );
  }
}
