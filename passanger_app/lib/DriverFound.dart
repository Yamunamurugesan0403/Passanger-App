import 'package:flutter/material.dart';
import 'package:passanger_app/E-Receipt.dart';
import 'package:passanger_app/TrackDriver_Arriving.dart';
class Accept extends StatefulWidget {
  const Accept({super.key});

  @override
  State<Accept> createState() => _AcceptState();
}

class _AcceptState extends State<Accept> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(padding: EdgeInsetsGeometry.only(left: 10,top: 10),
          child: Row(
            children: [
              IconButton(onPressed: (){
                Navigator.pop(context);
              },
                  icon: Icon(Icons.arrow_back))
            ],
          ),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.orange,
                    radius: 35,
                    child: Icon(Icons.check,
                      size: 45,
                      color: Colors.white,),
                  ),
                  SizedBox(height: 10,),
                  Text('Congratulations! Ride \n Accepted by Jenny',
                    style: TextStyle(color: Colors.black,
                        fontSize: 20),
                  ),
                  SizedBox(height: 15,),
                  Text("Your ride Boocked Successfully, \n You can check your booking on the 'Bookings",
                    style: TextStyle(color: Colors.grey,
                        fontSize: 10),
                    textAlign: TextAlign.center,
                  )
                ],
              )
            ),
          ),
        ],
      ),
    ),
      bottomNavigationBar: Container(
          height: 200,
          width: double.infinity,
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(
                  top: Radius.circular(30)
              ),
              shape: BoxShape.rectangle,
              boxShadow: [
                BoxShadow(
                    color: Colors.black26,
                    blurRadius: 15,
                    spreadRadius: 5,
                    offset: Offset(0, -5)
                )
              ]
          ),
          padding: EdgeInsets.all(20),
          child:
          Column(
            children: [
              SizedBox(
                height: 50,
                width: double.infinity,
                child: ElevatedButton(onPressed: (){
                  Navigator.push(context,
                      MaterialPageRoute(
                          builder: (_)=>
                              E_receipt()
                      )
                  );
                },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange
                  ),
                  child:Text('View E-Receipt',
                    style: TextStyle(color: Colors.white,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20,),
              TextButton(onPressed: (){
                Navigator.push(context,
                    MaterialPageRoute(
                        builder: (_)=>
                            Track_Driver()
                    )
                );
              },
                  child: Text('Track Driver',
                    style: TextStyle(
                        color: Colors.orange
                    ),
                  )
              )
            ],
          )


      ),
    );
  }
}
