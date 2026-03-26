import 'package:flutter/material.dart';
import 'package:passanger_app/Notification_access.dart';
import 'package:provider/provider.dart';
import 'package:geolocator/geolocator.dart';

import 'Location.dart';
class Location extends StatefulWidget {
  const Location({super.key});

  @override
  State<Location> createState() => _LocationState();
}

class _LocationState extends State<Location> {
  @override
  Widget build(BuildContext context) {
    final auth=context.watch<locationController>();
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
           Text('Enable Location Access',
           style: TextStyle(color: Colors.black,
           fontSize: 20),
           ),
            SizedBox(height: 18,),
            Text('To ensure a seamless and efficient experience , allow us \n access to your location.',
            style: TextStyle(color: Colors.grey,
            fontSize: 12),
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
                  child: ElevatedButton(onPressed: ()async {
                   final locationProvider=
                       Provider.of<locationController>(
                           context, listen: false
                       );
                   await locationProvider.getLocation();
                   if(locationProvider.currentPosition != null){
                     Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>
                     notification()));
                   }
                  },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange
                      ),
                      child:Text('Allow Location Access',
                      style: TextStyle(color: Colors.white,
                      ),
                      )
                  ),
                ),
                SizedBox(height: 20,),
                TextButton(onPressed: (){
                  Navigator.pushReplacement(context, MaterialPageRoute(
                      builder: (_)=>
                          notification()
                  )
                  );
                },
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

class locationController extends ChangeNotifier {

  Position? _currentPosition;
  bool _isLoading = false;

  Position? get currentPosition => _currentPosition;
  bool get isLoading => _isLoading;

  Future<void> getLocation() async {

    _isLoading = true;
    notifyListeners();

    //  Check location service ON or OFF
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {

      await Geolocator.openLocationSettings();
      _isLoading = false;
      notifyListeners();
      return;
    }

    //Check permission
    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    //  If user clicked "Don't Allow"
    if (permission == LocationPermission.denied) {
      _isLoading = false;
      notifyListeners();
      return;
    }

    // If permanently denied
    if (permission == LocationPermission.deniedForever) {
      await Geolocator.openAppSettings();
      _isLoading = false;
      notifyListeners();
      return;
    }

    //  Get location directly if everything OK
    _currentPosition = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    _isLoading = false;
    notifyListeners();
  }
}