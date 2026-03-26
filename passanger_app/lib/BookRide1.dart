import 'package:flutter/material.dart';
import 'package:passanger_app/ShareContact.dart';
import 'package:provider/provider.dart';
import 'package:flutter/cupertino.dart';

class ScheduleRide extends StatefulWidget {
  const ScheduleRide({super.key});

  @override
  State<ScheduleRide> createState() => _ScheduleRideState();
}

class _ScheduleRideState extends State<ScheduleRide> {
  @override
  Widget build(BuildContext context) {
    final rideProvider = context.watch<SchedulingProvider>();

    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.only(top: 50, left: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon:Icon(Icons.arrow_back_ios, size: 25),
                ),
                Expanded(
                  child: Text(
                    "Book Ride",
                    style: TextStyle(color: Colors.black, fontSize: 25),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        height: 580,
        padding:  EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: Colors.white,
          boxShadow:  [
            BoxShadow(
              blurRadius: 5,
              spreadRadius: 5,
              color: Colors.black12,
              offset: Offset(0, -5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Schedule Ride",
                  style: TextStyle(color: Colors.black, fontSize: 16),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(context,
                        MaterialPageRoute(
                            builder: (_)=>
                                RideNow()));
                  },
                  child:  Text(
                    "RIDE NOW",
                    style: TextStyle(color: Colors.orange, fontSize: 12),
                  ),
                ),
              ],
            ),
             SizedBox(height: 10),
             Divider(height: 3, thickness: 1, color: Colors.grey),
            SizedBox(height: 10),

            SizedBox(
              height: 380,
              width: double.infinity,
              child: CupertinoTheme(
                data:  CupertinoThemeData(
                  primaryColor: Colors.orange,
                  textTheme: CupertinoTextThemeData(
                    dateTimePickerTextStyle: TextStyle(
                      fontSize: 22,
                      color: Colors.black,
                    ),
                  ),
                ),
                child: CupertinoDatePicker(
                        minimumDate: DateTime.now(),  // Can't book in the past
                      maximumDate: DateTime.now().add(Duration(days: 30)), // Book up to 30 days ahead
                      initialDateTime: rideProvider.selectedDateTime,
                        mode: CupertinoDatePickerMode.dateAndTime,
                          use24hFormat: false,
                      onDateTimeChanged: (DateTime newDateTime) {
                rideProvider.updateDateTime(newDateTime);
                },
                 ),
              ),
            ),

           SizedBox(height: 12),

            SizedBox(
              height: 50,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {

                  ScaffoldMessenger.of(context).showSnackBar(
                     SnackBar(
                      content: Text("Your Booking Time was Confirmed,click ride now"),
                      backgroundColor: Colors.orange,
                      duration: Duration(seconds: 3),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                ),
                child: Text(
                  "Confirm",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class SchedulingProvider extends ChangeNotifier {
  DateTime _selectedDateTime = DateTime.now();

  DateTime get selectedDateTime {
    final now = DateTime.now();
    // Always return a valid time >= now
    return _selectedDateTime.isBefore(now) ? now : _selectedDateTime;
  }

  void updateDateTime(DateTime newDateTime) {
    _selectedDateTime = newDateTime;
    notifyListeners();
  }
}