import 'package:flutter/material.dart';
import 'package:passanger_app/authendication/signIn_page.dart';
import 'package:passanger_app/welcome_page/page1.dart';
import 'package:easy_localization/easy_localization.dart';

class welcome_page extends StatefulWidget {
  const welcome_page({super.key});

  @override
  State<welcome_page> createState() => _welcome_pageState();
}

class _welcome_pageState extends State<welcome_page> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white
        ),
        child: Column(
          children: [
            ClipPath(
              clipper: WelcomeClipper(),
              child: SizedBox(
                height: MediaQuery.of(context).size.height*0.7,
                child: Image.asset(
                  'assets/images/welcome_img1.jpg',
                  fit: BoxFit.cover,
                ),
              ),
            ),
             SizedBox(height: 20),

            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                text: 'Welcome to Your ',
                style: TextStyle(color: Colors.black, fontSize: 25),
                children: [
                  TextSpan(
                    text: 'Ultimate \n Transportation Solution',
                    style: TextStyle(color: Colors.orange, fontSize: 25),
                  )
                ],
              ),
            ),

            SizedBox(height: 20),

               Text(
              'Lorem ipsum dolor sit amet,consectetur\n'
                  'adipiscing elit, sed do eiusmod tempor incidunt'.tr(),
              style: TextStyle(color: Colors.grey),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 10),

            // Container(
            //   height: 50,
            //   margin: EdgeInsets.all(20),
            //   width: double.infinity,
            //   child: ElevatedButton(
            //     style: ElevatedButton.styleFrom(
            //       backgroundColor: Colors.orange
            //     ),
            //     onPressed: () {
            //       Navigator.pushReplacement(context, MaterialPageRoute(
            //           builder: (_)=>PageOne())
            //       );
            //     },
            //
            //     child: Text(
            //       "Let's Get Started",
            //       style: TextStyle(color: Colors.white),
            //     ),
            //   ),
            // ),

            SizedBox(height:50),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Already  have an account ?',
                  style: TextStyle(fontSize: 15),
                ),
                TextButton(onPressed: (){
                    Navigator.pushReplacement(context,
                    MaterialPageRoute(builder: (_)=> SignIn()));
                },
                    child: Text('Sign In',
                    style: TextStyle(color: Colors.orange),))
              ],
            )
          ],
        ),
      ),
    );
  }
}

class WelcomeClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    double w = size.width;
    double h = size.height;
    final path = Path();
    path.lineTo(0, h - 100);
    path.quadraticBezierTo(w / 2, h + 50, w, h - 100);
    path.lineTo(w, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;
  }
}
