import 'package:flutter/material.dart';
import 'package:passanger_app/DriverNotFound.dart';
import 'package:passanger_app/RideFound.dart';
import 'package:provider/provider.dart';
class RideNow extends StatelessWidget {
  const RideNow({super.key});

  @override
  Widget build(BuildContext context) {

    final controller = context.watch<RideController>();

    return Scaffold(

      backgroundColor: Colors.grey.shade100,

      body: SafeArea(
        child: Column(
          children: [

            /// HEADER
            Padding(
              padding:EdgeInsets.symmetric(horizontal:15,vertical:10),
              child: Row(
                children: [

                  IconButton(
                    onPressed: (){
                      Navigator.pop(context);
                    },
                    icon:Icon(Icons.arrow_back),
                  ),

                  Expanded(
                    child: Text(
                      "Ride Contact",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize:20,
                          fontWeight: FontWeight.bold
                      ),
                    ),
                  ),

                  SizedBox(width:40)
                ],
              ),
            ),

            Spacer()
          ],
        ),
      ),

      /// BOTTOM PANEL
      bottomNavigationBar: Container(

        height:420,
        padding:EdgeInsets.all(20),

        decoration:BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
            boxShadow: [
              BoxShadow(
                  color: Colors.black12,
                  blurRadius:10,
                  spreadRadius:2,
                  offset: Offset(0,-5)
              )
            ]
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              "Someone else taking this ride ?",
              style: TextStyle(
                  fontSize:17,
                  fontWeight: FontWeight.w600
              ),
            ),

             SizedBox(height:10),

            const Text(
              "Choose a contact so that they also get driver number, vehicle details and ride OTP via SMS.",
              style: TextStyle(
                  color: Colors.grey,
                  fontSize:14
              ),
            ),

            const SizedBox(height:20),

            /// MYSELF
            ListTile(

              leading: Radio(
                value:0,
                groupValue: controller.selectedIndex,
                activeColor: Colors.orange,
                onChanged:(value){
                  controller.selectContact(value!);
                },
              ),

              title: Row(
                children: const [

                  Icon(
                      Icons.person,
                      color: Colors.orange,
                      size:30
                  ),

                  SizedBox(width:10),

                  Text(
                    "My Self",
                    style: TextStyle(fontSize:17),
                  )
                ],
              ),
            ),

            const Divider(),

            /// CONTACT
            ListTile(

              leading: Radio(
                value:1,
                groupValue: controller.selectedIndex,
                activeColor: Colors.orange,
                onChanged:(value){
                  controller.selectContact(value!);
                },
              ),

              title: Row(
                children: [

                  const CircleAvatar(
                    radius: 10,
                    backgroundColor: Colors.orange,
                    child: Text(
                      "J",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),

                  const SizedBox(width:10),

                  TextButton(
                    onPressed: (){},

                    child: Text("John Doe",
                      style: const TextStyle(
                          fontSize:16,
                          color: Colors.black
                      ),
                    ),
                  )
                ],
              ),
            ),

            const Divider(),

            /// CHOOSE CONTACT
            ListTile(

              leading: const Icon(
                  Icons.contact_phone,
                  color: Colors.orange,
                  size:30
              ),

              title: const Text(
                "Choose another contact",
                style: TextStyle(fontSize:17),
              ),
            ),

            const Spacer(),

            /// CONFIRM BUTTON
            SizedBox(
              width:double.infinity,
              height:55,

              // child: ElevatedButton(
              //
              //   style: ElevatedButton.styleFrom(
              //       backgroundColor: Colors.orange,
              //       shape: RoundedRectangleBorder(
              //           borderRadius: BorderRadius.circular(15)
              //       )
              //   ),
              //
              //   onPressed: (){
              //     Navigator.push(context,
              //         MaterialPageRoute(
              //             builder: (_)=>
              //                 Drivernotfound()
              //         )
              //     );
              //   },
              //
              //   child: const Text(
              //     "Confirm",
              //     style: TextStyle(
              //         fontSize:18,
              //         color: Colors.white
              //     ),
              //   ),
              // ),
            )
          ],
        ),
      ),
    );
  }
}


class RideController extends ChangeNotifier {

  int selectedIndex = 0;


  void selectContact(int index){
    selectedIndex = index;
    notifyListeners();
  }
}