import 'package:flutter/material.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
        
          spacing: 20.0,
          children: [
            Text('Register',style: TextStyle(fontSize: 20.0,fontWeight: FontWeight.bold,color: Colors.purple,fontFamily: 'Manrope'),),
                        TextField(decoration: InputDecoration(hintText: 'First Name',hintStyle: TextStyle(fontFamily: 'Manrope',fontWeight: FontWeight.bold),border: OutlineInputBorder(borderRadius: BorderRadius.circular(15.0))),),
            TextField(decoration: InputDecoration(hintText: 'Last Name', hintStyle: TextStyle(fontFamily: 'Manrope',fontWeight: FontWeight.bold),border: OutlineInputBorder(borderRadius: BorderRadius.circular(15.0))),),
            TextField(decoration: InputDecoration(hintText: ' Password', hintStyle: TextStyle(fontFamily: 'Manrope',fontWeight: FontWeight.bold),border: OutlineInputBorder(borderRadius: BorderRadius.circular(15.0))),),
            SizedBox(width:double.infinity, height: 50.0, child: FilledButton(onPressed: (){},style: FilledButton.styleFrom(backgroundColor: Colors.purple), child: Text('Register',style: TextStyle(fontFamily: 'Manrope',fontWeight: FontWeight.bold),)),)
          ],
        ),
      )
    );
  }
}