import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:passanger_app/Add_Card.dart';
import 'package:passanger_app/Add_address.dart';
import 'package:passanger_app/Active_Bookings.dart';
import 'package:passanger_app/Emergency_contact.dart';
import 'package:passanger_app/ManageAddress.dart';
import 'package:passanger_app/Password_Manager.dart';
import 'package:passanger_app/Profile.dart';
import 'package:passanger_app/Ratings.dart';
import 'package:passanger_app/Searching_Ride.dart';
import 'package:passanger_app/TrackDriver_Arrived.dart';
import 'package:passanger_app/TrackDriver_Arriving.dart';
import 'package:passanger_app/Wallet.dart';
import 'package:passanger_app/Your_Profile.dart';
import 'package:passanger_app/authendication/create_account.dart';
import 'package:passanger_app/authendication/passwordreset_page.dart';
import 'package:passanger_app/authendication/signIn_page.dart';
import 'package:passanger_app/BookRide1.dart';
import 'package:passanger_app/Book_a_ride.dart';
import 'package:passanger_app/current_location.dart';
import 'package:passanger_app/Destination.dart';
import 'package:passanger_app/Front_page.dart';
import 'package:passanger_app/Location.dart';
import 'package:passanger_app/payment.dart';
import 'package:passanger_app/Pickup.dart';
import 'package:passanger_app/Complete_profile.dart';
import 'package:passanger_app/ShareContact.dart';
import 'package:passanger_app/savedPlaces.dart';
import 'package:provider/provider.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      supportedLocales: [Locale('en'), Locale('ta')], 
      path: 'assets/translations',                    
      fallbackLocale: Locale('en'),                   
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthController()),
          ChangeNotifierProvider(create: (_) => accountController()),
          ChangeNotifierProvider(create: (_) => ProfileController()),
          ChangeNotifierProvider(create: (_) => ResetPasswordController()),
          ChangeNotifierProvider(create: (_) => locationController()),
          ChangeNotifierProvider(create: (_) => BoxController()),
          ChangeNotifierProvider(create: (_) => ZoomProvider()),
          ChangeNotifierProvider(create: (_) => CheckBoxController()),
          ChangeNotifierProvider(create: (_) => placesController()),
          ChangeNotifierProvider(create: (_) => SchedulingProvider()),
          ChangeNotifierProvider(create: (_) => RideController()),
          ChangeNotifierProvider(create: (_) => PaymentController()),
          ChangeNotifierProvider(create: (_) => CardProvider()),
          ChangeNotifierProvider(create: (_) => VehicleProvider()),
          ChangeNotifierProvider(create: (_) => TimerProvider()),
          ChangeNotifierProvider(create: (_) => RatingProvider()),
          ChangeNotifierProvider(create: (_) => BottomNavController()),
          ChangeNotifierProvider(create: (_) => PhoneProvider()),
          ChangeNotifierProvider(create: (_) => CallProvider()),
          ChangeNotifierProvider(create: (_) => BookingProvider()),
          ChangeNotifierProvider(create: (_) => WalletProvider()),
          ChangeNotifierProvider(create: (_) => ProfileProvider()),
          ChangeNotifierProvider(create: (_) => MyProfileProvider()),
          ChangeNotifierProvider(create: (_) => PasswordManagerProvider()),
          ChangeNotifierProvider(create: (_) => ManageAddressProvider()),
          ChangeNotifierProvider(create: (_) => AddAddressProvider()),
          ChangeNotifierProvider(create: (_) => LangProvider()), 
          ChangeNotifierProvider(create: (_)=>EmergencyProvider())
        ],
        child: MyApp(),
      ),
    ),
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
      
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,

      theme: ThemeData(fontFamily: "Merriweather"),
      debugShowCheckedModeBanner: false,
      home: frontpage(),
    );
  }
}