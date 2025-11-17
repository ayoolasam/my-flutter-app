import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:samu_lite/features/auth/login_page.dart';
import 'package:samu_lite/features/auth/register.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView (
        child: Container(
          padding: EdgeInsets.all(20.0),
          child: Column(
            spacing: 20.0,
            children: [
              Lottie.asset('assets/lotties/Welcome.json',height: 300.0),
              SizedBox(
                height: 50.0,
                width: double.infinity,
                child: FilledButton(onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) {
                    return Register();
                  },));
                },style:FilledButton.styleFrom(backgroundColor: Colors.purple,
                ), child:Text('Get Started',style: TextStyle(fontFamily: 'Manrope',fontWeight:FontWeight.bold),)),
              ),
                 SizedBox(
                  height: 50.0,
                  width: double.infinity,
                   child: FilledButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) {
                      return LoginPage();
                    },));
                   },style:FilledButton.styleFrom(
                    backgroundColor: Colors.purple
                   ), child:Text('Login',style: TextStyle(fontFamily: 'Manrope',fontWeight: FontWeight.bold))),
                 ),
        
        
            ],
          ),
        ),
      ),
    );
  }
}