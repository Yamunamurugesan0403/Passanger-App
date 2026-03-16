// import 'package:flutter/material.dart';
// import 'package:passanger_app/RideFound.dart';
// class Drivernotfound extends StatefulWidget {
//   const Drivernotfound({super.key});
//
//   @override
//   State<Drivernotfound> createState() => _DrivernotfoundState();
// }
//
// class _DrivernotfoundState extends State<Drivernotfound> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         body: SingleChildScrollView(
//           padding: EdgeInsets.only(top: 50, left: 10),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 children: [
//                   IconButton(
//                     onPressed: () => Navigator.pop(context),
//                     icon:Icon(Icons.arrow_back_ios, size: 25),
//                   ),
//                   Expanded(
//                     child: Text(
//                       "Book Ride",
//                       style: TextStyle(color: Colors.black, fontSize: 25),
//                       textAlign: TextAlign.center,
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//         bottomNavigationBar: Container(
//           height: 450,
//           padding:  EdgeInsets.all(20),
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(30),
//             color: Colors.white,
//             boxShadow:  [
//               BoxShadow(
//                 blurRadius: 5,
//                 spreadRadius: 5,
//                 color: Colors.black12,
//                 offset: Offset(0, -5),
//               ),
//             ],
//           ),
//           child: Column(
//             children: [
//               Image.asset("assets/images/RiderNotFound.png",
//               height: 200,
//               width: 400,
//               alignment: Alignment.topCenter,),
//               SizedBox(height: 30,),
//
//               Text("Ride Not Found",
//               style: TextStyle(fontSize: 17),
//               ),
//
//               Text("Please try again in a few minutes",
//               style: TextStyle(color: Colors.grey,
//               fontSize: 15),
//               ),
//               SizedBox(height: 10,),
//
//               Container(
//                 height: 100,
//                 width: double.infinity,
//                 padding: EdgeInsets.all(20),
//                 child: ElevatedButton(onPressed: (){
//                   Navigator.push(context,
//                       MaterialPageRoute(
//                           builder: (_)=>
//                               RideFounded()
//                       )
//                   );
//                 },
//                     style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
//                     child: Text("Try Again",
//                     style: TextStyle(color: Colors.white,
//                     fontSize: 17),
//                     ),
//                 ),
//               )
//             ],
//           ),
//         ),
//     );
//   }
// }
