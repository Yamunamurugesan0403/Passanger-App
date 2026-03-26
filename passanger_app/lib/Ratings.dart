import 'package:flutter/material.dart';
import 'package:passanger_app/current_location.dart';
import 'package:provider/provider.dart';

class Ratings extends StatefulWidget {
  const Ratings({super.key});

  @override
  State<Ratings> createState() => _RatingsState();
}

class _RatingsState extends State<Ratings> {

  @override
  Widget build(BuildContext context) {
    final ratingProvider = Provider.of<RatingProvider>(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding:EdgeInsets.all(20),
            child: Column(
              children: [
                // Top Navigation Row
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon:Icon(Icons.arrow_back),
                    ),
                    Expanded(
                      child: Center(
                        child: Text(
                          "Ratings",
                          style: TextStyle(
                              fontSize: 17, fontWeight: FontWeight.w500),
                        ),
                      ),
                    ),
                    SizedBox(width: 48), // Balancing the back button space
                  ],
                ),
        
                SizedBox(height: 40),
        
                // Profile Section
                CircleAvatar(
                  radius: 40,
                ),
                SizedBox(height: 15),
                Text(
                  "Jenny Wilson",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
        
                // Vehicle Details Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children:  [
                    Text(
                      "Hyundai Verna",
                      style: TextStyle(color: Colors.grey, fontSize: 15),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Icon(Icons.circle, size: 8, color: Colors.orange),
                    ),
                    Text(
                      "GR 678-UVWX",
                      style: TextStyle(color: Colors.grey, fontSize: 15),
                    ),
                  ],
                ),
        
                const SizedBox(height: 30),
        
                const Text(
                  "How was your trip with\nJenny Wilson",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                ),
        
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 30),
                  child: Divider(indent: 20, endIndent: 20),
                ),
        
                const Text(
                  "Your overall rating",
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
                SizedBox(height: 20,),
        
                //STAR ICON
        
                Consumer<RatingProvider>(
                  builder: (context, provider, child) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center, // Center the stars
                      children: List.generate(5, (index) {
                        // index starts at 0, so star 1 is index 0
                        int starValue = index + 1;
        
                        return IconButton(
                          onPressed: () => provider.setRating(starValue.toInt()),
                          icon: Icon(
                            // Fill the star if the rating is >= current star value
                            provider.rating >= starValue
                                ? Icons.star
                                : Icons.star_border,
                            color: Colors.orange,
                            size: 35,
                          ),
                        );
                      }),
                    );
                  },
                ),
                SizedBox(height: 20,),
                Divider(height: 1,),
                SizedBox(height: 20,),
        
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text("Add detailed review",
                    style: TextStyle(fontSize: 17),
                    ),
                    Container(
                      height: 200,
                      width: 380,
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: Colors.grey,
                          width: 2
                        ),
                        borderRadius: BorderRadius.circular(10)
                      ),
                      child: TextFormField(
                        decoration: InputDecoration(
                          hintText: "Enter here",
                          border: InputBorder.none,
                          hintStyle: TextStyle(
                            color: Colors.grey,
                            fontSize: 15
                          )
                        ),
                      )
                    )
                  ],
                ),
        
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding:EdgeInsets.all(16),
        child: SizedBox(
          height: 55,
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              if (ratingProvider.isFiveStar){
                Navigator.push(context, MaterialPageRoute(builder: (_)=>CurrentLocation())
                );
              }

            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              "Submit",
              style: TextStyle(fontSize: 17,
              color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class RatingProvider extends ChangeNotifier {
  int _rating = 0;

  int get rating => _rating;

  void setRating(int value) {
    _rating = value;
    notifyListeners();
  }
  bool get isFiveStar => _rating ==5;
}