import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mytech/const/constans/appcolors.dart';
import 'package:mytech/const/constans/appimages.dart';
import 'package:mytech/controller/profile.dart';
import 'package:mytech/viwe/weight/profile/profilelistcustom.dart';
import 'package:url_launcher/url_launcher.dart';

class Proifle extends StatelessWidget {
  const Proifle({super.key});

  @override
  Widget build(BuildContext context) {
    Proiflecontroller controller = Get.put(Proiflecontroller());
    return Scaffold(
      appBar: AppBar(
        title: Container(
          alignment: Alignment.center,
          child: const Text("Profile",style: TextStyle(color: Colors.white),),
        ),
      ),
      body: Container(
        height: 800,
        margin: const EdgeInsets.all(10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Appcolors.grey, width: 2),
                        borderRadius: BorderRadius.circular(60),
                      ),
                      margin: const EdgeInsets.only(top: 20, right: 30),
                      child: CircleAvatar(
                        backgroundImage: AssetImage(Appimages.profil),
                        // backgroundColor: Appcolors.grey,
                        radius: 60,
                        // child: const Icon(
                        //   Icons.person_sharp,
                        //   size: 110,
                        //   color: Colors.black,
                        // ),
                      ),
                    ),
                    Positioned(
                      bottom: -20,
                      right: 68,
                      child: Container(
                        clipBehavior: Clip.hardEdge,
                        margin: EdgeInsets.only(top: 115, left: 38),
                        decoration: BoxDecoration(
                          color: Appcolors.white,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.camera_alt_outlined),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 15),
            const Divider(),
            Listtitlecoustem(text: "Account", icon: Icons.person, onTap: () {}),
            Listtitlecoustem(
              text: "Notification",
              icon: Icons.notifications,
              onTap: () {},
            ),
            Listtitlecoustem(text: "Address", icon: Icons.home, onTap: () {}),

            Listtitlecoustem(
              text: "Contact Us",
              icon: Icons.call,
              onTap: () {
                launchUrl(Uri.parse("tel:+9647838227243"));
              },
            ),
            const Divider(),
            const SizedBox(height: 10),
            Listtitlecoustem(
              text: "Log out",
              icon: Icons.exit_to_app_rounded,
              onTap: () {
                controller.signout();
              },
            ),
          ],
        ),
      ),
    );
  }
}
