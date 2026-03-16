import 'package:flutter/material.dart';
import 'package:passanger_app/location.dart';
import 'package:provider/provider.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {

  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final Profile=context.watch<profileController>();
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
                    onPressed: () {
                      Navigator.pop(context);
                    },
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
                      child: Icon(Icons.person, size: 80),
                    ),
                    Container(
                      padding: EdgeInsets.all(8),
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
                  ],
                ),
              ),

              SizedBox(height: 30),

              /// Name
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

              SizedBox(height: 20),

              /// Phone Number
              Text("Phone Number"),
              SizedBox(height: 5),

              Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [

                    /// Country Code Dropdown
                    DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: Profile.selectedCountry,
                        items: [
                          DropdownMenuItem(
                            value: "+1",
                            child: Text("+1"),
                          ),
                          DropdownMenuItem(
                            value: "+91",
                            child: Text("+91"),
                          ),
                          DropdownMenuItem(
                            value: "+65",
                            child: Text("+65"),
                          ),
                        ],
                        onChanged: (value) {
                          Profile.changeCountry(value!);
                        },
                      ),
                    ),

                    SizedBox(width: 10),

                    Container(
                      height: 25,
                      width: 1,
                      color: Colors.grey,
                    ),

                    SizedBox(width: 10),

                    /// Phone Input
                    Expanded(
                      child: TextField(
                        controller: phoneController,
                        keyboardType: TextInputType.phone,
                        decoration: InputDecoration(
                          hintText: "Enter phone number",
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),

              /// Gender
              Text("Gender"),
              SizedBox(height: 5),

              DropdownButtonFormField<String>(
                value: Profile.selectedGender,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                items: [
                  DropdownMenuItem(
                    value: "Male",
                    child: Text("Male"),
                  ),
                  DropdownMenuItem(
                    value: "Female",
                    child: Text("Female"),
                  ),
                  DropdownMenuItem(
                    value: "Others",
                    child: Text("Others"),
                  ),
                ],
                onChanged: (value) {
                 Profile.changeGender(value!);
                },
              ),

              SizedBox(height: 30),

              /// Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    print("Name: ${nameController.text}");
                    print("Phone: $Profile.SelectedCountry ${phoneController.text}");
                    print("Gender: $Profile.selectedGender");

                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>Location()));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: Text(
                    "Complete Profile",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                    ),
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

class profileController extends ChangeNotifier{
  String selectedCountry = "+1";
  String selectedGender = "Female";

  void changeCountry(String value){
    selectedCountry = value;
    notifyListeners();
  }

  void changeGender(String value){
    selectedGender = value;
    notifyListeners();
  }


}
