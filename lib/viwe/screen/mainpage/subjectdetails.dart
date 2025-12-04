

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mytech/const/constans/appcolors.dart';
import 'package:mytech/controller/subject/subjectdetails_conterller.dart';
import 'package:mytech/linkurl.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class Subjectdetails extends StatelessWidget {
  const Subjectdetails({super.key});

  @override
  Widget build(BuildContext context) {
    SubjectdetailsConterller conterller = Get.put(SubjectdetailsConterller());
    return  Container(
        color: Appcolors.primarycolor,
       margin: EdgeInsets.symmetric(horizontal: 5,vertical: 10),
        child: ListView(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          children: [
            SizedBox(height: 5),
            SizedBox(
              height: 750,
              width: double.infinity,
              child: SfPdfViewer.network( 
                 "${Applinkurl.imagessubject}/${conterller.data}"
              ),
            ),
          ],
        ),
    );
}
}