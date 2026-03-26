import 'package:flutter/material.dart';
import 'package:passanger_app/Password_Manager.dart';
import 'package:passanger_app/authendication/signIn_page.dart';
class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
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
                      "Settings",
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

           

            ListTile(
              leading: Icon(Icons.lock,color: Colors.orange, size: 25),
              title: Text("Password Manager"),
              trailing: IconButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (_)=>PasswordManagerPage()));
              },
               icon: Icon(Icons.arrow_forward_ios, size: 25, color: Colors.orange)),
            ),

            Divider(
              indent: 20,
              endIndent: 20,
            ),

            ListTile(
  leading: const Icon(Icons.logout, color: Colors.orange, size: 25), // Changed icon to logout
  title: const Text("Logout"), // Changed text to Logout
  trailing: IconButton(
    onPressed: () {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text("Logout"),
            content: const Text("Are you sure you want to log out?"),
            actions: [
              // Cancel Button
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
              ),
              // Logout/Confirm Button
              TextButton(
                onPressed: () {
                  
                  Navigator.push(context,MaterialPageRoute(builder: (_)=>SignIn()));
                },
                child: const Text("Logout", style: TextStyle(color: Colors.red)),
              ),
            ],
          );
        },
      );
    },
    icon: const Icon(Icons.arrow_forward_ios, size: 25, color: Colors.orange),
  ),
),

          ],
        ),
      ),
    );
  }
}