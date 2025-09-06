
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../utils/appColors.dart';
import '../../../utils/typograpgy.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: AppColors().background_color,
      appBar: AppBar(
          backgroundColor: AppColors().black,
          leading: GestureDetector(
            onTap: (){
              Get.back();
            },
            child: Container(
              alignment: Alignment.center,
              margin: EdgeInsets.only(left: 5.w),
              padding: EdgeInsets.all(1),
              // height: 0.5.h,
              // width: 1,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors().white,
                // image: DecorationImage(fit: BoxFit.cover,
                //     image: AssetImage('assets/images/Go Back.png')),
              ),
              child: Icon(
                Icons.arrow_back,
                color: AppColors().black,
              ),
            ),

          ),
        title:  Text(
          'Support team',
          style: Typogaphy.Regular.copyWith(
              fontSize: 22.px, color: AppColors().white),
        ),
        centerTitle: true,

      ),);
  }
}
