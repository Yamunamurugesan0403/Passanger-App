import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import 'package:passanger_app/Location.dart';
import 'package:provider/provider.dart';

class ProfileController extends ChangeNotifier {
  String selectedCountry = "+1";
  String selectedGender = "Female";
  File? profileImage;

  final ImagePicker _picker = ImagePicker();

  void changeCountry(String value) {
    selectedCountry = value;
    notifyListeners();
  }

  void changeGender(String value) {
    selectedGender = value;
    notifyListeners();
  }

  Future<void> pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      profileImage = File(image.path);
      notifyListeners();
    }
  }
}


class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ProfileController>();

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.arrow_back),
                  ),
                   Expanded(
                    child: Center(
                      child: Text(
                        "Complete your profile",
                        style: TextStyle(fontSize: 20),
                      ),
                    ),
                  ),
                   SizedBox(width: 40),
                ],
              ),

               SizedBox(height: 10),

              Text(
                "Don't worry, only you can see your personal data. No one else will be able to see it.",
                style: TextStyle(color: Colors.grey),
                textAlign: TextAlign.center,
              ),

               SizedBox(height: 30),

              Center(
                child: Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    CircleAvatar(
                      radius: 70,
                      backgroundColor: Colors.grey.shade200,
                      backgroundImage: controller.profileImage != null
                          ? FileImage(controller.profileImage!)
                          : null,
                      child: controller.profileImage == null
                          ? Icon(Icons.person, size: 80)
                          : null,
                    ),


                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: GestureDetector(
                        onTap: () => controller.pickImage(),
                        child: Container(
                          height: 35,
                          width: 35,
                          decoration: BoxDecoration(
                            color: Colors.orange,
                            shape: BoxShape.circle,
                          ),
                          child:  Icon(
                            Icons.edit,
                            size: 18,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

               SizedBox(height: 30),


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

              const SizedBox(height: 20),


              const Text("Phone Number"),
              const SizedBox(height: 5),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [

                    DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: controller.selectedCountry,
                        items:[
                          DropdownMenuItem(value: "+1",  child: Text("+1")),
                          DropdownMenuItem(value: "+91", child: Text("+91")),
                          DropdownMenuItem(value: "+65", child: Text("+65")),
                        ],
                        onChanged: (value) {
                          if (value != null) controller.changeCountry(value);
                        },
                      ),
                    ),

                     SizedBox(width: 10),
                    Container(height: 25, width: 1, color: Colors.grey),
                     SizedBox(width: 10),

                    Expanded(
                      child: TextField(
                        controller: phoneController,
                        keyboardType: TextInputType.phone,
                        decoration:  InputDecoration(
                          hintText: "Enter phone number",
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

               SizedBox(height: 20),

               Text("Gender"),
               SizedBox(height: 5),
              DropdownButtonFormField<String>(
                value: controller.selectedGender,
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
                  if (value != null) controller.changeGender(value);
                },
              ),

             SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    // Fixed: use controller.selectedCountry (not interpolation bug)
                    print("Name: ${nameController.text}");
                    print("Phone: ${controller.selectedCountry} ${phoneController.text}");
                    print("Gender: ${controller.selectedGender}");

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const Location()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: const Text(
                    "Complete Profile",
                    style: TextStyle(color: Colors.white, fontSize: 15),
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}