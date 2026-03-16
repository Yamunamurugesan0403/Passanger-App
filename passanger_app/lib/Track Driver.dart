import 'dart:nativewrappers/_internal/vm/lib/async_patch.dart';

import 'package:flutter/material.dart';
class Track_Driver extends StatefulWidget {
  const Track_Driver({super.key});

  @override
  State<Track_Driver> createState() => _Track_DriverState();
}

class _Track_DriverState extends State<Track_Driver> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            /// HEADER
            Padding(
              padding:EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.arrow_back),
                  ),
                  Expanded(
                    child: Text(
                      "Book Ride",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(width: 40)
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
      height: 400,
      padding: EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            spreadRadius: 5,
            blurRadius: 10,
            color: Colors.black12,
            offset: Offset(0, -5),
          )
        ],
      ),
        child: Container(
          padding: EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Driver is Ariving...",
                  style: TextStyle(fontSize: 17),
                  ),
                  Text("5 Min Away",
                  style: TextStyle(color: Colors.grey,
                  fontSize: 15),)
                ],
              ),
              SizedBox(height: 10,),
              Divider(height: 5,),
              SizedBox(height: 10,),
              Column(
                children: [
                  Row(
                    children: [

                      CircleAvatar(
                        radius: 25,
                      ),

                      SizedBox(width: 20,),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Jenny Wilson",
                          style: TextStyle(fontSize: 17),
                          ),
                          Text("Sedan",
                          style: TextStyle(color: Colors.grey,
                          fontSize: 15),
                          ),
                        ],
                      ),
                      SizedBox(width: 50,),
                      CircleAvatar(
                        radius: 25,
                        child: IconButton(onPressed: (){},
                            icon: Icon(Icons.message,
                              color: Colors.orange,)
                        ),
                      ),
                      SizedBox(width: 20,),
                      CircleAvatar(
                        radius: 25,
                        child: IconButton(onPressed: (){},
                            icon: Icon(Icons.call,
                              color: Colors.orange,)
                        ),
                      ),
                    ],
                  )
                ],
              ),

              SizedBox(height: 20,),
              Divider(height: 5,),
              SizedBox(height: 20,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Text("Rate per",
                      style: TextStyle(color: Colors.grey,
                      fontSize: 15)
                        ),
                      Text("\$1.25",style: TextStyle(fontSize: 17),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text("Car Number",
                          style: TextStyle(color: Colors.grey,
                              fontSize: 15)
                      ),
                      Text("GR 678-UVWX",style: TextStyle(fontSize: 17),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text("No.of Seats",
                          style: TextStyle(color: Colors.grey,
                              fontSize: 15)
                      ),
                      Text("4 Seats",style: TextStyle(fontSize: 17),
                      ),
                    ],
                  ),
                ],
              ),
              
              SizedBox(height: 30,),
              
              Container(
                height: 80,
                width: double.infinity,
                padding: EdgeInsets.all(20),
                child: ElevatedButton(onPressed: (){},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange
                    ),
                    child: Text("Cancel Ride",
                    style: TextStyle(color: Colors.white,
                    fontSize: 17)
                      )
                ),
              )
            ],
          ),
          
        ),
      ),
    );
  }
}
