import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mytech/const/constans/appcolors.dart';
import 'package:mytech/const/constans/approutes.dart';
import 'package:mytech/viwe/weight/auth/costumboutton.dart';

class SuccessceartaCount extends StatelessWidget {
  const SuccessceartaCount({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        body: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
                gradient: LinearGradient(
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    tileMode: TileMode.clamp,
                    colors: [
                  Appcolors.scondecolor,
                  Appcolors.white,
                  Appcolors.scondecolor,
                ])),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                const Text("Success",
                    style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                Icon(
                  Icons.check_circle_outline,
                  size: 200,
                  weight: 20,
                  color: Appcolors.scondecolor,
                ),
                const SizedBox(height: 10),
                const Text(" your acount is creat ",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 390),
                CoustomloginButton(text: 'Go to login', onPressed: () {
                  Get.offNamed(Approutes.login);
                }),
              ],
            )),
      ),
    );
  }
}
