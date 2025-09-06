
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../utils/appColors.dart';
import '../../../utils/typograpgy.dart';

class ReferBussinessScreen extends StatefulWidget {
  const ReferBussinessScreen({super.key});

  @override
  State<ReferBussinessScreen> createState() => _ReferBussinessScreenState();
}

class _ReferBussinessScreenState extends State<ReferBussinessScreen> {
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
        padding: EdgeInsets.symmetric(vertical: 3.h, horizontal: 3.w),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Center(
                child: Image.asset('assets/images/wallet 1.png'),
              ),
              SizedBox(height: 1.h,),
              Text(
                'Refer a bussiness & recivied 100',
                style: Typogaphy.SemiBold.copyWith(
                    fontSize: 18.px, color: AppColors().black),
              ),
              Container(
                // height: 200,
                margin: EdgeInsets.only(top: 2.h, bottom: 3.h),
                padding: EdgeInsets.symmetric(vertical: 1.h, horizontal: 3.w),
                decoration: BoxDecoration(
                    color: AppColors().white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        // Shadow color with opacity
                        offset: Offset(0, 2),
                        // Shadow position
                        blurRadius: 8,
                        // Shadow blur radius
                        spreadRadius: 1, // Shadow spread radius
                      ),
                    ],
                    borderRadius: BorderRadius.circular(10)),
                child: Column(
                  children: [
                    ListTile(
                      horizontalTitleGap: 2.w,
                      //   minVerticalPadding:0,
                      //       minLeadingWidth:0,
                      //       minTileHeight:0,
                      leading: Container(
                        height: 5.h,
                        width: 12.w,
                        alignment: Alignment.center,
                        // padding: EdgeInsets.symmetric(horizontal: 2.5.h,vertical: 7.w),
                        decoration: BoxDecoration(
                            color: AppColors().button_color,
                            shape: BoxShape.circle),
                        child: Text(
                          '1',
                          style: Typogaphy.Regular.copyWith(
                              fontSize: 22.px, color: AppColors().white),
                        ),
                      ),
                      title: Text(
                        'It is a long established fact that a reader will be distracted of letters,',
                        style: Typogaphy.Regular.copyWith(
                            fontSize: 14.px,
                            color: AppColors().black,
                            overflow: TextOverflow.clip),
                      ),
          
                      contentPadding: EdgeInsets.all(0),
                    ),
                    Divider(),
                    ListTile(
                      horizontalTitleGap: 2.w,
                      //   minVerticalPadding:0,
                      //       minLeadingWidth:0,
                      //       minTileHeight:0,
                      leading: Container(
                        height: 5.h,
                        width: 12.w,
                        alignment: Alignment.center,
                        // padding: EdgeInsets.symmetric(horizontal: 2.5.h,vertical: 7.w),
                        decoration: BoxDecoration(
                            color: AppColors().button_color,
                            shape: BoxShape.circle),
                        child: Text(
                          '2',
                          style: Typogaphy.Regular.copyWith(
                              fontSize: 22.px, color: AppColors().white),
                        ),
                      ),
                      title: Text(
                        'It is a long established fact that a reader will be distracted of letters,',
                        style: Typogaphy.Regular.copyWith(
                            fontSize: 14.px,
                            color: AppColors().black,
                            overflow: TextOverflow.clip),
                      ),
          
                      contentPadding: EdgeInsets.all(0),
                    ),
                    Divider(),
                    ListTile(
                      horizontalTitleGap: 2.w,
                      //   minVerticalPadding:0,
                      //       minLeadingWidth:0,
                      //       minTileHeight:0,
                      leading: Container(
                        height: 5.h,
                        width: 12.w,
                        alignment: Alignment.center,
                        // padding: EdgeInsets.symmetric(horizontal: 2.5.h,vertical: 7.w),
                        decoration: BoxDecoration(
                            color: AppColors().button_color,
                            shape: BoxShape.circle),
                        child: Text(
                          '3',
                          style: Typogaphy.Regular.copyWith(
                              fontSize: 22.px, color: AppColors().white),
                        ),
                      ),
                      title: Text(
                        'It is a long established fact that a reader will be distracted of letters,',
                        style: Typogaphy.Regular.copyWith(
                            fontSize: 14.px,
                            color: AppColors().black,
                            overflow: TextOverflow.clip),
                      ),
          
                      contentPadding: EdgeInsets.all(0),
                    ),
                  ],
                ),
              ),
          
              GestureDetector(
                onTap: () {
                  // Get.to(() => BottomNavBar());
                  // Get.to(() => EmailPassword());
                  // Get.defaultDialog(
                  //     title: 'Email with reset link is sent',
                  //     titleStyle: TextStyle(fontSize: 18.px),
                  //     content: Padding(
                  //       padding: EdgeInsets.symmetric(horizontal: 4.w),
                  //       child: Column(
                  //         children: [
                  //
                  //           GestureDetector(
                  //             onTap: (){
                  //               Get.back();
                  //             },
                  //             child: Align(
                  //               alignment: Alignment.topRight,
                  //               child: Text(
                  //                 'OK',
                  //                 style: TextStyle(fontSize: 16.px,fontWeight: FontWeight.w600),
                  //               ),
                  //             ),
                  //           ),
                  //         ],
                  //       ),
                  //     ));
                },
                child: Container(
                  // height: 6.h,
                  alignment: Alignment.center,
                  padding: EdgeInsets.symmetric(vertical: 1.5.h),
                  margin: EdgeInsets.only(top: 4.h, bottom: 2.h,left: 2.w,right: 2.w),
                  decoration: BoxDecoration(
                      color: AppColors().button_color,
                      borderRadius: BorderRadius.circular(10)),
                  child: Text(
                    'Continue',
                    style: Typogaphy.Regular.copyWith(
                        fontSize: 18.px,
                        overflow: TextOverflow.clip,
                        color: AppColors().white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
