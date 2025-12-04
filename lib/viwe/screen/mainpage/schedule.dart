import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mytech/const/constans/appcolors.dart';
import 'package:mytech/const/functions/handeldatarequset.dart';
import 'package:mytech/controller/schedule/schedule.dart';

class Schedule extends StatelessWidget {
  const Schedule({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(Schedulecontroller());
    return Scaffold(
      appBar: AppBar(
        title: Text("Schedule", style: TextStyle(color: Appcolors.white)),
      ),
      body: GetBuilder<Schedulecontroller>(
        builder: (controller) => HandledataRequset(
          statusRequset: controller.statusRequset,
          widget: Container(
            margin: EdgeInsets.all(10),
            child: Column(
              children: List.generate(
                controller.data.length,
                (i) => GestureDetector(
                  onTap: () {
                    controller.gotodetailse(controller.data[i]);
                  },
                  child: Container(
                    height: 70,
                    child: Card(
                      color: Appcolors.white1,
                      child: Row(
                        children: [
                          Icon(
                            size: 60,
                            Icons.picture_as_pdf_outlined,
                            color: Colors.red,
                          ),
                          SizedBox(width: 6),
                          Text(
                            "${controller.data[i].scheduleName}",
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
