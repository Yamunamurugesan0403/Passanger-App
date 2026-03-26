import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => EmergencyProvider(),
      child: const MaterialApp(home: Emergency_Contact()),
    ),
  );
}

class Emergency_Contact extends StatefulWidget {
  const Emergency_Contact({super.key});

  @override
  State<Emergency_Contact> createState() => _Emergency_ContactState();
}

class _Emergency_ContactState extends State<Emergency_Contact> {
  @override
  Widget build(BuildContext context) {
    final auth = context.watch<EmergencyProvider>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // ── HEADER ──────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back),
                  ),
                  const Expanded(
                    child: Text(
                      "Emergency Contact",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
                  auth.deletedItems.isNotEmpty
                      ? TextButton(
                          onPressed: () => auth.undoDelete(),
                          child: const Text("UNDO", style: TextStyle(color: Colors.orange)),
                        )
                      : const SizedBox(width: 48),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ── CONTACT LIST ─────────────────────────────────────
            Expanded(
              child: ListView.builder(
                itemCount: auth.contacts.length,
                itemBuilder: (context, index) {
                  bool isSelectAll = index == 0;
                  return ListTile(
                    leading: Checkbox(
                      value: auth.checkedList[index],
                      activeColor: Colors.orange,
                      onChanged: (value) => auth.toggleCheckbox(index, value!),
                    ),
                    title: Text(
                      auth.contacts[index],
                      style: TextStyle(
                        fontWeight: isSelectAll ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                    trailing: isSelectAll
                        ? null
                        : IconButton(
                            onPressed: () => auth.deleteContact(index),
                            icon: const Icon(Icons.cancel_outlined, color: Colors.orange),
                          ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      
      // ── BOTTOM NAVIGATION ──────────────────────────────────
      bottomNavigationBar: Container(
        height: 180,
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
        ),
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
             
                onPressed: () => auth.triggerAlert(), 
                style: ElevatedButton.styleFrom(
                  backgroundColor: auth.isAlertSent ? Colors.orange : Colors.grey,
                  foregroundColor: Colors.white,
                ),
                child: const Text("Send Alert"),
              ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                ),
                child: const Text("Add New Contact"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class EmergencyProvider extends ChangeNotifier {
  List<String> contacts = [
    "Select All",
    "Robert Alexader (Dad)",
    "Jane Alexander (Mom)",
    "Arlena McCoJoshua Doe (Brother)",
  ];

  List<bool> checkedList = [false, false, false, false];
  List<String> deletedItems = [];
  List<int> deletedIndexes = [];

  bool isAlertSent = false;

  void triggerAlert() {
    isAlertSent = true; 
    notifyListeners();
  }

  void toggleCheckbox(int index, bool value) {
    
    isAlertSent = false; 

    if (index == 0) {
      for (int i = 0; i < checkedList.length; i++) {
        checkedList[i] = value;
      }
    } else {
      checkedList[index] = value;
    }
    notifyListeners();
  }

  void deleteContact(int index) {
    deletedItems.add(contacts[index]);
    deletedIndexes.add(index);
    contacts.removeAt(index);
    checkedList.removeAt(index);
    notifyListeners();
  }

  void undoDelete() {
    if (deletedItems.isNotEmpty) {
      contacts.insert(deletedIndexes.last, deletedItems.last);
      checkedList.insert(deletedIndexes.removeLast(), false);
      deletedItems.removeLast();
      notifyListeners();
    }
  }
}
