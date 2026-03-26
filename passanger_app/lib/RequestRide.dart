import 'package:flutter/material.dart';
import 'package:passanger_app/DriverFound.dart';
import 'package:passanger_app/DriverNotFound.dart';

class RideFounded extends StatefulWidget {
  const RideFounded({super.key});

  @override
  State<RideFounded> createState() => _RideFoundedState();
}

class _RideFoundedState extends State<RideFounded> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      body: SafeArea(
        child: Column(
          children: [

            /// HEADER
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon:Icon(Icons.arrow_back),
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

            const Spacer(), // pushes bottom panel down
          ],
        ),
      ),

      /// BOTTOM PANEL
      bottomNavigationBar: Container(
        height: 320,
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

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// TOP TEXT
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children:[
                Text(
                  "Ride Found",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                Text(
                  "5 min Away",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 15,
                  ),
                )
              ],
            ),

            SizedBox(height: 10),
            Divider(),
             SizedBox(height: 10),

            /// DRIVER DETAILS
            Row(
              children: [

                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.orange,
                  child: Icon(Icons.person,color: Colors.white),
                ),

                SizedBox(width: 12),

                /// DRIVER INFO
                 Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Jenny Wilson",
                      style: TextStyle(fontSize: 18),
                    ),

                    Text(
                      "Sedan (4 Seater)",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 15,
                      ),
                    )
                  ],
                ),

                Spacer(),

                /// PRICE
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text.rich(
                      TextSpan(
                        text: "\$1.25/",
                        style: TextStyle(fontSize: 18),
                        children: [
                          TextSpan(
                            text: "Per mile",
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 15,
                            ),
                          )
                        ],
                      ),
                    ),

                    SizedBox(height: 5),

                    Text(
                      "GR 678-UVWX",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 15,
                      ),
                    )
                  ],
                ),
              ],
            ),

            Spacer(),
            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder:
                          (_)=>Drivernotfound()
                      )
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child:Text(
                  "Request Ride",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
