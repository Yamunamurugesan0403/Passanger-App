import 'package:flutter/material.dart';
import 'package:passanger_app/authendication/signIn_page.dart';
import 'package:passanger_app/welcome_page/page1.dart';
import 'package:passanger_app/welcome_page/page2.dart';

class PageThree extends StatefulWidget {
  const PageThree({super.key});

  @override
  State<PageThree> createState() => _PageThreeState();
}

class _PageThreeState extends State<PageThree> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(color: Colors.white),
        child: Column(
          children: [
            ClipPath(
              clipper: UShapeImageClipper(),
              child: SizedBox(
                height: MediaQuery.of(context).size.height*0.6,
                child: Image.asset(
                  "assets/images/map image.jpeg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 20),
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: TextStyle(fontSize: 26.0, fontWeight: FontWeight.bold),
                children: [
                  TextSpan(
                    text: "Elevate Your ",
                    style: TextStyle(color: Colors.black),
                  ),
                  TextSpan(
                    text: "Ride Tracking \n Experience",
                    style: TextStyle(color: Colors.orange),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            Text(
              "Lorem ipsum dolor sit amet, consectetur \nadipiscing elit, sed do eiusmod tempor incididunt",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w700),
            ),
            SizedBox(height: 80),
            SizedBox(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => PageTwo()),
                      );
                    },
                    child: Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.orange),
                      ),
                      child: Icon(Icons.arrow_back, color: Colors.orange),
                    ),
                  ),
                  Row(
                    children: [
                      dot(isActive: false),
                      SizedBox(width: 5),
                      dot(isActive: false),
                      SizedBox(width: 5),
                      dot(isActive: true),
                      SizedBox(width: 5),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => SignIn()),
                      );
                    },
                    child: Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Colors.orange,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.arrow_forward, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget dot({required bool isActive}) {
  return Container(
    height: 10,
    width: 10,
    decoration: BoxDecoration(
      color: isActive ? Colors.orange : Colors.orange.shade200,
      shape: BoxShape.circle,
    ),
  );
}

class UShapeImageClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    double w = size.width;
    double h = size.height;

    final path = Path();

    path.lineTo(0, h - 80);
    path.quadraticBezierTo(w / 2, h + 10, w, h - 80);
    path.lineTo(w, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;
  }
}
