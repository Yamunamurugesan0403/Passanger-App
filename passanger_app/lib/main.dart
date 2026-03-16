
import 'package:flutter/material.dart';
import 'package:passanger_app/add%20Card.dart';
import 'package:passanger_app/authendication/create_account.dart';
import 'package:passanger_app/authendication/passwordreset_page.dart';
import 'package:passanger_app/authendication/signIn_page.dart';
import 'package:passanger_app/bookRide1.dart';
import 'package:passanger_app/book_a_ride.dart';
import 'package:passanger_app/current_location.dart';
import 'package:passanger_app/destination.dart';
import 'package:passanger_app/front_page.dart';
import 'package:passanger_app/location.dart';
import 'package:passanger_app/payment.dart';
import 'package:passanger_app/pickup.dart';
import 'package:passanger_app/profile.dart';
import 'package:passanger_app/ShareContact.dart';
import 'package:passanger_app/savedPlaces.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
      ChangeNotifierProvider(
          create: (_)=>AuthController()),
      ChangeNotifierProvider(
          create: (_)=>accountController()),
        ChangeNotifierProvider(
            create: (_)=>profileController()),
        ChangeNotifierProvider(
            create: (_)=>ResetPasswordController()),
        ChangeNotifierProvider(
            create: (_)=>locationController()),
        ChangeNotifierProvider(
            create: (_)=>BoxController()),
        ChangeNotifierProvider(
            create: (_)=>ZoomProvider()),
        ChangeNotifierProvider(
            create: (_)=>CheckBoxController()),
        ChangeNotifierProvider(
            create: (_)=>placesController()),
        ChangeNotifierProvider(
            create: (_)=>RideSchedulingProvider()),
        ChangeNotifierProvider(
            create: (_)=>VehicleProvider()),
        ChangeNotifierProvider(
            create: (_)=>PaymentController()),
        ChangeNotifierProvider(
            create: (_)=>CardProvider()),
        ChangeNotifierProvider(
            create: (_)=>RideController()),
        ChangeNotifierProvider(
            create: (_)=>locationController()),

    ],
      child: MyApp(),
  )
  );
}
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
  }

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        fontFamily: "Merriweather"
      ),

      debugShowCheckedModeBanner: false,
      home: frontpage(
      ),
    );
  }
}
