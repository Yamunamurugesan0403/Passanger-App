import 'dart:async';

import 'package:flutter/material.dart';
import 'package:passanger_app/Welcome_page.dart';

class frontpage extends StatefulWidget {
  const frontpage({super.key});

  @override

  State<frontpage> createState() => _frontpageState();
}
class _frontpageState extends State<frontpage> {
  @override
  void initState(){
    super.initState();
    Timer(Duration(seconds: 5),(){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) =>welcome_page()),
      );
    });
  }
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[400],
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 50,
              child: Icon(Icons.local_taxi,size: 50,),
            ),

            SizedBox(height: 10,),

            Text('Taxi Booking',style: TextStyle(fontSize: 15,
              color: Colors.white,fontWeight: FontWeight.bold

            ),
            )
          ],

        ),
      ),
    );
  }
}
