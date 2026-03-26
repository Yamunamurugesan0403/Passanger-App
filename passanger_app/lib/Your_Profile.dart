import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:io'; 
import 'package:image_picker/image_picker.dart';

class MyProfile extends StatefulWidget {
  const MyProfile({super.key});

  @override
  State<MyProfile> createState() => _MyProfileState();
}

class _MyProfileState extends State<MyProfile> {

  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MyProfileProvider>();
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(child: 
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
        
               Padding(
                 padding: EdgeInsets.symmetric(horizontal: 20),
                 child: Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
               
                  ///Name field
               
                     Text("Name"),
                      SizedBox(height: 5),
                TextFormField(
                  controller: nameController,
                  decoration: InputDecoration(
                    hintText: "Enter your name",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ), 
               
                SizedBox(height: 20,),
               
                ///Phone number field
               
                Text("Phone Number"),
                      SizedBox(height: 5),
                TextFormField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(                 
                    hintText: "Enter your phone number",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ), 
               
                 SizedBox(height: 20,),
               
               
                ///Email field
               
               
                Text("Email"),
                      SizedBox(height: 5),
                TextFormField(
                  controller: emailController,
                  decoration: InputDecoration(
                    hintText: "example@gmail.com",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ), 
                
                SizedBox(height: 20,),
               
               
                Text("Gender"),
                 SizedBox(height: 5),
                DropdownButtonFormField<String>(
                  value: provider.selectedGender,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  items:  [
                    DropdownMenuItem(value: "Male",   child: Text("Male")),
                    DropdownMenuItem(value: "Female", child: Text("Female")),
                    DropdownMenuItem(value: "Others", child: Text("Others")),
                  ],
                  onChanged: (value) {
                    if (value != null) provider.changeGender(value);
                  },
                ),               
                   ],
                 ),      
                     ),
          ],
        )
        ),
      ),

      bottomNavigationBar:Container(
        height: 100,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              spreadRadius: 3,
              blurRadius: 4,
              color: Colors.black12,
              offset: Offset(0, -4)
            )
          ],
        ),
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            SizedBox(
              width: 700,
              height: 50,
              child: ElevatedButton(
  onPressed: () {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Profile updated successfully!"),
        backgroundColor: Colors.green,
      ),
    );
    Navigator.pop(context);
     },
  style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
  child: Text(
    "Update",
    style: TextStyle(color: Colors.white, fontSize: 15),
  ),
),
            ),
          ],
        ),
      ),
    );
  }
}


class MyProfileProvider extends ChangeNotifier{
  File? profileImage;

  String selectedGender = "Female";

  final ImagePicker _picker = ImagePicker();

  Future<void> pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      profileImage = File(image.path);
      notifyListeners();
    }
}

void changeGender(String value) {
    selectedGender = value;
    notifyListeners();
  }
}