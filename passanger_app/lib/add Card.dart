import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class VisaCard extends StatefulWidget {
  const VisaCard({super.key});

  @override
  State<VisaCard> createState() => _VisaCardState();
}

class _VisaCardState extends State<VisaCard> {
  @override
  Widget build(BuildContext context) {
    final auth =context.watch<CardProvider>();
    return Scaffold(
      body: SingleChildScrollView(
        padding:  EdgeInsets.only(top: 50, left: 15, right: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// TOP BAR
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon:  Icon(Icons.arrow_back),
                ),
                 SizedBox(width: 20),
                 Expanded(
                  child: Text(
                    "Add Card",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                 SizedBox(width: 40)
              ],
            ),

            SizedBox(height: 20),

            /// CARD IMAGE
            Container(
              height: 200,
              alignment: Alignment.center,
              child: Image.asset("assets/images/visa_card.png"),
            ),

             SizedBox(height: 25),

            /// CARD HOLDER NAME
            Text(
              "Card Holder Name",
              style: TextStyle(fontSize: 17),
            ),

             SizedBox(height: 10),

            TextFormField(
              decoration: InputDecoration(
                hintText: "Esther Howard",
                contentPadding:  EdgeInsets.all(20),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),

             SizedBox(height: 20),

            /// CARD NUMBER
             Text(
              "Card Number",
              style: TextStyle(fontSize: 17),
            ),

            SizedBox(height: 10),

            TextFormField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "0987 6543 2109 0987",
                contentPadding:  EdgeInsets.all(20),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),

            SizedBox(height: 20),

            /// EXPIRY DATE + CVV
            Row(
              children: [

                /// EXPIRY DATE
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       Text(
                        "Expiry Date",
                        style: TextStyle(fontSize: 17),
                      ),
                      SizedBox(height: 10),
                      TextFormField(
                        decoration: InputDecoration(
                          hintText: "02/30",
                          contentPadding: EdgeInsets.all(20),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                 SizedBox(width: 15),

                /// CVV
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       Text(
                        "CVV",
                        style: TextStyle(fontSize: 17),
                      ),
                       SizedBox(height: 10),
                      TextFormField(
                        keyboardType: TextInputType.number,
                        obscureText: true,
                        decoration: InputDecoration(
                          hintText: "000",
                          contentPadding:  EdgeInsets.all(20),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 20,),
            Row(
              children: [
                Checkbox(
                  value:auth.isChecked,
                  activeColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(3)
                  ),
                  onChanged: (value) {
                    auth.togglecheckbox( value!);
                  },
                ),
                SizedBox(width: 10,),
                Text("Save Card")
              ],
            )
          ],
        ),
      ),
      bottomNavigationBar: Container(
        width: 700,
          height: 100,
        padding: EdgeInsets.all(20),
        child:ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          child:  Text(
            "Add Card",
            style: TextStyle(fontSize: 18,
            color: Colors.white),
          ),
        ),
      )
    );
  }
}


class CardProvider extends ChangeNotifier{

  bool isChecked=false;
  void togglecheckbox(bool value){
    isChecked=value;
    notifyListeners();
  }

  String errorMessage="";

  Future<void> AddCard(String HolderName, String CardNumber , String ExpiryDate , String Cvv) async {
    if (HolderName.isEmpty || CardNumber.isEmpty || ExpiryDate.isEmpty || Cvv.isEmpty) {
      errorMessage = "Fields cannot be empty";
      notifyListeners();
      return;
    }
    errorMessage = "";
    notifyListeners();
  }
}