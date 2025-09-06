
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../utils/appColors.dart';
import '../../../utils/typograpgy.dart';

class EnterCodeScreen extends StatefulWidget {
  const EnterCodeScreen({super.key});

  @override
  State<EnterCodeScreen> createState() => _EnterCodeScreenState();
}

class _EnterCodeScreenState extends State<EnterCodeScreen> {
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
        padding:  EdgeInsets.symmetric(horizontal: 3.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            // mainAxisAlignment: MainAxisAlignment.centers,
            children: [
              Center(child: Image.asset('assets/images/enter code 1.png')),
              Text(
                'Code is case sensitive',
                textAlign: TextAlign.center,
                style: Typogaphy.Regular.copyWith(
                    fontSize: 18.px,
                    overflow: TextOverflow.clip,
                    color: AppColors().black),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 2.w),
                margin: EdgeInsets.symmetric(vertical: 1.h),
                decoration: BoxDecoration(boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    // Shadow color with opacity
                    spreadRadius: 1,
                    // How much the shadow spreads
                    blurRadius: 5,
                    // How blurred the shadow is
                    offset: Offset(0, 4), // Offset of the shadow (x, y)
                  ),
                ], color: Colors.white, borderRadius: BorderRadius.circular(6)),
                child: TextFormField(
                  // controller: _controller.NameController.value,
          
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter an email';
                    }
                    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
                    if (!emailRegex.hasMatch(value)) {
                      return 'Please enter a valid email';
                    }
                    return null;
                  },
          
          
                  decoration: InputDecoration(
                      enabledBorder: InputBorder.none,
                      // Remove the border when the field is not focused
                      focusedBorder: InputBorder.none,
                      hintText: 'Enter Code here..',
                      hintStyle: TextStyle(color: Colors.grey, fontSize: 14.px)
                    // Optional: Customize the border when the field is disabled
                  ),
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
                  margin: EdgeInsets.only(top: 15.h, bottom: 2.h,left: 2.w,right: 2.w),
                  decoration: BoxDecoration(
                      color: AppColors().button_color,
                      borderRadius: BorderRadius.circular(10)),
                  child: Text(
                    'Claim Code',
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
