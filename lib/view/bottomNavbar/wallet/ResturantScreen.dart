import 'dart:developer';

import 'package:flickclub/controller/nfcController.dart';
import 'package:flickclub/view/bottomNavbar/wallet/ResturantProfile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../utils/appColors.dart';
import '../../../utils/typograpgy.dart';

class ResturantScreen extends StatefulWidget {
  const ResturantScreen({super.key});

  @override
  State<ResturantScreen> createState() => _ResturantScreenState();
}

class _ResturantScreenState extends State<ResturantScreen> {
  NfcController _controller = Get.find<NfcController>();

  @override
  void initState() {
    // TODO: implement initState
    // setState(() {

    log("this is ShopId: ${_controller.loader.value}");
    String shopId = Get.arguments.toString();
    getDetails();
    // });
    super.initState();
  }

  getDetails() async {
    await Future.delayed(Duration(seconds: 1));
    await _controller.getWalletDetails(Get.arguments.toString());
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
          : _controller.walletDeatilsModel.shops == null
              ? Center(child: Text("No Shop Details avaiable"))
              : Stack(
                  children: [
                    Column(
                      children: [
                        Container(
                          alignment: Alignment.topLeft,
                          height: 30.h,
                          width: double.infinity,
                          decoration: BoxDecoration(
                              color: Colors.black,
                              image: DecorationImage(
                                  fit: BoxFit.fill,
                                  image: AssetImage(
                                      'assets/images/Rectangle 3.png'))),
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
                                    margin: EdgeInsets.only(
                                        bottom: 12.h, left: 5.w),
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
                            child: SingleChildScrollView(
                              child: Column(
                                children: [
                                  Container(
                                    width: double.infinity,
                                    margin: EdgeInsets.only(
                                        top: 20.h, right: 3.w, left: 3.w),
                                    padding: EdgeInsets.only(
                                        top: 2.h, left: 2.w, right: 2.w),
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
                                          spreadRadius:
                                              2, // Shadow spread radius
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      children: [
                                        Text(
                                          'Your voucher',
                                          style: Typogaphy.SemiBold.copyWith(
                                              fontSize: 22.px,
                                              color: AppColors().button_color),
                                        ),
                                        Divider(),
                                        Row(
                                          children: [
                                            Container(
                                              height: 15.h,
                                              width: 25.w,
                                              margin: EdgeInsets.only(
                                                  top: 2.h, bottom: 2.h),
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(15),
                                                  border: Border.all(
                                                      color: AppColors()
                                                          .button_color,
                                                      width: 1),
                                                  color: AppColors().white),
                                              child: Column(
                                                children: [
                                                  Image.asset(
                                                      'assets/images/PNR Code.png'),
                                                  Padding(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 1.w),
                                                    child: Text(
                                                      'No Vouchers to redeem',
                                                      textAlign:
                                                          TextAlign.center,
                                                      style: Typogaphy.Regular
                                                          .copyWith(
                                                              color: AppColors()
                                                                  .black,
                                                              fontSize: 12.px),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            )
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                  Container(
                                    width: double.infinity,
                                    margin: EdgeInsets.only(
                                        top: 3.h, right: 3.w, left: 3.w),
                                    padding: EdgeInsets.only(
                                        top: 2.h, left: 2.w, right: 2.w),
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
                                          spreadRadius:
                                              2, // Shadow spread radius
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      children: [
                                        Text(
                                          'Your Loyalty Cards',
                                          style: Typogaphy.SemiBold.copyWith(
                                              fontSize: 22.px,
                                              color: AppColors().button_color),
                                        ),
                                        Text(
                                          'Collect ${_controller.walletDeatilsModel.shops!.shopId!.pointLimit!.toInt() - _controller.walletDeatilsModel.shops!.pointsEarned!.toInt()} more stamps to get 1 free coffee',
                                          style: Typogaphy.Regular.copyWith(
                                              fontSize: 12.px,
                                              color: AppColors().black),
                                        ),
                                        Divider(),
                                        Container(
                                          // height: 25.h,
                                          width: double.infinity,
                                          margin: EdgeInsets.only(
                                              top: 1.h,
                                              bottom: 2.h,
                                              left: 2.w,
                                              right: 2.w),
                                          padding: EdgeInsets.only(
                                              top: 3.h,
                                              right: 3.w,
                                              left: 3.w,
                                              bottom: 1.h),
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                              color:
                                                  AppColors().grey_card_color),
                                          child: Column(
                                            children: [
                                              Row(
                                                children: [
                                                  Expanded(
                                                    child: Wrap(
                                                      spacing: 5.w,
                                                      runSpacing: 2.h,
                                                      children: List.generate(
                                                          _controller
                                                              .walletDeatilsModel
                                                              .shops!
                                                              .shopId!
                                                              .pointLimit!
                                                              .toInt(),
                                                          (index) => Container(
                                                                height: 7.h,
                                                                width: 14.w,
                                                                decoration: BoxDecoration(
                                                                    shape: BoxShape
                                                                        .circle,
                                                                    color: AppColors()
                                                                        .grey_stamp_color),
                                                                child: index <
                                                                        _controller
                                                                            .walletDeatilsModel
                                                                            .shops!
                                                                            .pointsEarned!
                                                                            .toInt()
                                                                    ? Image.asset(
                                                                        'assets/images/coffee.png')
                                                                    : null,
                                                              )),
                                                    ),
                                                  ),
                                                  Image.asset(
                                                    'assets/images/Group 31.png',
                                                    height: 14.h,
                                                  ),
                                                ],
                                              ),
                                              Padding(
                                                padding:
                                                    EdgeInsets.only(top: 2.h),
                                                child: Text(
                                                  'Collect 6 stamps, Get 1 free coffee',
                                                  style: Typogaphy.Regular
                                                      .copyWith(
                                                          fontSize: 13.px,
                                                          color: AppColors()
                                                              .white),
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    height: 2.h,
                                  ),
                                  Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 1.w),
                                    child: Text(
                                      'NB : Vouchers can only be redeemed in-store using a \n FLIK CLUB account, for the item(s) described above',
                                      style: Typogaphy.Regular.copyWith(
                                        fontSize: 12.px,
                                      ),
                                    ),
                                  ),
                        _controller.isWalletRoute.value==true?SizedBox():          Container(
                                    height: 6.h,
                                    margin: EdgeInsets.only(
                                        top: 3.h, left: 6.w, right: 6.w),
                                    padding: EdgeInsets.symmetric(
                                        vertical: 1.h, horizontal: 3.w),
                                    decoration: BoxDecoration(
                                        color: AppColors().button_color,
                                        borderRadius:
                                            BorderRadius.circular(10)),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.star,
                                          color: Colors.amber,
                                          size: 3.h,
                                        ),
                                        Text(
                                          'Buy for yourself',
                                          style: Typogaphy.Regular.copyWith(
                                              fontSize: 12.px,
                                              color: Colors.white),
                                        ),
                                      ],
                                    ),
                                  ),
                                  _controller.isWalletRoute.value==true?SizedBox():         GestureDetector(
                                    onTap: () {},
                                    child: Container(
                                      height: 6.h,
                                      margin: EdgeInsets.only(
                                          top: 2.h, left: 6.w, right: 6.w),
                                      padding: EdgeInsets.symmetric(
                                          vertical: 1.h, horizontal: 3.w),
                                      decoration: BoxDecoration(
                                          color: AppColors().blue_button_color,
                                          borderRadius:
                                              BorderRadius.circular(10)),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.star,
                                            color: Colors.amber,
                                            size: 3.h,
                                          ),
                                          Text(
                                            'Send it as Gift',
                                            style: Typogaphy.Regular.copyWith(
                                                fontSize: 12.px,
                                                color: Colors.white),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 4.h,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Positioned(
                      top: 25.h,
                      left: 2.w,
                      right: 2.w,
                      child: Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              // Get.to(() => ShopDeatils());
                            },
                            child: Card(
                              color: Colors.white,
                              elevation: 6,
                              child: Container(
                                height: 20.h,
                                // padding: EdgeInsets.only(right: 0.w),
                                child: Column(
                                  children: [
                                    Expanded(
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Align(
                                            alignment: Alignment.topLeft,
                                            child: Container(
                                              height: 10.h,
                                              width: 20.w,
                                              margin: EdgeInsets.symmetric(
                                                  horizontal: 2.w,
                                                  vertical: 1.h),
                                              decoration: BoxDecoration(
                                                  color: Colors.green),
                                            ),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.only(top: 1.h),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  '${_controller.walletDeatilsModel.shops!.shopId!.shopName}',
                                                  style:
                                                      Typogaphy.Medium.copyWith(
                                                          fontSize: 13.px),
                                                ),
                                                Text(
                                                  '${_controller.walletDeatilsModel.shops!.shopId!.speciality}',
                                                  style: Typogaphy.Regular
                                                      .copyWith(
                                                          fontSize: 13.px),
                                                ),
                                                Container(
                                                  margin: EdgeInsets.only(
                                                      top: 0.3.h),
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal: 2.w,
                                                      vertical: 0.3.h),
                                                  decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              5),
                                                      color: AppColors()
                                                          .button_color),
                                                  child: Text(
                                                    'upto 25% off',
                                                    style: Typogaphy.Regular
                                                        .copyWith(
                                                            fontSize: 13.px,
                                                            color: AppColors()
                                                                .white),
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        Get.to(() => ResturantProfile());
                                      },
                                      child: Container(
                                        alignment: Alignment.center,
                                        height: 5.h,
                                        width: double.infinity,
                                        margin: EdgeInsets.only(
                                            right: 4.w,
                                            left: 4.w,
                                            bottom: 1.5.h),
                                        decoration: BoxDecoration(
                                            color: AppColors().button_color,
                                            borderRadius:
                                                BorderRadius.circular(10)),
                                        child: Text(
                                          'Visit Profile',
                                          style: Typogaphy.Regular.copyWith(
                                              fontSize: 13.px,
                                              color: AppColors().white),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )),
    );
  }
}
