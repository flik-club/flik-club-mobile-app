import 'package:flickclub/utils/appColors.dart';
import 'package:flickclub/utils/typograpgy.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class ChatRoom extends StatefulWidget {
  const ChatRoom({super.key});

  @override
  State<ChatRoom> createState() => _ChatRoomState();
}

class _ChatRoomState extends State<ChatRoom> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(body: Column(children: [
      Container(
        height: 20.h,
        // alignment: Alignment.bottomCenter,
        width: double.infinity,
        decoration: BoxDecoration(color: Colors.black),
        child: Stack(
          children: [
            Align(

             alignment: Alignment.bottomCenter,
              child: Text(
                'Your Wallet',
                style: Typogaphy.Regular.copyWith(
                    color: AppColors().white, fontSize: 20.px),
              ),
            ),
            Positioned(
              // right: 0,
              left: 7.w,
              top: 6.h,
              child: GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: Container(
                    alignment: Alignment.center,
                    // margin: EdgeInsets.only(bottom: 12.h, left: 5.w),
                    // padding: EdgeInsets.all(5),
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
                  )),
            ),

          ],
        ),
      ),],),);
  }
}
