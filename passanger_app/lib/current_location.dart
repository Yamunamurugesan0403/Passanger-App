import 'package:flutter/material.dart';
import 'package:passanger_app/BookRide1.dart';
import 'package:passanger_app/Book_a_ride.dart';
import 'package:passanger_app/Active_Bookings.dart';
import 'package:passanger_app/Destination.dart';
import 'package:passanger_app/Pickup.dart';
import 'package:passanger_app/Profile.dart';
import 'package:passanger_app/Wallet.dart';
import 'package:provider/provider.dart';
import 'package:easy_localization/easy_localization.dart';

class CurrentLocation extends StatefulWidget {
  const CurrentLocation({super.key});

  @override
  State<CurrentLocation> createState() => _CurrentLocationState();
}

class _CurrentLocationState extends State<CurrentLocation> {

  @override
  Widget build(BuildContext context) {

    final boxController = context.watch<BoxController>();
    final navController = context.watch<BottomNavController>();

    return Scaffold(

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: TextFormField(
            decoration: InputDecoration(
              hintText: "current_location".tr(),
              prefixIcon: Icon(Icons.circle, size: 12, color: Colors.orange),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
          ),
        ),
      ),

      bottomNavigationBar: Container(
        height: 420,
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -4))
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ── Where to + Manage ──────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "where_to".tr(),
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  "manage".tr(),
                  style: TextStyle(
                    color: Colors.orange,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),

