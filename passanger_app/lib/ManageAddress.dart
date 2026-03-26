import 'package:flutter/material.dart';
import 'package:passanger_app/Add_address.dart';
import 'package:provider/provider.dart';
import 'package:dotted_border/dotted_border.dart';
class Manageaddress extends StatefulWidget {
  const Manageaddress({super.key});

  @override
  State<Manageaddress> createState() => _ManageaddressState();
}

class _ManageaddressState extends State<Manageaddress> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(Icons.arrow_back),
                    ),
                    Expanded(
                      child: Text(
                        "Manage Address",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(width: 40),
                  ],
                ),
              ),

              SizedBox(height: 20),

              Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.location_on_outlined, color: Colors.orange, size: 35),
                    title: Text("Home", style: TextStyle(fontSize: 17)),
                    subtitle: Text("123 Main Street, City, Country"),
                  
                  ),

                  Divider(
                    indent: 20,
                    endIndent: 20,
                  ),

                  ListTile(
                    leading: Icon(Icons.location_on_outlined, color: Colors.orange, size: 35),
                    title: Text("Office", style: TextStyle(fontSize: 17)),
                    subtitle: Text("456 Office Park, City, Country"),
                    
                  ),

                  Divider(
                    indent: 20,
                    endIndent: 20,
                  ),

                  ListTile(
                    leading: Icon(Icons.location_on_outlined, color: Colors.orange, size: 35),
                    title: Text("Parent's house", style: TextStyle(fontSize: 17)),
                    subtitle: Text("789 Vacation Home, City, Country"),
                    
                  ),
                  Divider(
                    indent: 20,
                    endIndent: 20,
                  ),

                  ListTile(
                    leading: Icon(Icons.location_on_outlined, color: Colors.orange, size: 35),
                    title: Text("Friend's house", style: TextStyle(fontSize: 17)),
                    subtitle: Text("321 Friend Street, City, Country"),
                    
                  ),
                ],

              ),

              SizedBox(height: 40),

           Padding(
             padding: EdgeInsets.all(20),
             child: Consumer<ManageAddressProvider>(
               builder: (context, provider, child) {
                 return DottedBorder(
                 
                   color: provider.isBtnTap ? Colors.red : Colors.orange, // Provider controlled color
                   strokeWidth: 2,
                   dashPattern: [6, 3], // 6px dash, 3px gap
                   borderType: BorderType.RRect,
                   radius: const Radius.circular(20),
                   padding: const EdgeInsets.all(1), // Gap between dash and button
                   child: SizedBox(
                     width: double.infinity,
                     height: 50,
                     child: ElevatedButton(
                       onPressed: () {
              provider.setBtnTap(true);
              Navigator.push(context, MaterialPageRoute(builder: (context) =>AddAddressPage()));
              // Your logic here
                       },
                       style: ElevatedButton.styleFrom(
             
              backgroundColor: Colors.white, // White background shows dashes better
              foregroundColor: Colors.orange,
              elevation: 0, // Remove shadow to keep it flat
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
                       ),
                       child: const Text("+ Add New Address"),
                     ),
                   ),
                 );
               },
             ),
           ),
            ],
          ),
        ),
      ),
    );
  }
}

class ManageAddressProvider extends ChangeNotifier {


  bool isBtnTap = false;

  void setBtnTap(bool value) {
    isBtnTap = value;
    notifyListeners();
  }
}