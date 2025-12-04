import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mytech/const/constans/appcolors.dart';
import 'package:mytech/const/constans/appimages.dart';
import 'package:mytech/const/constans/approutes.dart';
import 'package:mytech/viwe/weight/homepage/cardcoustam.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: Appcolors.white,
        appBar: AppBar(
          title: Row(
            children: [
              SizedBox(
                height: 90,
                child: Image.asset(Appimages.logo, color: Appcolors.white),
              ),
              Text(
                "MyTech student App",
                style: TextStyle(color: Appcolors.white, fontSize: 20),
              ),
            ],
          ),
        ),
        body: Container(
          margin: EdgeInsets.all(10),
          child: Column(
            children: [
              Card(
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Appcolors.white,
                      maxRadius: 60,
                      backgroundImage: AssetImage(Appimages.onboarding1),
                    ),
                    SizedBox(width: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "welcome Back!",
                          style: Theme.of(context).textTheme.headlineLarge,
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Text("ABDULAZEEM",style: TextStyle(),),
                            SizedBox(width: 10),
                            Text("ID :10000123"),
                          ],
                        ),
                        Row(children: [Text("level 2 : Computer Eng")]),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Expanded(
                child: GridView(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                
                    mainAxisSpacing: 5,
                    crossAxisSpacing: 5,
                    crossAxisCount: 2,
                    
                 
                  ),
                  children: [
                    GestureDetector(
                      onTap: () {
                        Get.toNamed(Approutes.courses);
                      },
                      child: Cardcoustom(
                        image: Appimages.coursessvg,
                        text: 'My Courses',
                      ),
                    ),
                     GestureDetector(
                      onTap: () {
                         Get.toNamed(Approutes.tsak);
                      },
                      child: Cardcoustom(
                        image: Appimages.tasksvg,
                        text: "My Task",
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                         Get.toNamed(Approutes.subject);
                      },
                      child: Cardcoustom(
                        image: Appimages.filesvg,
                        text: "My files",
                      ),
                    ),
                   
                    GestureDetector(
                      onTap: () {
                          Get.toNamed(Approutes.schedule);
                      },
                      child: Cardcoustom(
                        image: Appimages.schedulesvg,
                        text: "Schedule",
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
