import 'package:flutter/material.dart';
import 'package:passanger_app/current_location.dart';
class notification extends StatefulWidget {
  const notification({super.key});

  @override
  State<notification> createState() => _notificationState();
}

class _notificationState extends State<notification> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundColor: Colors.grey.shade100,
              radius: 50,
              child: Icon(Icons.location_on_outlined,
                size: 40,
                color: Colors.orange,),
            ),
            SizedBox(height: 10,),
            Text('Enable Notification Access',
              style: TextStyle(color: Colors.black,
                  fontSize: 20),
            ),
            SizedBox(height: 15,),
            Text('Enable notification to receive real-time updates on your \n ride status , driver arrivals.',
              style: TextStyle(color: Colors.grey,
                  fontSize: 10),
              textAlign: TextAlign.center,
            )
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
                  Navigator.pushReplacement(context, MaterialPageRoute(builder:
                      (_)=>CurrentLocation()));
                },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange
                    ),
                    child:Text('Allow Notification',
                      style: TextStyle(color: Colors.white,
                      ),
                ),
              ),
              ),
              SizedBox(height: 20,),
              TextButton(onPressed: (){},
                  child: Text('Maybe Later',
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
