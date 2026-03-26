import 'package:flutter/material.dart';
import 'package:passanger_app/Add_Card.dart';
import 'package:passanger_app/Book_a_ride.dart';
import 'package:passanger_app/Pay_cash.dart';
import 'package:passanger_app/RequestRide.dart';
import 'package:provider/provider.dart';

class Payment extends StatefulWidget {
  const Payment({super.key});

  @override
  State<Payment> createState() => _PaymentState();
}

class _PaymentState extends State<Payment> {
  @override
  Widget build(BuildContext context) {
    final auth = context.watch<PaymentController>();
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      body: SingleChildScrollView(
        padding: EdgeInsets.only(top: 50, left: 10, right: 10),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// HEADER
            Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.arrow_back_ios, size: 25),
                ),

                Expanded(
                  child: Text(
                    "Payment Methods",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                  ),
                ),

                SizedBox(width: 30),
              ],
            ),

            SizedBox(height: 30),

            /// CASH TITLE
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Cash",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
            ),

            SizedBox(height: 10),

            /// CASH CONTAINER
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),

              child: ListTile(
                leading: Icon(Icons.wallet, color: Colors.orange, size: 25),

                title: Text("Cash", style: TextStyle(color: Colors.grey)),

                trailing: Radio(
                  value: 0,
                  activeColor: Colors.orange,
                  groupValue: auth.SelectedIndex,
                  onChanged: (value) {
                    auth.selectOption(value!);
                  },
                ),
              ),
            ),

            SizedBox(height: 20),

            /// WALLET TITLE
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Wallet",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
            ),

            SizedBox(height: 10),

            /// WALLET CONTAINER
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),

              child: ListTile(
                leading: Icon(
                  Icons.account_balance_wallet,
                  color: Colors.orange,
                ),

                title: Text("Wallet", style: TextStyle(color: Colors.grey)),

                trailing: Radio(
                  value: 1,
                  activeColor: Colors.orange,
                  groupValue: auth.SelectedIndex,
                  onChanged: (value) {
                    auth.selectOption(value!);
                  },
                ),
              ),
            ),

            SizedBox(height: 20),

            /// CARD TITLE
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Credit & Debit Card",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
            ),

            SizedBox(height: 10),

            /// CARD CONTAINER
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),

              child: ListTile(
                leading: Icon(Icons.credit_card, color: Colors.orange),

                title: Text("Add Card", style: TextStyle(color: Colors.grey)),

                trailing: IconButton(
                  onPressed: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder:
                            (_)=>VisaCard()
                        )
                    );
                  },
                  icon: Icon(
                    Icons.arrow_forward_ios,
                    size: 18,
                    color: Colors.orange,
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),
              child: ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: auth.MYPaymentOptions.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(auth.MYPaymentOptions[index]),

                    leading: Image.asset(
                      auth.paymentImages[index],
                      width: 30,
                      height:30
                    ),

                    trailing: Transform.scale(
                      scale: 1.3,
                      child: Radio(
                        value: index +2,
                        activeColor: Colors.orange,
                        groupValue: auth.SelectedIndex,
                        onChanged: (value) {
                          auth.selectOption(value!);
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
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
    Navigator.pop(context);
    // if (auth.SelectedIndex == -1) {
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     SnackBar(
    //       content: Text("Please select a payment method"),
    //       backgroundColor: Colors.red,
    //     ),
    //   );
    //   return;
    // }

    // if (auth.SelectedIndex == 0) {

    //   Navigator.push(
    //     context,
    //     MaterialPageRoute(builder: (_) => Pay()),
    //   );
    // } else {
     
    //   Navigator.pop(context);
    // }
  },
  style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
  child: Text(
    "Confirm Payment",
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

class PaymentController extends ChangeNotifier {
  List<String> MYPaymentOptions = ["Paypal", "Apple Pay", "Google Pay"];
  List<String> paymentImages = [
    "assets/images/paypal_img.png",
    "assets/images/apple_icon.png",
    "assets/images/google_icon.png"
  ];
  
  int SelectedIndex = -1;

  String selectedLabel = "Cash"; 

  void selectOption(int index) {
    SelectedIndex = index;
 
    if (index == 0) selectedLabel = "Cash";
    else if (index == 1) selectedLabel = "Wallet";
    else selectedLabel = MYPaymentOptions[index - 2];
    notifyListeners();
  }
}