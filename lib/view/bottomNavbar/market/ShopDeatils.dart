import 'dart:developer';

import 'package:flickclub/controller/nfcController.dart';
import 'package:flickclub/service/StripeService.dart';
import 'package:flickclub/view/bottomNavbar/market/StripeTest.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../utils/appColors.dart';
import '../../../utils/typograpgy.dart';
import 'SendGiftScreen.dart';

class ShopDeatils extends StatefulWidget {
  const ShopDeatils({super.key});

  @override
  State<ShopDeatils> createState() => _ShopDeatilsState();
}

class _ShopDeatilsState extends State<ShopDeatils> {
  int _selectedValue = 1;
  NfcController _controller = Get.find<NfcController>();

  @override
  void initState() {
    // TODO: implement initState
    setState(() {
      log("this is details screen: ${Get.arguments}");
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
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
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Container(
                          height: 6.h,
                          margin:
                              EdgeInsets.only(top: 10.h, left: 3.w, right: 3.w),
                          padding: EdgeInsets.symmetric(
                              vertical: 1.h, horizontal: 3.w),
                          decoration: BoxDecoration(
                              color: AppColors().button_color,
                              borderRadius: BorderRadius.circular(10)),
                          child: Row(
                            children: [
                              Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: 3.h,
                              ),
                              Text(
                                'Get a loyalty stamp for every voucher purchased!',
                                style: Typogaphy.Regular.copyWith(
                                    fontSize: 12.px, color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 2.h,
                        ),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(5),
                          child: Card(
                            color: Colors.white,
                            margin: EdgeInsets.symmetric(
                                horizontal: 4.w, vertical: 2.h),
                            elevation: 5,
                            child: Column(
                              children: [
                                ListTile(
                                  contentPadding: EdgeInsets.symmetric(
                                    vertical: 0,
                                  ),
                                  horizontalTitleGap: 0,
                                  // minVerticalPadding: 0,
                                  title: Text(
                                    '5x 1 Free Bondi Bowl',
                                    style: Typogaphy.Regular.copyWith(
                                        fontSize: 12.px, color: Colors.black),
                                  ),
                                  subtitle: Text(
                                    '15% off',
                                    style: Typogaphy.Regular.copyWith(
                                        fontSize: 12.px,
                                        color: Color(0xff04B4EC)),
                                  ),
                                  trailing: Padding(
                                    padding: EdgeInsets.only(right: 5.w),
                                    child: Text(
                                      '£ 33.70',
                                      style: Typogaphy.Regular.copyWith(
                                          fontSize: 12.px,
                                          color: AppColors().button_color),
                                    ),
                                  ),
                                  leading: Radio<int>(
                                    value: 1,
                                    activeColor: Colors.green,
                                    groupValue: _selectedValue,
                                    onChanged: (int? value) {
                                      setState(() {
                                        _selectedValue = value!;
                                      });
                                    },
                                  ),
                                ),
                                Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 6.w),
                                  child: Divider(
                                    color: Colors.grey.withOpacity(0.2),
                                  ),
                                ),
                                ListTile(
                                  contentPadding: EdgeInsets.symmetric(
                                    vertical: 0,
                                  ),
                                  horizontalTitleGap: 0,
                                  // minVerticalPadding: 0,
                                  title: Text(
                                    '5x 1 Free Bondi Bowl',
                                    style: Typogaphy.Regular.copyWith(
                                        fontSize: 12.px, color: Colors.black),
                                  ),
                                  subtitle: Text(
                                    '15% off',
                                    style: Typogaphy.Regular.copyWith(
                                        fontSize: 12.px,
                                        color: Color(0xff04B4EC)),
                                  ),
                                  trailing: Padding(
                                    padding: EdgeInsets.only(right: 5.w),
                                    child: Text(
                                      '£ 63.70',
                                      style: Typogaphy.Regular.copyWith(
                                          fontSize: 12.px,
                                          color: AppColors().button_color),
                                    ),
                                  ),
                                  leading: Radio<int>(
                                    value: 2,
                                    activeColor: Colors.green,
                                    groupValue: _selectedValue,
                                    onChanged: (int? value) {
                                      setState(() {
                                        _selectedValue = value!;
                                      });
                                    },
                                  ),
                                ),
                                Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 6.w),
                                  child: Divider(
                                    color: Colors.grey.withOpacity(0.2),
                                  ),
                                ),
                                ListTile(
                                  contentPadding: EdgeInsets.symmetric(
                                    vertical: 0,
                                  ),
                                  horizontalTitleGap: 0,
                                  // minVerticalPadding: 0,
                                  title: Text(
                                    '5x 1 Free Bondi Bowl',
                                    style: Typogaphy.Regular.copyWith(
                                        fontSize: 12.px, color: Colors.black),
                                  ),
                                  subtitle: Text(
                                    '15% off',
                                    style: Typogaphy.Regular.copyWith(
                                        fontSize: 12.px,
                                        color: Color(0xff04B4EC)),
                                  ),
                                  trailing: Padding(
                                    padding: EdgeInsets.only(right: 5.w),
                                    child: Text(
                                      '£ 89.70',
                                      style: Typogaphy.Regular.copyWith(
                                          fontSize: 12.px,
                                          color: AppColors().button_color),
                                    ),
                                  ),
                                  leading: Radio<int>(
                                    value: 3,
                                    activeColor: Colors.green,
                                    groupValue: _selectedValue,
                                    onChanged: (int? value) {
                                      setState(() {
                                        _selectedValue = value!;
                                      });
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 1.w),
                          child: Text(
                            'NB : Vouchers can only be redeemed in-store using a \n FLIK CLUB account, for the item(s) described above',
                            style: Typogaphy.Regular.copyWith(
                              fontSize: 12.px,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            StripeService.instance
                                .makePayment(amount: 200,shopId: Get.arguments["_id"].toString());
                            log("this is shop id: ${Get.arguments["_id"]}");
                            // _controller.paymentIntentApi("1500");
                            // Get.to(()=>PaymentScreen());
                            // log("this is selectred value: ${_selectedValue}")
                            // ;
                          },
                          child: Container(
                            height: 6.h,
                            margin: EdgeInsets.only(
                                top: 3.h, left: 6.w, right: 6.w),
                            padding: EdgeInsets.symmetric(
                                vertical: 1.h, horizontal: 3.w),
                            decoration: BoxDecoration(
                                color: AppColors().button_color,
                                borderRadius: BorderRadius.circular(10)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset(
                                    'assets/images/wallet icon.svg'),
                                SizedBox(
                                  width: 4.w,
                                ),
                                Text(
                                  'Buy for yourself',
                                  style: Typogaphy.Regular.copyWith(
                                      fontSize: 12.px, color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                        ),
                        // GestureDetector(
                        //   onTap: () {
                        //     Get.to(() => SendGiftScrenn(),arguments: Get.arguments);
                        //   },
                        //   child: Container(
                        //     height: 6.h,
                        //     margin: EdgeInsets.only(
                        //         top: 2.h, left: 6.w, right: 6.w),
                        //     padding: EdgeInsets.symmetric(
                        //         vertical: 1.h, horizontal: 3.w),
                        //     decoration: BoxDecoration(
                        //         color: AppColors().blue_button_color,
                        //         borderRadius: BorderRadius.circular(10)),
                        //     child: Row(
                        //       mainAxisAlignment: MainAxisAlignment.center,
                        //       children: [
                        //         SvgPicture.asset('assets/images/gift icon.svg'),
                        //         SizedBox(
                        //           width: 4.w,
                        //         ),
                        //         Text(
                        //           'Send it as Gift',
                        //           style: Typogaphy.Regular.copyWith(
                        //               fontSize: 12.px, color: Colors.white),
                        //         ),
                        //       ],
                        //     ),
                        //   ),
                        // ),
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
                    Get.to(() => ShopDeatils());
                  },
                  child: Card(
                    color: Colors.white,
                    elevation: 6,
                    child: Container(
                      height: 10.h,
                      padding: EdgeInsets.only(right: 25.w),
                      child: Row(
                        children: [
                          Container(
                            height: double.infinity,
                            width: 20.w,
                            margin: EdgeInsets.symmetric(
                                horizontal: 2.w, vertical: 1.h),
                            decoration: BoxDecoration(color: Colors.green),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 1.h),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${Get.arguments["shop_name"]}',
                                  style: Typogaphy.Medium.copyWith(
                                      fontSize: 13.px),
                                ),
                                Text(
                                  '${Get.arguments["speciality"]}',
                                  style: Typogaphy.Regular.copyWith(
                                      fontSize: 13.px),
                                ),
                                Container(
                                  margin: EdgeInsets.only(top: 0.3.h),
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 2.w, vertical: 0.3.h),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      color: AppColors().button_color),
                                  child: Text(
                                    'upto 25% off',
                                    style: Typogaphy.Regular.copyWith(
                                        fontSize: 13.px,
                                        color: AppColors().white),
                                  ),
                                )
                              ],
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
      ),
    );
  }
}
