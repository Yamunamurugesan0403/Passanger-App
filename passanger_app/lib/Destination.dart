import 'package:flutter/material.dart';
import 'package:passanger_app/Book_a_ride.dart';
import 'package:passanger_app/current_location.dart';
import 'package:passanger_app/savedPlaces.dart';
import 'package:provider/provider.dart';
import 'package:easy_localization/easy_localization.dart';

class Destination extends StatefulWidget {
  const Destination({super.key});

  @override
  State<Destination> createState() => _DestinationState();
}

class _DestinationState extends State<Destination> {
  @override
  Widget build(BuildContext context) {
    final auth=context.watch<placesController>();
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: SafeArea(
        child: Column(
          children: [

           SizedBox(height: 20),

            /// HEADER
            Row(
              children: [

                IconButton(
                  onPressed: () {
                    Navigator.push(context,
                        MaterialPageRoute(
                            builder: (_)=>
                                CurrentLocation()
                        )
                    );
                  },
                  icon:Icon(Icons.arrow_back),
                ),

                Expanded(
                  child: Text(
                    "Destination".tr(),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                 SizedBox(width: 40)
              ],
            ),

             SizedBox(height: 20),

            /// LOCATION CONTAINER
            Container(
              height: 140,
              margin: EdgeInsets.symmetric(horizontal: 20),
              padding:  EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),

              child: Column(
                children: [

                  /// FIRST ROW
                  Row(
                    children: [

                      Icon(Icons.circle, size: 15),

                      SizedBox(width: 15),

                      Expanded(
                        child: Text(
                          "6391 Elgin St. Celina, Delawa..".tr(),
                          style: TextStyle(fontSize: 15),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15,),

                  Divider(thickness: 2,
                  indent: 20,),

                  SizedBox(height: 15),


                  /// SECOND ROW
                  Row(
                    children: [

                       Icon(
                        Icons.location_on,
                        color: Colors.orange,
                      ),

                       SizedBox(width: 15),

                      Expanded(
                        child: Text(
                          "1901 Thornridge Cir. Sh...".tr(),
                          style: TextStyle(fontSize: 15),
                        ),
                      ),

                       Icon(
                        Icons.map_outlined,
                        color: Colors.orange,
                      ),

                      SizedBox(width: 10),

                       Icon(Icons.add)

                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            /// SAVED PLACES CONTAINER
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),

              child: Row(
                children: [

                   Icon(
                    Icons.bookmark,
                    color: Colors.orange,
                  ),

                  SizedBox(width: 15),

                  Expanded(
                    child: Text(
                      "Saved Places".tr(),
                      style: TextStyle(fontSize: 16),
                    ),
                  ),

                  IconButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (_)=>
                                  SavedPlaces()
                          )
                      );
                    },
                    icon:  Icon(Icons.arrow_forward_ios),
                  )

                ],
              ),
            ),

SizedBox(height: 20,),
            
            //SAVED PLACES

            Container(
              height: 200,
              margin: EdgeInsets.symmetric(horizontal: 20),
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),
              child: ListView.builder(
                itemCount: auth.MyPlaces.length,
                  itemBuilder: (context, index){
                  return ListTile(
                    title: Text(auth.MyPlaces[index]
                    ),
                    leading: Icon(Icons.refresh,
                    color: Colors.orange,),
                  );
                  }
              ),

            )
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding:EdgeInsets.all(16),
        child: SizedBox(
          height: 55,
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
             Navigator.push(context, MaterialPageRoute(builder: (_)=>BookRidePage()));

            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              "Submit".tr(),
              style: TextStyle(fontSize: 17,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class placesController extends ChangeNotifier{
  List<String>MyPlaces=[
    "2118 Thornridge Cir..",
    "4517 Washington ave..",
    "2715 Ash Dr.San Josh..."
  ];

}