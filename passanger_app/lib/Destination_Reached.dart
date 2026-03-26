import 'package:flutter/material.dart';
import 'package:passanger_app/Pay_cash.dart';
import 'package:passanger_app/payment.dart';
class Reached extends StatefulWidget {
  const Reached({super.key});

  @override
  State<Reached> createState() => _ReachedState();
}

class _ReachedState extends State<Reached> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [

            /// HEADER
            Padding(
              padding:EdgeInsets.symmetric(horizontal:15,vertical:10),
              child: Row(
                children: [

                  IconButton(
                    onPressed: (){
                      Navigator.pop(context);
                    },
                    icon:Icon(Icons.arrow_back),
                  ),

                  Expanded(
                    child: Text(
                      "Arrived at Destination",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize:20,
                          fontWeight: FontWeight.bold
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        height: 300,
        padding: EdgeInsets.only(top: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              spreadRadius: 10,
              blurRadius: 5,
              offset: Offset(0, -5)
            )
          ]
        ),
        child: Column(
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.orange,
              child: Icon(Icons.check,
                size: 40,
                color: Colors.white,),
            ),
            SizedBox(height: 15,),
            
            Text("Arrived at Destination",
            style: TextStyle(fontSize: 18,
            fontWeight: FontWeight.bold),
            ),
            
            SizedBox(height: 10,
            ),
            
            Text("6391 Elgin St.celina,Delawa...",
            style: TextStyle(color: Colors.grey,
            fontSize: 15),
            ),
            SizedBox(height: 20,),
            SizedBox(height: 50,
            width: 400,
            child: ElevatedButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (_)=>Pay()));
            },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                child: Text("Pay cash \$12.5",
                  style: TextStyle(color: Colors.white,
                  fontSize: 18),)
            ) ,
            ),
          ]
        ),

      ),
    );
  }
}
