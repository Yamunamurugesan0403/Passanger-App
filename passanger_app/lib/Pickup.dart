import 'package:flutter/material.dart';
import 'package:passanger_app/savedPlaces.dart';
import 'package:provider/provider.dart';

class pickUp extends StatefulWidget {
  const pickUp({super.key});

  @override
  State<pickUp> createState() => _pickUpState();
}

class _pickUpState extends State<pickUp> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Stack(
        children: [

          /// BACKGROUND IMAGE
          SizedBox(
            height: double.infinity,
            width: double.infinity,
        child:
        Consumer<ZoomProvider>(
            builder: (context,ZoomProvider,child){
              return AnimatedScale(scale: ZoomProvider.scale,
                duration: Duration(milliseconds: 200),
                child: Image.asset(
                  "assets/images/map image.jpeg",
                  fit: BoxFit.cover,
                ),
              );
            }
        )

          ),

          /// MAIN CONTENT
          Column(
            children: [

              /// HEADER
              Container(
                height: 150,
                padding: EdgeInsets.only(top: 40),
                child: Stack(
                  alignment: Alignment.center,
                  children: [

                    /// BACK BUTTON
                    Align(
                      alignment: Alignment.centerLeft,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          shape: CircleBorder(),
                          backgroundColor: Colors.white,
                          elevation: 2,
                        ),
                        child: Icon(
                          Icons.arrow_back,
                          size: 25,
                          color: Colors.black,
                        ),
                      ),
                    ),

                    /// TITLE
                    Text(
                      "Pick-up",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),

              /// LOCATION SEARCH BOX
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: TextFormField(
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    hintText: "6391 Elgin St. Celina, Delawa...",
                    prefixIcon: Icon(
                      Icons.circle,
                      size: 15,
                      color: Colors.orange,
                    ),
                    suffixIcon: IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.close,
                        color: Colors.orange,
                      ),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),
            ],
          ),

          /// LOCATION FLOATING BUTTON
          Positioned(
            bottom: 30,
            right: 20,
                  child: Container(
                    height: 55,
                    width: 55,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: IconButton(
                        onPressed: () {
                          context.read<ZoomProvider>().ZoomButton();
                        },
                        icon: Icon(
                          Icons.location_searching,
                          color: Colors.orange,
                        )
                    ),
                  ),
          )
            ],
          ),

      /// BOTTOM CONFIRM BUTTON
      bottomNavigationBar: Container(
        height: 100,
        padding: EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, -4),
            )
          ],
        ),
        child: ElevatedButton(
          onPressed: () {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>SavedPlaces()));
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            minimumSize: Size(double.infinity, 55),
          ),
          child: Text(
            'Confirm Location',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ),
    );
  }
}

class ZoomProvider extends ChangeNotifier{
  double scale =1.0;
  void ZoomButton() {
    if(scale==1){
      scale=1.5;
    }else{
      scale=1;
    }
    notifyListeners();
  }
}