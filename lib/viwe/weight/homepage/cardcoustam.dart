import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mytech/const/constans/appcolors.dart';

class Cardcoustom extends StatelessWidget {
  final String image;
  final String text;
  const Cardcoustom({super.key, required this.image, required this.text});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
     
      height: 150,
      child: Card(
         color: Appcolors.therdcolor,
        child: Column(
          children: [
            Container(
              //color: Appcolors.white,
              margin: EdgeInsets.only(top: 19),
              height: 80,
              child: SvgPicture.asset(image,colorFilter:ColorFilter.srgbToLinearGamma() ,),
            ),
            Container(margin: EdgeInsets.only(top: 10),
              child: Text(text, style: Theme.of(context).textTheme.headlineLarge)),
          ],
        ),
      ),
    );
  }
}
