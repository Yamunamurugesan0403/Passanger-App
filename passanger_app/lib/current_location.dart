import 'package:flutter/material.dart';
import 'package:passanger_app/book_a_ride.dart';
import 'package:passanger_app/destination.dart';
import 'package:passanger_app/pickup.dart';
import 'package:provider/provider.dart';

class CurrentLocation extends StatefulWidget {
  const CurrentLocation({super.key});

  @override
  State<CurrentLocation> createState() => _CurrentLocationState();
}

class _CurrentLocationState extends State<CurrentLocation> {

  @override
  Widget build(BuildContext context) {

    final boxController = context.watch<BoxController>();

    return Scaffold(

      /// TOP SEARCH
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: TextFormField(
            decoration: InputDecoration(
              hintText: "Current Location",
              prefixIcon: const Icon(Icons.circle,size: 12,color: Colors.orange),
              suffixIcon: const Icon(Icons.message),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
          ),
        ),
      ),

      /// BOTTOM PANEL
      bottomNavigationBar: Container(
        height: 420,
        padding: const EdgeInsets.all(20),

        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0,-4),
            )
          ],
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// WHERE TO
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  "Where to?",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold),
                ),
                Text(
                  "MANAGE",
                  style: TextStyle(
                      color: Colors.orange,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// CARDS
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [

                  /// DESTINATION
                  GestureDetector(
                    onTap: (){
                      context.read<BoxController>().selectBox(0);
                      Navigator.push(context,
                          MaterialPageRoute(
                              builder: (_)=>
                                  Destination()
                          )
                      );
                    },
                    child: Container(
                      height: 200,
                      width: 150,
                      margin: const EdgeInsets.only(right: 15),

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
                            child: Icon(
                              Icons.location_on,
                              color: boxController.selectedIndex == 0
                                  ? Colors.orange
                                  : Colors.white,
                            ),
                          ),

                          const SizedBox(height:10),

                          Text(
                            "Destination",
                            style: TextStyle(
                              fontSize:16,
                              color: boxController.selectedIndex == 0
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),

                          const SizedBox(height:4),

                          Text(
                            "Enter Destination",
                            style: TextStyle(
                              fontSize:12,
                              color: boxController.selectedIndex == 0
                                  ? Colors.white
                                  : Colors.grey,
                            ),
                          )
                        ],
                      ),
                    ),
                  ),

                  /// OFFICE

                  GestureDetector(
                    onTap: (){
                      context.read<BoxController>().selectBox(1);
                    },
                    child: Container(
                      height: 200,
                      width: 150,
                      margin: const EdgeInsets.only(right: 15),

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
                            child: Icon(
                              Icons.apartment,
                              color: boxController.selectedIndex == 1
                                  ? Colors.orange
                                  : Colors.white,
                            ),
                          ),

                          const SizedBox(height:10),

                          Text(
                            "Office",
                            style: TextStyle(
                              fontSize:16,
                              color: boxController.selectedIndex == 1
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),

                          const SizedBox(height:4),

                          Text(
                            "35 Km Away",
                            style: TextStyle(
                              fontSize:12,
                              color: boxController.selectedIndex == 1
                                  ? Colors.white
                                  : Colors.grey,
                            ),
                          )
                        ],
                      ),
                    ),
                  ),

                  //HOME

                  GestureDetector(
                    onTap: (){
                      context.read<BoxController>().selectBox(2);
                    },
                    child: Container(
                      height: 200,
                      width: 150,
                      margin: const EdgeInsets.only(right: 15),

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
                            child: Icon(
                              Icons.home,
                              color: boxController.selectedIndex == 2
                                  ? Colors.orange
                                  : Colors.white,
                            ),
                          ),

                          const SizedBox(height:10),

                          Text(
                            "Home",
                            style: TextStyle(
                              fontSize:16,
                              color: boxController.selectedIndex == 2
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),

                          const SizedBox(height:4),

                          Text(
                            "20 Km Away",
                            style: TextStyle(
                              fontSize:12,
                              color: boxController.selectedIndex == 2
                                  ? Colors.white
                                  : Colors.grey,
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

           SizedBox(height: 50,),



            /// BOTTOM NAVIGATION
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [

                Column(
                  children:[
                    IconButton(
                      onPressed: (){},
                      icon: const Icon(Icons.home,
                          color: Colors.grey,
                      size: 30,),
                    ),
                    const Text("Home",
                        style: TextStyle(fontSize:12,
                            color: Colors.black,))
                  ],
                ),

                Column(
                  children:[
                    IconButton(
                      onPressed: (){},
                      icon: const Icon(Icons.account_balance_wallet,
                          color: Colors.grey,
                      size: 30,),
                    ),
                    const Text("Wallet",style: TextStyle(fontSize:12))
                  ],
                ),

                Column(
                  children:[
                    IconButton(
                      onPressed: (){
                        Navigator.push(context,
                            MaterialPageRoute(
                                builder: (_)=>
                                    BookRidePage()
                            )
                        );
                      },
                      icon: const Icon(Icons.calendar_month,
                          color: Colors.grey,
                      size: 30,),
                    ),
                    const Text("Bookings",style: TextStyle(fontSize:12))
                  ],
                ),

                Column(
                  children:[
                    IconButton(
                      onPressed: (){},
                      icon: const Icon(Icons.chat,
                          color: Colors.grey,
                      size: 30,),
                    ),
                    const Text("Chat",style: TextStyle(fontSize:12))
                  ],
                ),

                Column(
                  children:[
                    IconButton(
                      onPressed: (){},
                      icon: const Icon(Icons.person,
                          color: Colors.grey,
                      size: 30,),
                    ),
                    const Text("Profile",style: TextStyle(fontSize:12))
                  ],
                ),

              ],
            )
          ],
        ),
      ),
    );
  }
}

class BoxController extends ChangeNotifier {

  int selectedIndex = -1;

  void selectBox(int index){
    selectedIndex = index;
    notifyListeners();
  }
}