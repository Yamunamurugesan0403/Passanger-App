import 'package:flutter/material.dart';
import 'package:passanger_app/BookRide1.dart';
import 'package:passanger_app/ShareContact.dart';
import 'package:passanger_app/payment.dart';
import 'package:provider/provider.dart';

class BookRidePage extends StatefulWidget {
  const BookRidePage({super.key});

  @override
  State<BookRidePage> createState() => _BookRidePageState();
}

class _BookRidePageState extends State<BookRidePage> {

  @override
  Widget build(BuildContext context) {
    final BookRidePage =context.watch<VehicleProvider>();
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [

            Stack(
              children: [

                Container(
                  height: 220,
                  width: double.infinity,
                  color: Colors.grey.shade300,
                ),

                Positioned(
                  top: 10,
                  left: 10,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon:  Icon(Icons.arrow_back),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ),

                Positioned(
                  top: 18,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Text(
                      "Book Ride",
                      style:
                      TextStyle(fontSize: 18,fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [

                    SizedBox(height: 20),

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
                                        "16 miles",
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

                     SizedBox(height: 20),

                    /// NOW ROW
                    Container(
                      height: 60,
                      margin: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListTile(
                        leading: Icon(Icons.timelapse_outlined,
                            color: Colors.orange,
                        size: 25,),
                        title:  Text("Now"),
                        trailing: IconButton(onPressed: (){
                          Navigator.push(context,
                              MaterialPageRoute(builder:
                                  (_)=>ScheduleRide()
                              )
                          );
                        },
                            icon: Icon(Icons.arrow_forward_ios)
                        )
                      ),
                    ),

                    SizedBox(height: 10),

                    /// VEHICLE SELECTION
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      child: Row(
                        children: [
                          vehicleCard(index: 0,
                              title: "Mini",
                              price: "\$1.0/mile",
                              time: "5 min",
                              seats: "3 Seats Capacity"),

                           SizedBox(width: 10),

                          vehicleCard(
                            index: 1,
                            title: "Sedan",
                            price: "₹1.25/mile",
                            time: "8 Min",
                            seats: "4 Seats Capacity",
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 20),

                    /// OPTIONS
                    Consumer<PaymentController>(
  builder: (context, paymentController, child) {
    return ListTile(
      leading: Icon(Icons.payments, color: Colors.orange, size: 25),
      // ✅ Selected label dynamic ஆ show ஆகும்
      title: Text(paymentController.selectedLabel),
      trailing: IconButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => Payment()),
          );
        },
        icon: Icon(Icons.arrow_forward_ios),
      ),
    );
  },
),

                     ListTile(
                      leading: Icon(Icons.person, color: Colors.orange,
                      size: 25,),
                      title: Text("Book for self"),
                      trailing: IconButton(onPressed: (){
                        Navigator.push(context, MaterialPageRoute(builder: (_)=>RideNow()));
                      },
                          icon: (Icon(Icons.arrow_forward_ios)
                          )
                      ),
                    ),

                    ListTile(
                      leading: Icon(Icons.local_offer, color: Colors.orange,
                      size: 25,),
                      title: Text("Apply Promo"),
                      trailing: IconButton(onPressed: (){},
                          icon: (Icon(Icons.arrow_forward_ios)
                          )
                      ),
                    ),

                     SizedBox(height: 90),

                    /// BOOK BUTTON
                    Container(
                      width: double.infinity,
                      margin:EdgeInsets.symmetric(horizontal: 20),
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(context,
                              MaterialPageRoute(
                                  builder: (_)=>
                                      ScheduleRide()
                              )
                          );
                        },
                        child: Text(
                          "Book Mini",
                          style: TextStyle(fontSize: 16,
                          color: Colors.white),
                        ),
                      ),
                    ),

                     SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// VEHICLE CARD WIDGET
  Widget vehicleCard({
    required int index,
    required String title,
    required String price,
    required String time,
    required String seats,
  }) {
    return Consumer<VehicleProvider>(
      builder: (context, provider, child) {

        bool selected = provider.selectedVehicle == index;

        return Expanded(
          child: GestureDetector(
            onTap: () {
              provider.selectVehicle(index);
            },
            child: Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(
                  color: selected ? Colors.orange : Colors.grey.shade300,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [

                  Icon(Icons.directions_car, color: Colors.orange),

                  SizedBox(height: 6),

                  Text(time, style: TextStyle(fontSize: 12)),

                  SizedBox(height: 8),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(title,
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      Text(price),
                    ],
                  ),

                  SizedBox(height: 4),

                  Text(
                    seats,
                    style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600),
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}



class VehicleProvider extends ChangeNotifier {
  int selectedVehicle = 0;

  void selectVehicle(int index) {
    selectedVehicle = index;
    notifyListeners();
  }

  String get vehicleName {
    if (selectedVehicle == 0) {
      return "Mini";
    } else {
      return "Sedan";
    }
  }
}