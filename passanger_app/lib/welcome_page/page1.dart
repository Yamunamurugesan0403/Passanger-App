import 'package:flutter/material.dart';
import 'package:passanger_app/welcome_page/page2.dart';

class PageOne extends StatefulWidget {
  const PageOne({super.key});

  @override
  State<PageOne> createState() => _PageOneState();
}

class _PageOneState extends State<PageOne> {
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
                    text: "Book a Ride ",
                    style: TextStyle(color: Colors.orange),
                  ),
                  TextSpan(
                    text: "Anywhere\n Anytime!",
                    style: TextStyle(color: Colors.black),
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
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  Row(
                    children: [
                      dot(isActive: true),
                      SizedBox(width: 5),
                      dot(isActive: false),
                      SizedBox(width: 5),
                      dot(isActive: false),
                      SizedBox(width: 5),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => PageTwo()),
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
    path.lineTo(0,h-80);
    path.quadraticBezierTo(w/2,h+10,w,h-80);
    path.lineTo(w,0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;
  }
}