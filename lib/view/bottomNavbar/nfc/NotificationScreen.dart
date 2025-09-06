import 'dart:developer';

import 'package:flickclub/controller/NotificationController.dart';
import 'package:flickclub/utils/appColors.dart';
import 'package:flickclub/utils/typograpgy.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  NotificationController _controller = Get.put(NotificationController());

  @override
  void initState() {
    // TODO: implement initState
    setState(() {
      _controller.getNotification();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => _controller.loader.value == true
          ? Center(
        child: CircularProgressIndicator(
          color: AppColors().button_color,
        ), // Shows the loading spinner
      )
          : Column(
              children: [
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
                          'Notifications',
                          style: Typogaphy.Regular.copyWith(
                              color: AppColors().white, fontSize: 20.px),
                        ),
                      ),
                      Positioned(
                        left: 0.w,
                        bottom: 1.h,
                        child: GestureDetector(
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
                      )
                    ],
                  ),
                ),
          _controller.notificationList.isEmpty?SizedBox():      Expanded(
                  child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: _controller.notificationList.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: 1.h, horizontal: 2.w),
                          child: GestureDetector(
                            onTap: () {
                              // log("this is shop: ${_controller.marketModel.data![index].toJson()}");
                              // Get.to(() => ShopDeatils(),
                              //     arguments: _controller
                              //         .marketModel.data![index]
                              //         .toJson());
                            },
                            child: Card(
                              color: Colors.white,
                              elevation: 6,
                              child: Container(
                                height: 12.h,
                                child: Stack(
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          height: double.infinity,
                                          width: 20.w,
                                          margin: EdgeInsets.symmetric(
                                              horizontal: 2.w, vertical: 1.h),
                                          decoration: BoxDecoration(
                                              // image: DecorationImage(
                                              //     image: NetworkImage(
                                              //         "https://example.com/logos/logo17.png")),
                                              color: Colors.green),
                                          // child: Image.network("https://example.com/logos/logo17.png"),
                                        ),
                                        Expanded(
                                          child: Padding(
                                            padding: EdgeInsets.only(top: 1.h),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  // "ldsjlkfjds",
                                                  '${_controller.notificationList[index]["name"]}',
                                                  style:
                                                      Typogaphy.Medium.copyWith(
                                                          fontSize: 13.px),
                                                ),
                                                Padding(
                                                  padding:  EdgeInsets.only(right: 2.w),
                                                  child: Text(

                                                    '${_controller.notificationList[index]["message"]}',

                                                   overflow: TextOverflow.clip,
                                                    style:
                                                        Typogaphy.Regular.copyWith(
                                                          // overflow: TextOverflow.clip,
                                                            fontSize: 13.px),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Positioned(
                                      right: 4.w,
                                      bottom: 0.5.h,
                                      // alignment: Alignment.bottomLeft,
                                      child: Text(
                                        '${_controller.notificationList[index]["time"]} ${_controller.notificationList[index]["date"]}',
                                        // textAlign: TextAlign.right,
                                        textDirection: TextDirection.rtl,
                                        style: Typogaphy.Regular.copyWith(
                                            fontSize: 13.px,
                                            color: AppColors().black),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                )
              ],
            )),
    );
  }
}
