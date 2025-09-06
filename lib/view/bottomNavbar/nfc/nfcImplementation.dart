import 'dart:developer';

import 'package:flickclub/utils/typograpgy.dart';
import 'package:flickclub/view/bottomNavbar/nfc/ChatRoom.dart';
import 'package:flickclub/view/bottomNavbar/nfc/NotificationScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../controller/nfcController.dart';
import '../../../utils/appColors.dart';

class NFCImplementation extends StatefulWidget {
  const NFCImplementation({super.key});

  @override
  State<NFCImplementation> createState() => _NFCImplementationState();
}

class _NFCImplementationState extends State<NFCImplementation> {
  @override
  void initState() {
    // TODO: implement initState
    setState(() {
      // dialouge();
    });
    super.initState();
  }

  dialouge() {
    Get.defaultDialog(
        title: 'Please Enable NFC Toggle from Setting',
        content: GestureDetector(
          onTap: () {
            // Get.to(() => BottomNavBar());
          },
          child: Container(
            height: 6.h,
            alignment: Alignment.center,
            margin: EdgeInsets.only(top: 12.h),
            decoration: BoxDecoration(
                color: AppColors().button_color,
                borderRadius: BorderRadius.circular(10)),
            child: Text(
              'Tab Tag',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ));
  }

  @override
  Widget build(BuildContext context) {
    NfcController _controller = Get.find<NfcController>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 3.w),
        child: Column(
          children: [
            SizedBox(height: 2.h,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                 onTap: (){
              Get.to(()=>ChatRoomScreen());
                 },
                  child: Image.asset(
                    'assets/images/Chat Room.png',
                    height: 5.h,
                  ),
                ),
                InkWell(
                  onTap: (){
                    Get.to(()=>NotificationScreen());
                  },
                  child: Image.asset(
                    'assets/images/Alarm.png',
                    height: 5.h,
                  ),
                ),
              ],
            ),
            Obx(() => _controller.nfcStatus.value != ''
                ? Column(
                    children: [
                      Container(
                          margin: EdgeInsets.only(top: 20.h),
                          child: Text(_controller.nfcStatus.value)),
                      GestureDetector(
                        onTap: () {
                          // Get.to(() => BottomNavBar());
                          _controller.nfcStatus.value = '';
                          _controller.startNfcScan();
                        },
                        child: Container(
                          height: 6.h,
                          alignment: Alignment.center,
                          margin: EdgeInsets.only(top: 12.h),
                          decoration: BoxDecoration(
                              color: AppColors().button_color,
                              borderRadius: BorderRadius.circular(10)),
                          child: Text(
                            'Try Again',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      )
                    ],
                  )
                : Column(
                    children: [
                      Container(
                          alignment: Alignment.topCenter,
                          margin: EdgeInsets.only(top: 4.h),
                          decoration: BoxDecoration(color: Colors.white),
                          child: Image.asset(
                              height: 35.h, 'assets/images/tabAnimation.gif')),
                      SizedBox(
                        height: 15.h,
                      ),
                      Text(
                        'Join our email list and you’ll never miss out on important updated or discounts (e.g. free coffees)',
                        overflow: TextOverflow.clip,
                        textAlign: TextAlign.center,
                        softWrap: true,
                        style: TextStyle(fontSize: 12.px),
                      ),
                      GestureDetector(
                        onTap: () {
                          _controller.checkNfcStatus();

                          // _controller.bottomBarIndex.value=3;
                          // Get.to(() => BottomNavBar());
                          // _controller.bottomSheet();
                        },
                        child: Container(
                          height: 6.h,
                          alignment: Alignment.center,
                          margin: EdgeInsets.only(top: 10.h),
                          decoration: BoxDecoration(
                              color: AppColors().button_color,
                              borderRadius: BorderRadius.circular(10)),
                          child: Text(
                            'Tab Tag',
                            style: Typogaphy.SemiBold
                                .copyWith(
                                overflow:
                                TextOverflow
                                    .clip,
                                color: AppColors()
                                    .white,
                                fontSize: 20.px),
                          ),
                        ),
                      )
                    ],
                  )),
          ],
        ),
      ),
    );
  }

}
