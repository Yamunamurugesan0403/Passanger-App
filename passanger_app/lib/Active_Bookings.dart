import 'package:flutter/material.dart';
import 'package:passanger_app/BookRide1.dart';
import 'package:provider/provider.dart';

class BookingsPage extends StatefulWidget {
  const BookingsPage({super.key});

  @override
  State<BookingsPage> createState() => _BookingsPageState();
}

class _BookingsPageState extends State<BookingsPage> {

  // ── BOOKING CARD ─────────────────────────────────────────────
  Widget _bookingCard({
    required Map<String, String> item,
    required bool showMap,
    required Widget bottomWidget,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: EdgeInsets.all(20),
      margin: EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // Driver Info
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.grey.shade300,
                    child: Icon(Icons.person, size: 30, color: Colors.grey),
                  ),
                  SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item["name"]!,
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 4),
                      Text(
                        item["car"]!,
                        style: TextStyle(color: Colors.grey, fontSize: 13),
                      ),
                    ],
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(Icons.star, color: Colors.orange, size: 25),
                  SizedBox(width: 4),
                  Text(
                    item["rating"]!,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ],
          ),

          SizedBox(height: 20),
          Divider(color: Colors.grey, height: 1),
          SizedBox(height: 20),

          // Stats
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(Icons.location_on, color: Colors.orange, size: 22),
              Text(item["distance"]!, style: TextStyle(fontSize: 15)),
              SizedBox(width: 20),
              Icon(Icons.timelapse_outlined, color: Colors.orange, size: 25),
              Text(item["time"]!, style: TextStyle(fontSize: 15)),
              SizedBox(width: 20),
              Icon(Icons.attach_money, color: Colors.orange, size: 22),
              Text(item["price"]!, style: TextStyle(fontSize: 15)),
            ],
          ),

          SizedBox(height: 20),

          // Date & Time
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Date & Time",
                  style: TextStyle(color: Colors.grey, fontSize: 13)),
              Text(item["date"]!,
                  style:
                      TextStyle(fontWeight: FontWeight.w500, fontSize: 13)),
            ],
          ),

          SizedBox(height: 15),
          Divider(color: Colors.grey, height: 1),
          SizedBox(height: 12),

          // From
          Row(
            children: [
              Icon(Icons.circle_outlined, size: 22),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  item["from"]!,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 17),
                ),
              ),
            ],
          ),

          SizedBox(height: 15),
          Divider(color: Colors.grey, height: 1),
          SizedBox(height: 15),

          // To
          Row(
            children: [
              Icon(Icons.location_on, color: Colors.orange, size: 22),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  item["to"]!,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 17),
                ),
              ),
            ],
          ),

          SizedBox(height: 15),
          Divider(color: Colors.grey, height: 1),
          SizedBox(height: 10),

          // Car Number
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Car Number",
                  style: TextStyle(color: Colors.grey, fontSize: 15)),
              Text(item["car_number"]!,
                  style: TextStyle(
                      fontWeight: FontWeight.w600, fontSize: 15)),
            ],
          ),

        
          if (showMap) ...[
            SizedBox(height: 20),
            Container(
              height: 150,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child:
                    Icon(Icons.map_outlined, size: 50, color: Colors.grey),
              ),
            ),
          ],

          SizedBox(height: 20),

          bottomWidget,
        ],
      ),
    );
  }

  // ── ACTIVE TAB ───────────────────────────────────────────────
  Widget _activeTab(BuildContext context, BookingProvider provider) {
    return ListView.builder(
      padding: EdgeInsets.all(15),
      itemCount: provider.activeList.length,
      itemBuilder: (context, index) {
        final item = provider.activeList[index];
        return _bookingCard(
          item: item,
          showMap: true,
          bottomWidget: Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.orange),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: Text("Cancel",
                      style: TextStyle(
                          color: Colors.orange,
                          fontSize: 15,
                          fontWeight: FontWeight.w600)),
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => ScheduleRide()));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: Text("Reschedule",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ── COMPLETED TAB ─────────────────────────────────────────────
  Widget _completedTab(BookingProvider provider) {
    return ListView.builder(
      padding: EdgeInsets.all(15),
      itemCount: provider.completedList.length,
      itemBuilder: (context, index) {
        final item = provider.completedList[index];
        return _bookingCard(
          item: item,
          showMap: false,
          bottomWidget: Container(
            width: double.infinity,
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.green),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.check_circle, color: Colors.green),
                SizedBox(width: 8),
                Text("Ride Completed",
                    style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        );
      },
    );
  }

  // ── CANCELLED TAB ─────────────────────────────────────────────
  Widget _cancelledTab(BookingProvider provider) {
    return ListView.builder(
      padding: EdgeInsets.all(15),
      itemCount: provider.cancelledList.length,
      itemBuilder: (context, index) {
        final item = provider.cancelledList[index];
        return _bookingCard(
          item: item,
          showMap: false,
          bottomWidget: Container(
            width: double.infinity,
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.red),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.cancel, color: Colors.red),
                SizedBox(width: 8),
                Text("Ride Cancelled",
                    style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<BookingProvider>();

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ── HEADER ──────────────────────────────────────────
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: Icon(Icons.arrow_back, color: Colors.black),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      "Bookings",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(width: 48),
                ],
              ),
            ),

            // ── TABS ────────────────────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                GestureDetector(
                  onTap: () => provider.selectTab(0),
                  child: Column(
                    children: [
                      Text(
                        "Active",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: provider.selectedTab == 0
                              ? FontWeight.bold
                              : FontWeight.normal,
                          color: provider.selectedTab == 0
                              ? Colors.orange
                              : Colors.grey,
                        ),
                      ),
                      SizedBox(height: 4),
                      Container(
                        height: 2,
                        width: 60,
                        color: provider.selectedTab == 0
                            ? Colors.orange
                            : Colors.transparent,
                      ),
                    ],
                  ),
                ),

                GestureDetector(
                  onTap: () => provider.selectTab(1),
                  child: Column(
                    children: [
                      Text(
                        "Completed",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: provider.selectedTab == 1
                              ? FontWeight.bold
                              : FontWeight.normal,
                          color: provider.selectedTab == 1
                              ? Colors.orange
                              : Colors.grey,
                        ),
                      ),
                      SizedBox(height: 4),
                      Container(
                        height: 2,
                        width: 80,
                        color: provider.selectedTab == 1
                            ? Colors.orange
                            : Colors.transparent,
                      ),
                    ],
                  ),
                ),

                GestureDetector(
                  onTap: () => provider.selectTab(2),
                  child: Column(
                    children: [
                      Text(
                        "Cancelled",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: provider.selectedTab == 2
                              ? FontWeight.bold
                              : FontWeight.normal,
                          color: provider.selectedTab == 2
                              ? Colors.orange
                              : Colors.grey,
                        ),
                      ),
                      SizedBox(height: 4),
                      Container(
                        height: 2,
                        width: 80,
                        color: provider.selectedTab == 2
                            ? Colors.orange
                            : Colors.transparent,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            Divider(height: 1, color: Colors.grey),
            SizedBox(height: 10),

            // ── CONTENT ─────────────────────────────────────────
            Expanded(
              child: provider.selectedTab == 0
                  ? _activeTab(context, provider)
                  : provider.selectedTab == 1
                      ? _completedTab(provider)
                      : _cancelledTab(provider),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── PROVIDER ────────────────────────────────────────────────────────────────

class BookingProvider extends ChangeNotifier {
  int selectedTab = 0;

  void selectTab(int index) {
    selectedTab = index;
    notifyListeners();
  }

  List<Map<String, String>> activeList = [
    {
      "name": "Jenny Wilson",
      "car": "Sedan ( 4 Seater )",
      "rating": "5.0",
      "distance": "4.5 Mile",
      "time": "4 mins",
      "price": "\$1.25/mile",
      "date": "Oct 18, 2023 | 08:00 AM",
      "from": "6391 Elgin St. Celina, Delawa...",
      "to": "1901 Thornridge Cir. Sh...",
      "car_number": "GR 678-UVWX",
    },
  ];

  List<Map<String, String>> completedList = [
    {
      "name": "Jenny Wilson",
      "car": "Sedan ( 4 Seater )",
      "rating": "5.0",
      "distance": "4.5 Mile",
      "time": "4 mins",
      "price": "\$1.25/mile",
      "date": "Oct 18, 2023 | 08:00 AM",
      "from": "6391 Elgin St. Celina, Delawa...",
      "to": "1901 Thornridge Cir. Sh...",
      "car_number": "GR 678-UVWX",
    },
    {
      "name": "Byron Barlow",
      "car": "MPV ( 5 Seater )",
      "rating": "4.8",
      "distance": "6.2 Mile",
      "time": "8 mins",
      "price": "\$1.50/mile",
      "date": "Oct 20, 2023 | 10:00 AM",
      "from": "2715 Ash Dr. San Jose...",
      "to": "4140 Parker Rd. Allentown...",
      "car_number": "TN 45-ABCD",
    },
  ];

  List<Map<String, String>> cancelledList = [
    {
      "name": "Jenny Wilson",
      "car": "Sedan ( 4 Seater )",
      "rating": "5.0",
      "distance": "4.5 Mile",
      "time": "4 mins",
      "price": "\$1.25/mile",
      "date": "Oct 18, 2023 | 08:00 AM",
      "from": "6391 Elgin St. Celina, Delawa...",
      "to": "1901 Thornridge Cir. Sh...",
      "car_number": "GR 678-UVWX",
    },
    {
      "name": "Byron Barlow",
      "car": "MPV ( 5 Seater )",
      "rating": "4.8",
      "distance": "6.2 Mile",
      "time": "8 mins",
      "price": "\$1.50/mile",
      "date": "Oct 20, 2023 | 10:00 AM",
      "from": "2715 Ash Dr. San Jose...",
      "to": "4140 Parker Rd. Allentown...",
      "car_number": "TN 45-ABCD",
    },
    {
      "name": "Robert Fox",
      "car": "SUV ( 6 Seater )",
      "rating": "4.5",
      "distance": "8.0 Mile",
      "time": "12 mins",
      "price": "\$2.00/mile",
      "date": "Oct 22, 2023 | 02:00 PM",
      "from": "3891 Ranchview Dr. Richardson...",
      "to": "2118 Thornridge Cir. Syracuse...",
      "car_number": "KA 09-WXYZ",
    },
  ];
}