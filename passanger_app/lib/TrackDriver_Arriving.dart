
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:passanger_app/TrackDriver_Arrived.dart';
import 'package:passanger_app/current_location.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
class Track_Driver extends StatefulWidget {
  const Track_Driver({super.key});

  @override
  State<Track_Driver> createState() => _Track_DriverState();
}
class _Track_DriverState extends State<Track_Driver> {
  @override
  void initState(){
    super.initState();
    Future.delayed(Duration(seconds: 3),(){
      Navigator.push(context, MaterialPageRoute(builder: (_)=>Arrived())
      );
    }
    );
  }
  @override
  Widget build(BuildContext context) {
final phoneProvider = Provider.of<PhoneProvider>(context, listen: false);
  
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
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
                  Text("Driver is Arriving...",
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
                      SizedBox(width: 120,),
                     
                      GestureDetector(
                        onTap: (){
                          Provider.of<PhoneProvider>(context,listen:false)
                          .makePhoneCall("9876543210");
                        },
                        child: CircleAvatar(
                      radius: 25,
                          child: Icon(Icons.call,
                          color: Colors.orange,),
                        ),

                      )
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
                child: ElevatedButton(onPressed: (){   
                  showDialog(context: context,
                  builder: (context){
                    return AlertDialog(
                      title: Text("Cancel Ride"),
                      content: Text("Are you sure you want to cancel the ride?"),
                      actions: [
                        TextButton(onPressed: (){
                          Navigator.pop(context);
                        },
                        child: Text("No",
                        style: TextStyle(color: Colors.grey)
                        )
                        ),

                        TextButton(onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (_)=>CurrentLocation()
                          )
                          );
                        },
                        child: Text("Yes",
                        style: TextStyle(color: Colors.orange)
                        )
                        )
                      ],
                    );
                  }
                  );
                },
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


class PhoneProvider extends ChangeNotifier {
  bool _isCalling = false;
  String _currentNumber = '';

  bool get isCalling => _isCalling;
  String get currentNumber => _currentNumber;

  Future<void> makePhoneCall(String phoneNumber) async {
    final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);

    try {
      if (await canLaunchUrl(phoneUri)) {
        _isCalling = true;
        _currentNumber = phoneNumber;
        notifyListeners();

        await launchUrl(phoneUri);

        _isCalling = false;
        notifyListeners();
      } else {
        debugPrint('Could not launch phone call to $phoneNumber');
      }
    } catch (e) {
      _isCalling = false;
      notifyListeners();
      debugPrint('Error making phone call: $e');
    }
  }
}
