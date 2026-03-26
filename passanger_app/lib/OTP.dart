import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
class OTP extends StatefulWidget {
  const OTP({super.key});

  @override
  State<OTP> createState() => _OTPState();
}

class _OTPState extends State<OTP> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 20,
            child: IconButton(onPressed: (){},
             icon: Icon(Icons.arrow_back)
             ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Verify Code",
            style: TextStyle(
            fontSize: 18
            ),
            ),
            SizedBox(height: 10,),
            Text("Please enter the code we just sent to email",
            style: TextStyle(color: Colors.grey,
            fontSize: 15)
            ),
            SizedBox(height: 10,),
            Text("example@email.com",
            style: TextStyle(color: Colors.orange,
            fontSize: 10)
            )
          ],
          )
        ],
      ),
      ),
    );
  }
}