import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// import 'package:mobile_scanner/mobile_scanner.dart';
class E_receipt extends StatefulWidget {
  const E_receipt({super.key});

  @override
  State<E_receipt> createState() => _E_receiptState();
}

class _E_receiptState extends State<E_receipt> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:SafeArea(
        child: Column(
          children: [
            Padding(
              padding:EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon:Icon(Icons.arrow_back),
                  ),
                    Expanded(
                    child: Text(
                      "E-Receipt",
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
            ),
            SizedBox(
              height: 5,
            ),
            
            Container(
              height: 200,
              width: double.infinity,
              padding: EdgeInsets.all(20),
              child: Image.asset("assets/images/barcode.jpg"),
            ),
            SizedBox(height: 5,),
            Container(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                      //1ST ROW

                      Text("Booking ID",
                      style: TextStyle(color: Colors.grey,
                      fontSize: 16),
                      ),
                      Text("#854hg23",style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  SizedBox(height: 20,),
                  Divider(height: 5,),
                  SizedBox(height: 20,),

                  //2st ROW

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Driver",
                        style: TextStyle(color: Colors.grey,
                            fontSize: 16),
                      ),
                      Text("Jenny Wilson",style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  SizedBox(height: 10,),

                  //3ND ROW

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Car Number",
                        style: TextStyle(color: Colors.grey,
                            fontSize: 16),
                      ),
                      Text("GR 678-UVWX",style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  SizedBox(height: 10,),

                  //4RD ROW

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Car Model",
                        style: TextStyle(color: Colors.grey,
                            fontSize: 16),
                      ),
                      Text("Hyundai Verna",style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  SizedBox(height: 10,),

                  //5TH ROW

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Car Color",
                        style: TextStyle(color: Colors.grey,
                            fontSize: 16),
                      ),
                      Text("White",style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  SizedBox(height: 20,),
                  Divider(height: 5,),
                  SizedBox(height: 20,),


                  //6TH ROW

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Cost Per Mile",
                        style: TextStyle(color: Colors.grey,
                            fontSize: 16),
                      ),
                      Text("\$1.25",style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  SizedBox(height: 10,),

                  //7TH ROW

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Estimated Mile",
                        style: TextStyle(color: Colors.grey,
                            fontSize: 16),
                      ),
                      Text("10",style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  SizedBox(height: 20,),
                  Divider(height: 5,),
                  SizedBox(height: 20,),


                  //8TH ROW

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Total",
                        style: TextStyle(color: Colors.grey,
                            fontSize: 16),
                      ),
                      Text("\$12.5",style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),

                  SizedBox(height: 20,),
                  Divider(height: 5,),
                  SizedBox(height: 20,),

                  //9th ROW

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Name",
                        style: TextStyle(color: Colors.grey,
                            fontSize: 16),
                      ),
                      Text("Esther Howard",style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  SizedBox(height: 10,),

                  //10th ROW

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Phone Number",
                        style: TextStyle(color: Colors.grey,
                            fontSize: 16),
                      ),
                      Text("+1(208) 555-0112",style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  SizedBox(height: 10,),

                  //11th ROW

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Transaction ID",
                        style: TextStyle(color: Colors.grey,
                            fontSize: 16),
                      ),
                      Text("#RE2564HG23",
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
      bottomNavigationBar: Container(
        height: 100,
        width: double.infinity,
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              spreadRadius: 5,
              offset: Offset(0, -5)
            ),
          ],
        ),
        child: ElevatedButton(onPressed: (){
          Navigator.pop(context);
        },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange
            ),
            child: Text("Download E-Receipt",
            style: TextStyle(color: Colors.white,
            fontSize: 18),
            )
        ),
      ),
    );
  }
}
class receiptProvider extends ChangeNotifier{

}

