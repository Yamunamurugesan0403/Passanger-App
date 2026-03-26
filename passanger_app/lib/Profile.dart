import 'package:flutter/material.dart';
import 'package:passanger_app/Emergency_contact.dart';
import 'package:passanger_app/Help_center.dart';
import 'package:passanger_app/ManageAddress.dart';
import 'package:passanger_app/Notification_page.dart';
import 'package:passanger_app/Settings.dart';
import 'package:passanger_app/Your_Profile.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProfileProvider>();
    return Scaffold(
       body: SafeArea(child: 
      Column(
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
                      "Profile",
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

            SizedBox(height: 10),

            // Avatar
            Column(
              children: [
                Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    CircleAvatar(
                      radius: 70,
                      backgroundColor: Colors.grey.shade200,
                      backgroundImage: provider.profileImage != null
                          ? FileImage(provider.profileImage!)
                          : null,
                      child: provider.profileImage == null
                          ? Icon(Icons.person, size: 80)
                          : null,
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: GestureDetector(
                        onTap: () => provider.pickImage(),
                        child: Container(
                          height: 35,
                          width: 35,
                          decoration: BoxDecoration(
                            color: Colors.orange,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.edit,
                            size: 18,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                
              ],
            ),

            SizedBox(height: 24),
            ///YOUR PROFILE
            ListTile(
              title: Text("Your Profile",
                 style: TextStyle(
                   fontSize: 17,
                   
                 ),
              ),
              leading: Icon(Icons.person_outline, color: Colors.orange,
              size: 25),
              trailing: IconButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (_)=>MyProfile()));
              },
               icon: Icon(Icons.arrow_forward_ios, color: Colors.orange)),
            ),
            Divider(
              thickness: 1,
              color: Colors.grey.shade300,
              indent: 20,
              endIndent: 20,
            ),
           /// MANAGE ADDRESS
          
             ListTile(
              title: Text("Manage Address",
                 style: TextStyle(
                   fontSize: 17,
                   
                 ),
              ),
              leading: Icon(Icons.location_on_outlined, color: Colors.orange,
              size: 25),
              trailing: IconButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (_)=>Manageaddress()));
              },
               icon: Icon(Icons.arrow_forward_ios, color: Colors.orange)),
            ),

             Divider(
              thickness: 1,
              color: Colors.grey.shade300,
              indent: 20,
              endIndent: 20,
            ),

            /// NOTIFICATION
            /// 
             ListTile(
              title: Text("Notification",
                 style: TextStyle(
                   fontSize: 17,
                   
                 ),
              ),
              leading: Icon(Icons.notifications_outlined, color: Colors.orange,
              size: 25),
              trailing: IconButton(onPressed: (){
                Navigator.push(context,MaterialPageRoute(builder: (_)=>Notification_page()));
              },
               icon: Icon(Icons.arrow_forward_ios, color: Colors.orange)),
            ),

             Divider(
              thickness: 1,
              color: Colors.grey.shade300,
              indent: 20,
              endIndent: 20,
            ),

            /// PAYMENT METHODS
             ListTile(
              title: Text("Payment Methods",
                 style: TextStyle(
                   fontSize: 17,
                   
                 ),
              ),
              leading: Icon(Icons.credit_card_outlined, color: Colors.orange,
              size: 25),
              trailing: IconButton(onPressed: (){},
               icon: Icon(Icons.arrow_forward_ios, color: Colors.orange)),
            ),

             Divider(
              thickness: 1,
              color: Colors.grey.shade300,
              indent: 20,
              endIndent: 20,
            ),

            /// PRE-BOOKED RIDES
             ListTile(
              title: Text("Pre-Booked Rides",
                 style: TextStyle(
                   fontSize: 17,
                   
                 ),
              ),
              leading: Icon(Icons.calendar_month_outlined, color: Colors.orange,
              size: 25),
              trailing: IconButton(onPressed: (){},
               icon: Icon(Icons.arrow_forward_ios, color: Colors.orange)),
            ),

             Divider(
              thickness: 1,
              color: Colors.grey.shade300,
              indent: 20,
              endIndent: 20,
            ),


            /// SETTINGS
             ListTile(
              title: Text("Settings",
                 style: TextStyle(
                   fontSize: 17,
                   
                 ),
              ),
              leading: Icon(Icons.settings_outlined, color: Colors.orange,
              size: 25),
              trailing: IconButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (_)=>SettingsPage()));
              },
               icon: Icon(Icons.arrow_forward_ios, color: Colors.orange)),
            ),

             Divider(
              thickness: 1,
              color: Colors.grey.shade300,
              indent: 20,
              endIndent: 20,
            ),

            /// EMERGENCY CONTACT
             ListTile(
              title: Text("Emergency Contact",
                 style: TextStyle(
                   fontSize: 17,
                   
                 ),
              ),
              leading: Icon(Icons.contact_emergency_outlined, color: Colors.orange,
              size: 25),
              trailing: IconButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (_)=>Emergency_Contact()
                )
                );
              },
               icon: Icon(Icons.arrow_forward_ios, color: Colors.orange)),
            ),

             Divider(
              thickness: 1,
              color: Colors.grey.shade300,
              indent: 20,
              endIndent: 20,
            ),


            /// HELP CENTER
             ListTile(
              title: Text("Help Center",
                 style: TextStyle(
                   fontSize: 17,
                   
                 ),
              ),
              leading: Icon(Icons.info_outline, color: Colors.orange,
              size: 25),
              trailing: IconButton(onPressed: (){
                Navigator.push(context,MaterialPageRoute(builder: (_)=>HelpCenter()
                )
                );
              },
               icon: Icon(Icons.arrow_forward_ios, color: Colors.orange)),
            ),

             Divider(
              thickness: 1,
              color: Colors.grey.shade300,
              indent: 20,
              endIndent: 20,
             ),
        ],
      )
      ),
    );
  }
}


class ProfileProvider extends ChangeNotifier{
  File? profileImage;

  final ImagePicker _picker = ImagePicker();

  Future<void> pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      profileImage = File(image.path);
      notifyListeners();
    }
}
}