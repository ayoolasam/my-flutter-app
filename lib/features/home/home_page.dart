import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return  Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
        children: [
   Container(
    padding: EdgeInsets.all(10.0),
    height: 200.0,
    width: double.infinity,
decoration: BoxDecoration(borderRadius: BorderRadius.circular(20.0),color: Colors.purple,border:Border.all(color: Colors.black,width: 2.0) ),
child: Text('Welcome Samuel!',style: TextStyle(fontFamily:'Manrope',fontSize: 30.0,color: Colors.white,fontWeight: FontWeight.bold),),
   )
        
        ],
        ),
      );
  }
}