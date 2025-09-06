
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../utils/appColors.dart';
import '../../../utils/typograpgy.dart';

class ActivityScreen extends StatefulWidget {
  const ActivityScreen({super.key});

  @override
  State<ActivityScreen> createState() => _ActivityScreenState();
}

class _ActivityScreenState extends State<ActivityScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors().background_color,
      appBar: AppBar(
          backgroundColor: AppColors().background_color,
          leading: GestureDetector(
            onTap: () {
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
                color: AppColors().black,
                // image: DecorationImage(fit: BoxFit.cover,
                //     image: AssetImage('assets/images/Go Back.png')),
              ),
              child: Icon(
                Icons.arrow_back,
                color: AppColors().white,
              ),
            ),
          )),
      body: Padding(
        padding: EdgeInsets.only(bottom: 5.h, left: 2.w, right: 2.w),
        child: SingleChildScrollView(
            child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: Image.asset(
                'assets/images/Male User.png',
                height: 15.h,
              ),
            ),
            Text(
              'Malik Ateeb’s Activity',
              textAlign: TextAlign.center,
              style: Typogaphy.SemiBold.copyWith(
                  fontSize: 18.px,
                  overflow: TextOverflow.clip,
                  color: AppColors().black),
            ),
            SizedBox(
              height: 2.h,
            ),
            GestureDetector(
                onTap: () {
                  // Get.to(() => ShopDeatils());
                },
                child: Card(
                  color: Colors.white,
                  elevation: 6,
                  child: Stack(
                    children: [
                      ListTile(
                        leading: Container(
                          height: double.infinity,
                          width: 18.w,
                          margin: EdgeInsets.symmetric(
                              horizontal: 0.w, vertical: 0.h),
                          decoration: BoxDecoration(color: Colors.green),
                        ),
                        title: Text(
                          'Brand Name',
                          style: Typogaphy.SemiBold.copyWith(fontSize: 13.px),
                        ),
                        subtitle: Text(
                          'Piccadilly, Manchester',
                          style: Typogaphy.SemiBold.copyWith(fontSize: 13.px),
                        ),
                      ),
                      Positioned(
                        top: 0,
                        right: 0,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            "2024/07/25  |  10 : 42",
                            style: Typogaphy.Regular.copyWith(fontSize: 12.px),
                          ),
                        ),
                      ),
                    ],
                  ),
                )),
            // SizedBox(height:8.h),
          ],
        )),
      ),
    );
  }
}
