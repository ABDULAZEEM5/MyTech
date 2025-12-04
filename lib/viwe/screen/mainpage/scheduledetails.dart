

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mytech/controller/schedule/Scheduledetails_conterller.dart';
import 'package:mytech/linkurl.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class Scheduledetails extends StatelessWidget {
  const Scheduledetails({super.key});

  @override
  Widget build(BuildContext context) {
    ScheduledetailsConterller conterller = Get.put(ScheduledetailsConterller());
    return Scaffold(
      body: Container(
        margin: EdgeInsets.all(10),
        child: ListView(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          children: [
            SizedBox(height: 20),
            SizedBox(
              height: 700,
              width: double.infinity,
              child: SfPdfViewer.network( 
                 "${Applinkurl.imageschedule}/${conterller.scheduleModel.scheduleFilename}"
              ),
            ),
          ],
        ),
      ),
    );
  }
}
