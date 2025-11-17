import 'package:flutter/material.dart';
import 'package:samu_lite/features/home/widget_tree.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
        
          spacing: 20.0,
          children: [
            Text('LOGIN',style: TextStyle(fontSize: 20.0,fontWeight: FontWeight.bold,color: Colors.purple,fontFamily: 'Manrope'),),
            TextField(decoration: InputDecoration(hintText: 'Enter Your Email',hintStyle: TextStyle(fontFamily: 'Manrope',fontWeight: FontWeight.bold),  border: OutlineInputBorder(borderRadius: BorderRadius.circular(15.0))),),
            TextField(decoration: InputDecoration(hintText: 'Enter Your Password',hintStyle: TextStyle(fontFamily: 'Manrope',fontWeight: FontWeight.bold),border: OutlineInputBorder(borderRadius: BorderRadius.circular(15.0))),),
            SizedBox(width:double.infinity, height: 50.0, child: FilledButton(onPressed: (){
              Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) {
                return WidgetTree();
              },), (route) {
              return  false;
              },);
            },style: FilledButton.styleFrom(backgroundColor: Colors.purple),child: Text('Login',style: TextStyle(fontFamily: 'Manrope',fontWeight: FontWeight.bold),)),)
          ],
        ),
      )
    );
  }
}