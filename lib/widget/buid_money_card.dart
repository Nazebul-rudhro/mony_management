import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
class BuildMoneyCard extends StatelessWidget{
  final String title;
  final double value;
  final Color ? color;
  const BuildMoneyCard({super.key, required this.title, required this.value, this.color = Colors.green});
  @override
  Widget build(BuildContext context) {
   return Expanded(
   child: Padding(
     padding: EdgeInsets.all(5.00),
     child: Card(
       color:color ?? Colors.green ,
       child: Padding(
         padding: EdgeInsets.symmetric(horizontal: 20, vertical: 25),
         child: Column(
           children: [
             Text(title, style: TextStyle(color: Colors.white, fontSize: 18),),

             Text(value.toString(),style: TextStyle(color: Colors.white, fontSize: 18),)
           ],
         ),
       ),
     ),
   ),
   );

}}