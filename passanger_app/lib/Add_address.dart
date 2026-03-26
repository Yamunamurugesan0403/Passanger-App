import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:passanger_app/savedPlaces.dart'; // ✅ import பண்ணு

class AddAddressPage extends StatefulWidget {
  const AddAddressPage({super.key});

  @override
  State<AddAddressPage> createState() => _AddAddressPageState();
}

class _AddAddressPageState extends State<AddAddressPage> {
  final TextEditingController addressController = TextEditingController();
  final TextEditingController floorController = TextEditingController();
  final TextEditingController landmarkController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AddAddressProvider>();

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
                      "Add Address",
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
          ],
        ),
      ),

      bottomNavigationBar: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.3),
                spreadRadius: 5,
                blurRadius: 7,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              SizedBox(height: 10),

              Text(
                "Save address as *",
                style: TextStyle(fontSize: 17, color: Colors.grey),
              ),

              SizedBox(height: 10),

              // ── Address Type Buttons ──────────────────────────
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _typeButton(context, provider, "Home"),
                    SizedBox(width: 10),
                    _typeButton(context, provider, "Office"),
                    SizedBox(width: 10),
                    _typeButton(context, provider, "Parent's house"),
                    SizedBox(width: 10),
                    _typeButton(context, provider, "Friend's house"),
                  ],
                ),
              ),

              SizedBox(height: 15),

              Text(
                "Complete address",
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 10),

              Container(
                height: 120,
                padding: EdgeInsets.only(left: 10, top: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.grey, width: 2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextFormField(
                  controller: addressController,
                  decoration: InputDecoration(
                    hintText: "Enter address *",
                    border: InputBorder.none,
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 15),
                  ),
                ),
              ),

              SizedBox(height: 15),

              Text(
                "Floor",
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              TextFormField(
                controller: floorController,
                decoration: InputDecoration(
                  hintText: "Enter floor",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              SizedBox(height: 15),

              Text(
                "Landmark",
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              TextFormField(
                controller: landmarkController,
                decoration: InputDecoration(
                  hintText: "Enter Landmark",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              SizedBox(height: 20),

              // ── Save Button ───────────────────────────────────
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    if (addressController.text.isNotEmpty) {

                      // ✅ SavedPlaces provider-ல add பண்ணு
                      String fullAddress =
                          "${provider.selectedType}: ${addressController.text}";

                      context
                          .read<CheckBoxController>()
                          .addPlace(fullAddress);

                      // ✅ Success message
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Address saved successfully!"),
                          backgroundColor: Colors.orange,
                          duration: Duration(seconds: 2),
                        ),
                      );

                      // ✅ Back to SavedPlaces
                      Navigator.pop(context);

                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Please enter address!"),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    "Save Address",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),

              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  // ── Address Type Button Widget ──────────────────────────────
  Widget _typeButton(
      BuildContext context, AddAddressProvider provider, String type) {
    bool isSelected = provider.selectedType == type;

    return ElevatedButton(
      onPressed: () {
        context.read<AddAddressProvider>().selectType(type);
      },
      style: ElevatedButton.styleFrom(
        // ✅ Selected-ஆ இருந்தா orange, இல்லன்னா white
        backgroundColor: isSelected ? Colors.orange : Colors.white,
        foregroundColor: isSelected ? Colors.white : Colors.orange,
        side: BorderSide(color: Colors.orange),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      child: Text(type, style: TextStyle(fontSize: 15)),
    );
  }
}

// ─── PROVIDER ────────────────────────────────────────────────────────────────

class AddAddressProvider extends ChangeNotifier {
  String selectedType = "Home"; // Default selection

  void selectType(String type) {
    selectedType = type;
    notifyListeners();
  }
}