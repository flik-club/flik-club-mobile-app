import 'dart:developer';

import 'package:flickclub/constants/CustomSnackBar.dart';
import 'package:flickclub/constants/TimeFunctions.dart';
import 'package:flickclub/controller/nfcController.dart';
import 'package:flickclub/view/bottomNavbar/wallet/ChatRoom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../utils/appColors.dart';
import '../../../utils/typograpgy.dart';

class ResturantProfile extends StatefulWidget {
  const ResturantProfile({super.key});

  @override
  State<ResturantProfile> createState() => _ResturantProfileState();
}

class _ResturantProfileState extends State<ResturantProfile> {
  NfcController _controller = Get.find<NfcController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            alignment: Alignment.topLeft,
            height: 30.h,
            width: double.infinity,
            decoration: BoxDecoration(
                color: Colors.black,
                image: DecorationImage(
                    fit: BoxFit.fill,
                    image: AssetImage('assets/images/Rectangle 3.png'))),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: Container(
                      alignment: Alignment.center,
                      margin: EdgeInsets.only(bottom: 12.h, left: 5.w),
                      padding: EdgeInsets.all(5),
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
                        color: AppColors().grey,
                      ),
                    )),
              ],
            ),
          ),
          Expanded(
            child: Container(
              // height: .h,
              // color: Colors.pink,
              margin: EdgeInsets.only(top: 1.h, left: 5.w, right: 5.w),
              // padding: EdgeInsets.only(right: 0.w),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Align(
                              alignment: Alignment.topLeft,
                              child: Container(
                                height: 10.h,
                                width: 20.w,
                                margin: EdgeInsets.only(right: 3.w, top: 1.h),
                                decoration: BoxDecoration(color: Colors.green),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: 1.h),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${_controller.walletDeatilsModel.shops!.shopId!.shopName}',
                                    style: Typogaphy.SemiBold.copyWith(
                                        fontSize: 18.px),
                                  ),
                                  Text(
                                    '${_controller.walletDeatilsModel.shops!.shopId!.speciality}',
                                    style: Typogaphy.Regular.copyWith(
                                        fontSize: 13.px,
                                        color: AppColors().button_color),
                                  ),
                                  SizedBox(
                                    height: 1.5.h,
                                  ),
                                  Row(
                                    children: [
                                      Icon(Icons.pin_drop_outlined),
                                      Text(
                                        'Special Coffee',
                                        style: Typogaphy.Regular.copyWith(
                                            fontSize: 13.px,
                                            color: AppColors().black),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        GestureDetector(

                          onTap: (){
                            Get.to(()=>ChatRoom());
                          },
                          child: SvgPicture.asset(
                            'assets/images/chats.svg',
                            color: AppColors().button_color,
                            height: 4.5.h,
                          ),
                        )
                        // Image.asset('assets/images/Chat Room.png')
                      ],
                    ),
                    SizedBox(
                      height: 2.h,
                    ),
                    Divider(),
                    Container(
                      // color: Colors.amber,
                      margin: EdgeInsets.only(top: 1.h),
                      width: 60.w,
                      child: Text(
                        'Special Coffee,Special Coffee,Special Coffee,Special Coffee,Special Coffee,Special Coffee,Special Coffee,',
                        style: Typogaphy.Regular.copyWith(
                            fontSize: 13.px,
                            color: AppColors().black,
                            overflow: TextOverflow.clip),
                      ),
                    ),
                    Text(
                      'Open 6:30- 8:30',
                      style: Typogaphy.Regular.copyWith(
                          fontSize: 13.px,
                          color: AppColors().button_color,
                          overflow: TextOverflow.clip),
                    ),
                    Container(
                      width: double.infinity,
                      margin: EdgeInsets.only(
                        top: 3.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors().white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            // Shadow color with opacity
                            offset: Offset(4, 4),
                            // Shadow position
                            blurRadius: 8,
                            // Shadow blur radius
                            spreadRadius: 2, // Shadow spread radius
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Container(
                            alignment: Alignment.center,
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(vertical: 1.h),
                            decoration: BoxDecoration(
                                color: AppColors().black,
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(10),
                                    topRight: Radius.circular(10))),
                            child: Text(
                              'Your Loyalty Cards',
                              style: Typogaphy.SemiBold.copyWith(
                                  fontSize: 22.px, color: AppColors().white),
                            ),
                          ),
                          Text(
                            'Collect ${_controller.walletDeatilsModel.shops!.shopId!.pointLimit!.toInt()-_controller.walletDeatilsModel.shops!.pointsEarned!.toInt()} more stamps to get 1 free coffee',
                            style: Typogaphy.Regular.copyWith(
                                fontSize: 12.px, color: AppColors().black),
                          ),
                          Divider(),
                          Container(
                            // height: 25.h,
                            width: double.infinity,
                            margin: EdgeInsets.only(
                                top: 1.h, bottom: 2.h, left: 2.w, right: 2.w),
                            padding: EdgeInsets.only(
                                top: 3.h, right: 3.w, left: 3.w, bottom: 1.h),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: AppColors().grey_card_color),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () {
                                          Get.defaultDialog(
                                              title: "",
                                              content: Column(
                                                children: [
                                                  SvgPicture.asset(
                                                      'assets/images/unlock.svg'),
                                                  SizedBox(height: 2.h,),
                                                  Text(
                                                    'Tap in store to join loyalty programme!',
                                                    textAlign: TextAlign.center,
                                                    style: Typogaphy.SemiBold
                                                        .copyWith(
                                                            fontSize: 18.px,
                                                            overflow:
                                                                TextOverflow
                                                                    .clip,
                                                            color: AppColors()
                                                                .black),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 5.w,vertical: 2.h),
                                                    child: Text(
                                                      'Ask staff in store to join our loyalty programme, so you can start earning rewards!',
                                                      textAlign:
                                                          TextAlign.center,
                                                      style: Typogaphy.Regular
                                                          .copyWith(
                                                              fontSize: 18.px,
                                                              overflow:
                                                                  TextOverflow
                                                                      .clip,
                                                              color: AppColors()
                                                                  .black),
                                                    ),
                                                  ),
                                                ],
                                              ));
                                        },
                                        child: Wrap(
                                          spacing: 5.w,
                                          runSpacing: 2.h,
                                          children: List.generate(
                                              _controller.walletDeatilsModel.shops!.shopId!.pointLimit!.toInt(),

                                              (index) => Container(
                                                    height: 7.h,
                                                    width: 14.w,
                                                    decoration: BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color: AppColors()
                                                            .grey_stamp_color),
                                                child:index< _controller.walletDeatilsModel.shops!.pointsEarned!.toInt()? Image.asset('assets/images/coffee.png'):null,

                                              )),
                                        ),
                                      ),
                                    ),
                                    Image.asset(
                                      'assets/images/Group 31.png',
                                      height: 14.h,
                                    ),
                                  ],
                                ),
                                Padding(
                                  padding: EdgeInsets.only(top: 2.h),
                                  child: Text(
                                    'Collect 6 stamps, Get 1 free coffee',
                                    style: Typogaphy.Regular.copyWith(
                                        fontSize: 13.px,
                                        color: AppColors().white),
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      margin: EdgeInsets.only(
                        top: 3.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors().white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            // Shadow color with opacity
                            offset: Offset(4, 4),
                            // Shadow position
                            blurRadius: 8,
                            // Shadow blur radius
                            spreadRadius: 2, // Shadow spread radius
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Container(
                            alignment: Alignment.center,
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(vertical: 1.h),
                            margin: EdgeInsets.only(bottom: 1.h),
                            decoration: BoxDecoration(
                                color: AppColors().black,
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(10),
                                    topRight: Radius.circular(10))),
                            child: Text(
                              'Visiting Us',
                              style: Typogaphy.SemiBold.copyWith(
                                  fontSize: 22.px, color: AppColors().white),
                            ),
                          ),
                          Text(
                            'Collect 5 more stamps to get 1 free coffee',
                            style: Typogaphy.Regular.copyWith(
                                fontSize: 12.px, color: AppColors().black),
                          ),
                          SizedBox(
                            height: 5.h,
                          ),
                          Image.asset('assets/images/Rectangle 24.png'),
                          GestureDetector(
                            onTap: () {
                              openGoogleMaps(_controller.latitude.value,_controller.longitude.value,33.6297984,73.1185152);
                              // log("this resturant details: $")
                            },
                            child: Container(
                              alignment: Alignment.center,
                              height: 5.h,
                              width: double.infinity,
                              margin: EdgeInsets.only(
                                  right: 10.w,
                                  left: 10.w,
                                  bottom: 1.5.h,
                                  top: 4.h),
                              decoration: BoxDecoration(
                                  color: AppColors().button_color,
                                  borderRadius: BorderRadius.circular(10)),
                              child: Text(
                                'Get Direction',
                                style: Typogaphy.SemiBold.copyWith(
                                    fontSize: 16.px, color: AppColors().white),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      margin: EdgeInsets.only(
                        top: 3.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors().white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            // Shadow color with opacity
                            offset: Offset(4, 4),
                            // Shadow position
                            blurRadius: 8,
                            // Shadow blur radius
                            spreadRadius: 2, // Shadow spread radius
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Container(
                            alignment: Alignment.center,
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(vertical: 1.h),
                            margin: EdgeInsets.only(bottom: 1.h),
                            decoration: BoxDecoration(
                                color: AppColors().black,
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(10),
                                    topRight: Radius.circular(10))),
                            child: Text(
                              'Timings',
                              style: Typogaphy.SemiBold.copyWith(
                                  fontSize: 22.px, color: AppColors().white),
                            ),
                          ),
                          SizedBox(
                            height: 1.h,
                          ),
                          Table(
                            columnWidths: {
                              0: FlexColumnWidth(1.5), // Define column width
                              // 1: FlexColumnWidth(1),
                            },
                            children: List.generate(
                                _controller.walletDeatilsModel.shops!.shopId!.timings!.length,
                                (index) => TableRow(children: [
                                      Padding(
                                        padding: EdgeInsets.only(
                                            left: 4.w, bottom: 1.h),
                                        child: Text('${_controller.walletDeatilsModel.shops!.shopId!.timings![index].day}',
                                            style: Typogaphy.SemiBold.copyWith(
                                                fontSize: 13.px,
                                                fontWeight: index == _controller.activeDay.value
                                                    ? FontWeight.w600
                                                    : FontWeight.w400,
                                                color: AppColors().black)),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.only(
                                            left: 4.w, bottom: 1.h),
                                        child: Text('${TimeFunction().addAMPM(_controller.walletDeatilsModel.shops!.shopId!.timings![index].open.toString())}- ${TimeFunction().addAMPM(_controller.walletDeatilsModel.shops!.shopId!.timings![index].close.toString())}',
                                            style: Typogaphy.SemiBold.copyWith(
                                                fontSize: 13.px,
                                                fontWeight: index == _controller.activeDay.value
                                                    ? FontWeight.w600
                                                    : FontWeight.w400,
                                                color: AppColors().black)),
                                      ),
                                    ])),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      margin: EdgeInsets.only(
                        top: 3.h,
                      ),
                      padding: EdgeInsets.symmetric(vertical: 2.h),
                      decoration: BoxDecoration(
                        color: AppColors().black,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            // Shadow color with opacity
                            offset: Offset(4, 4),
                            // Shadow position
                            blurRadius: 8,
                            // Shadow blur radius
                            spreadRadius: 2, // Shadow spread radius
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Text(
                            'Connect with us',
                            style: Typogaphy.SemiBold.copyWith(
                                fontSize: 22.px, color: AppColors().white),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 10.w),
                            child: Divider(
                              color: AppColors().white,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset('assets/images/Facebook.png'),
                              SizedBox(
                                width: 4.w,
                              ),
                              Image.asset('assets/images/Instagram.png'),
                            ],
                          )
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 5.h,
                    ),
                    //
                    // GestureDetector(
                    //   onTap: () {
                    //     Get.to(() => ResturantProfile());
                    //   },
                    //   child: Container(
                    //     alignment: Alignment.center,
                    //     height: 5.h,
                    //     width: double.infinity,
                    //     margin: EdgeInsets.only(
                    //         right: 4.w, left: 4.w, bottom: 1.5.h),
                    //     decoration: BoxDecoration(
                    //         color: AppColors().button_color,
                    //         borderRadius: BorderRadius.circular(10)),
                    //     child: Text(
                    //       'Visit Profile',
                    //       style: Typogaphy.Regular.copyWith(
                    //           fontSize: 13.px, color: AppColors().white),
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
  Future<void> openGoogleMaps(double startLat, double startLng, double destLat, double destLng) async {
    final googleMapsUrl =
        'https://www.google.com/maps/dir/?api=1&origin=$startLat,$startLng&destination=$destLat,$destLng&travelmode=driving';

    if (await canLaunch(googleMapsUrl)) {
      await launch(googleMapsUrl);
    } else {
      CustomSnackBar().apiSnackBar("Error",
          "Google Map app is not installed", SnackPosition.BOTTOM);
      throw 'Could not open Google Maps';
    }
  }
}