            // ── Horizontal Cards ───────────────────────────────
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [

                  // Destination
                  GestureDetector(
                    onTap: () {
                      context.read<BoxController>().selectBox(0);
                      Navigator.push(context,
                          MaterialPageRoute(builder: (_) => Destination()));
                    },
                    child: Container(
                      height: 200,
                      width: 150,
                      margin: EdgeInsets.only(right: 15),
                      decoration: BoxDecoration(
                        color: boxController.selectedIndex == 0
                            ? Colors.orange
                            : Colors.grey[100],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 25,
                            backgroundColor: boxController.selectedIndex == 0
                                ? Colors.white
                                : Colors.black,
                            child: Icon(Icons.location_on,
                                color: boxController.selectedIndex == 0
                                    ? Colors.orange
                                    : Colors.white),
                          ),
                          SizedBox(height: 10),
                          Text(
                            "destination".tr(),
                            style: TextStyle(
                              fontSize: 16,
                              color: boxController.selectedIndex == 0
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "enter_destination".tr(),
                            style: TextStyle(
                              fontSize: 12,
                              color: boxController.selectedIndex == 0
                                  ? Colors.white
                                  : Colors.grey,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Office
                  GestureDetector(
                    onTap: () {
                      context.read<BoxController>().selectBox(1);
                      Navigator.push(context,
                          MaterialPageRoute(builder: (_) => ScheduleRide()));
                    },
                    child: Container(
                      height: 200,
                      width: 150,
                      margin: EdgeInsets.only(right: 15),
                      decoration: BoxDecoration(
                        color: boxController.selectedIndex == 1
                            ? Colors.orange
                            : Colors.grey[100],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 25,
                            backgroundColor: boxController.selectedIndex == 1
                                ? Colors.white
                                : Colors.black,
                            child: Icon(Icons.apartment,
                                color: boxController.selectedIndex == 1
                                    ? Colors.orange
                                    : Colors.white),
                          ),
                          SizedBox(height: 10),
                          Text(
                            "office".tr(),
                            style: TextStyle(
                              fontSize: 16,
                              color: boxController.selectedIndex == 1
                                  ? Colors.white
                                  : Colors.black,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 4),
                          Text(
                            "35 Km Away".tr(),
                            style: TextStyle(
                              fontSize: 12,
                              color: boxController.selectedIndex == 1
                                  ? Colors.white
                                  : Colors.grey,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Home
                  GestureDetector(
                    onTap: () {
                      context.read<BoxController>().selectBox(2);
                      Navigator.push(context,
                          MaterialPageRoute(builder: (_) => ScheduleRide()));
                    },
                    child: Container(
                      height: 200,
                      width: 150,
                      margin: EdgeInsets.only(right: 15),
                      decoration: BoxDecoration(
                        color: boxController.selectedIndex == 2
                            ? Colors.orange
                            : Colors.grey[100],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 25,
                            backgroundColor: boxController.selectedIndex == 2
                                ? Colors.white
                                : Colors.black,
                            child: Icon(Icons.home,
                                color: boxController.selectedIndex == 2
                                    ? Colors.orange
                                    : Colors.white),
                          ),
                          SizedBox(height: 10),
                          Text(
                            "home".tr(),
                            style: TextStyle(
                              fontSize: 16,
                              color: boxController.selectedIndex == 2
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "20 Km Away".tr(),
                            style: TextStyle(
                              fontSize: 12,
                              color: boxController.selectedIndex == 2
                                  ? Colors.white
                                  : Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 50),

            // ── Bottom Navigation ──────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [

                // Home
                Column(
                  children: [
                    IconButton(
                      onPressed: () =>
                          context.read<BottomNavController>().selectNav(0),
                      icon: Icon(
                        Icons.home,
                        size: 30,
                        color: navController.selectedIndex == 0
                            ? Colors.orange
                            : Colors.grey,
                      ),
                    ),
                    Text(
                      "home".tr(),
                      style: TextStyle(
                        fontSize: 12,
                        color: navController.selectedIndex == 0
                            ? Colors.orange
                            : Colors.black,
                      ),
                    ),
                  ],
                ),

                // Wallet
                Column(
                  children: [
                    IconButton(
                      onPressed: () {
                        context.read<BottomNavController>().selectNav(1);
                        Navigator.push(context,
                            MaterialPageRoute(builder: (_) => WalletScreen()));
                      },
                      icon: Icon(
                        Icons.account_balance_wallet,
                        size: 30,
                        color: navController.selectedIndex == 1
                            ? Colors.orange
                            : Colors.grey,
                      ),
                    ),
                    Text(
                      "wallet".tr(),
                      style: TextStyle(
                        fontSize: 12,
                        color: navController.selectedIndex == 1
                            ? Colors.orange
                            : Colors.black,
                      ),
                    ),
                  ],
                ),

                // Bookings
                Column(
                  children: [
                    IconButton(
                      onPressed: () {
                        context.read<BottomNavController>().selectNav(2);
                        Navigator.push(context,
                            MaterialPageRoute(builder: (_) => BookingsPage()));
                      },
                      icon: Icon(
                        Icons.calendar_month,
                        size: 30,
                        color: navController.selectedIndex == 2
                            ? Colors.orange
                            : Colors.grey,
                      ),
                    ),
                    Text(
                      "bookings".tr(),
                      style: TextStyle(
                        fontSize: 12,
                        color: navController.selectedIndex == 2
                            ? Colors.orange
                            : Colors.black,
                      ),
                    ),
                  ],
                ),

                // Profile
                Column(
                  children: [
                    IconButton(
                      onPressed: () {
                        context.read<BottomNavController>().selectNav(4);
                        Navigator.push(context,
                            MaterialPageRoute(builder: (_) => ProfilePage()));
                      },
                      icon: Icon(
                        Icons.person,
                        size: 30,
                        color: navController.selectedIndex == 4
                            ? Colors.orange
                            : Colors.grey,
                      ),
                    ),
                    Text(
                      "profile".tr(),
                      style: TextStyle(
                        fontSize: 12,
                        color: navController.selectedIndex == 4
                            ? Colors.orange
                            : Colors.black,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ─── PROVIDERS ───────────────────────────────────────────────────────────────

class BoxController extends ChangeNotifier {
  int selectedIndex = -1;
  void selectBox(int index) {
    selectedIndex = index;
    notifyListeners();
  }
}

class BottomNavController extends ChangeNotifier {
  int selectedIndex = 0;
  void selectNav(int index) {
    selectedIndex = index;
    notifyListeners();
  }
}