import 'package:flutter/material.dart';
import 'package:passanger_app/Destination_Reached.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:provider/provider.dart';
class Arrived extends StatefulWidget {
  const Arrived({super.key});

  @override
  State<Arrived> createState() => _ArrivedState();
}

class _ArrivedState extends State<Arrived> {

  void initState(){
    super.initState();
    Future.delayed(Duration(seconds: 3),(){
      Navigator.push(context, MaterialPageRoute(builder: (_)=>Reached())
      );
    }
    );
  }
  @override
  Widget build(BuildContext context) {
    final callProvider = Provider.of<CallProvider>(context, listen: false);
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
        height: 550,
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
                  Text("Driver Arrived",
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
                          Provider.of<CallProvider>(context,listen:false)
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

              Container(
                margin:  EdgeInsets.symmetric(horizontal: 20),
                padding:  EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Column(
                      children: [

                        Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border:
                            Border.all(color: Colors.black, width: 3),
                          ),
                        ),

                        SizedBox(
                          height: 35,
                          child: Column(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                            children: List.generate(
                              5,
                                  (index) => Container(
                                width: 2,
                                height: 4,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ),

                        Icon(Icons.location_on,
                            color: Colors.orange, size: 25),
                      ],
                    ),

                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Row(
                            children: [

                              Expanded(
                                child: Text(
                                  "6391 Elgin St. Celina, Delaware",
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),

                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade300,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child:  Text(
                                  "OTP-8546",
                                  style: TextStyle(fontSize: 12),
                                ),
                              )
                            ],
                          ),

                          SizedBox(height: 12),

                          Text(
                            "1901 Thornridge Cir. Shiloh",
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    )
                  ],
                ),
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

class CallProvider extends ChangeNotifier {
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

