import 'package:flutter/material.dart';

class Logoimage extends StatelessWidget {
  final String image;
  const Logoimage({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      child: Stack(
        children: [
          Image.asset(height: 240, image),
          Positioned(
            bottom: 25,
            left: 70,
            child: Text(
              "MyTech",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold,),
            ),
          ),
        ],
      ),
    );
  }
}
