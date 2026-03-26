import 'package:flutter/material.dart';
import 'package:passanger_app/Book_a_ride.dart';
import 'package:passanger_app/Destination.dart';
import 'package:provider/provider.dart';

class SavedPlaces extends StatelessWidget {
  const SavedPlaces({super.key});

  @override 
  Widget build(BuildContext context) {

    final auth = context.watch<CheckBoxController>();

    return Scaffold(
      body: Column(
        children: [

          const SizedBox(height: 40),

          /// HEADER
          Row(
            children: [

              IconButton(
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_)=>
                              Destination())
                  );
                },
                icon: const Icon(Icons.arrow_back),
              ),

              const SizedBox(width: 10),

              const Expanded(
                child: Text(
                  "Saved Places",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                  ),
                ),
              ),

              auth.deletedItems.isNotEmpty
                  ? TextButton(
                onPressed: () {
                  auth.undoDelete();
                },
                child: const Text(
                  "UNDO",
                  style: TextStyle(
                    color: Colors.orange,
                    fontSize: 15,
                  ),
                ),
              )
                  : const SizedBox(),

            ],
          ),

          /// LIST
          Expanded(
            child: ListView.builder(
              itemCount: auth.myLocationList.length,
              itemBuilder: (context, index) {

                return ListTile(
                  title: Text(auth.myLocationList[index]),

                  leading: Transform.scale(
                    scale: 1.3,
                    child: Radio(
                      value: index,
                      activeColor: Colors.orange,
                      groupValue: auth.selectedIndex,
                      onChanged: (value) {
                        auth.selectLocation(value!);
                      },
                    ),
                  ),

                  trailing: IconButton(
                    onPressed: () {
                      auth.deletePlace(index);
                    },
                    icon: const Icon(
                      Icons.cancel_outlined,
                      color: Colors.orange,
                      size: 25,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        height: 100,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
          padding: EdgeInsets.all(20),
          child:
          Column(
            children: [
              SizedBox(
                height: 50,
                width: double.infinity,
                child: ElevatedButton(onPressed: (){
                  Navigator.pushReplacement(context,
                      MaterialPageRoute(
                          builder: (_)=>
                              BookRidePage()
                      )
                  );
                },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange
                  ),
                  child:Text('Continue',
                    style: TextStyle(color: Colors.white,
                      fontSize: 18
                    ),
                  ),
                ),
              ),
            ],
          )
      ),
    );
  }
}

class CheckBoxController extends ChangeNotifier {

  List<String> myLocationList = [
    "2972 Westheimer Rd.San..",
    "2118 Thornidge Cir.Syra..",
    "6391 Elgin St.Celina,Dela..",
    "2715 Ash Dr.San Jose,so..",
    "4140 parker rd. Sllemtow..",
    "4117 Washington Ave..."
  ];

  int selectedIndex = -1;

  List<String> deletedItems = [];
  List<int> deletedIndexes = [];

  void selectLocation(int index) {
    selectedIndex = index;
    notifyListeners();
  }

  void deletePlace(int index) {

    deletedItems.add(myLocationList[index]);
    deletedIndexes.add(index);

    myLocationList.removeAt(index);

    notifyListeners();
  }

  void undoDelete() {

    if (deletedItems.isNotEmpty && deletedIndexes.isNotEmpty) {

      String item = deletedItems.removeLast();
      int index = deletedIndexes.removeLast();

      if (index <= myLocationList.length) {
        myLocationList.insert(index, item);
      } else {
        myLocationList.add(item);
      }

      notifyListeners();
    }
  }

  void addPlace(String address) {
    myLocationList.add(address);
    notifyListeners();
  }
}