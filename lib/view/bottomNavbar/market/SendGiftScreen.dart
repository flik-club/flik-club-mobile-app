
import 'dart:developer';

import 'package:flickclub/service/StripeService.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../utils/appColors.dart';
import '../../../utils/typograpgy.dart';

class SendGiftScrenn extends StatefulWidget {
  const SendGiftScrenn({super.key});

  @override
  State<SendGiftScrenn> createState() => _SendGiftScrennState();
}

class _SendGiftScrennState extends State<SendGiftScrenn> {
  int _selectedValue = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(children: [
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
                    child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 2.h),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 8.h,
                    ),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(5),
                      child: Card(
                        color: Colors.white,
                        // margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                        elevation: 5,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: 1.h, horizontal: 3.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                // height: double.infinity,
                                width: 51.w,
                                child: Column(children: [
                                  Text(
                                    'Gifting 5x 1 Free Bondi Bowl for Bondi Bowls!',
                                    style: Typogaphy.SemiBold.copyWith(
                                        fontSize: 12.px,
                                        overflow: TextOverflow.clip),
                                  ),
                                  SizedBox(
                                    height: 2.h,
                                  ),
                                  Text(
                                    'NB: These voucher can only be redeemed using a Flik-Club account. Please ensure the gift voucher recipient has an NFC-enabled phone and can download Flik-Club before purchasing!',
                                    style: Typogaphy.Regular.copyWith(
                                        fontSize: 12.px,
                                        overflow: TextOverflow.clip),
                                  ),
                                  SizedBox(
                                    height: 2.h,
                                  ),
                                ]),
                              ),
                              Image.asset('assets/images/gift 1.png')
                            ],
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 2.h),
                      child: Text(
                        'To (Name)',
                        style: Typogaphy.SemiBold.copyWith(
                            fontSize: 14.px, overflow: TextOverflow.clip),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 2.w),
                      margin: EdgeInsets.symmetric(vertical: 1.h),
                      decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.3),
                              // Shadow color with opacity
                              spreadRadius: 1,
                              // How much the shadow spreads
                              blurRadius: 5,
                              // How blurred the shadow is
                              offset:
                                  Offset(0, 4), // Offset of the shadow (x, y)
                            ),
                          ],
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6)),
                      child: TextFormField(
                        // controller: _controller.NameController.value,

                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your name';
                          }
                          return null; // Return null if the input is valid
                        },

                        decoration: InputDecoration(
                            enabledBorder: InputBorder.none,
                            // Remove the border when the field is not focused
                            focusedBorder: InputBorder.none,
                            hintText: 'JhonDoe',
                            hintStyle:
                                TextStyle(color: Colors.grey, fontSize: 14.px)
                            // Optional: Customize the border when the field is disabled
                            ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 0.h),
                      child: Text(
                        'From (Name)',
                        style: Typogaphy.SemiBold.copyWith(
                            fontSize: 14.px, overflow: TextOverflow.clip),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 2.w),
                      margin: EdgeInsets.symmetric(vertical: 1.h),
                      decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.3),
                              // Shadow color with opacity
                              spreadRadius: 1,
                              // How much the shadow spreads
                              blurRadius: 5,
                              // How blurred the shadow is
                              offset:
                                  Offset(0, 4), // Offset of the shadow (x, y)
                            ),
                          ],
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6)),
                      child: TextFormField(
                        // controller: _controller.NameController.value,

                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your name';
                          }
                          return null; // Return null if the input is valid
                        },

                        decoration: InputDecoration(
                            enabledBorder: InputBorder.none,
                            // Remove the border when the field is not focused
                            focusedBorder: InputBorder.none,
                            hintText: 'peterson',
                            hintStyle:
                                TextStyle(color: Colors.grey, fontSize: 14.px)
                            // Optional: Customize the border when the field is disabled
                            ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 1.h),
                      child: Text(
                        'Message (optional)',
                        style: Typogaphy.SemiBold.copyWith(
                            fontSize: 14.px, overflow: TextOverflow.clip),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 2.w),
                      margin: EdgeInsets.symmetric(vertical: 1.h),
                      decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.3),
                              // Shadow color with opacity
                              spreadRadius: 1,
                              // How much the shadow spreads
                              blurRadius: 5,
                              // How blurred the shadow is
                              offset:
                                  Offset(0, 4), // Offset of the shadow (x, y)
                            ),
                          ],
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6)),
                      child: TextFormField(
                        // controller: _controller.NameController.value,
                        // maxLength: 100,
                        maxLines: 5,

                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your name';
                          }
                          return null; // Return null if the input is valid
                        },

                        decoration: InputDecoration(
                            enabledBorder: InputBorder.none,
                            // Remove the border when the field is not focused
                            focusedBorder: InputBorder.none,
                            hintText: 'Enter your message',
                            hintStyle:
                                TextStyle(color: Colors.grey, fontSize: 14.px)
                            // Optional: Customize the border when the field is disabled
                            ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 1.h),
                      child: Text(
                        'Voucher Theme',
                        style: Typogaphy.SemiBold.copyWith(
                            fontSize: 14.px, overflow: TextOverflow.clip),
                      ),
                    ),
                    SizedBox(
                      height: 1.h,
                    ),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                                vertical: 0.9.h, horizontal: 2.w),
                            margin: EdgeInsets.only(right: 4.w),
                            decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.2),
                                    // Shadow color
                                    spreadRadius: 5,
                                    // How much the shadow spreads
                                    blurRadius: 10,
                                    // How blurred the shadow is
                                    offset: Offset(
                                        0, 4), // How much the shadow is offset
                                  ),
                                ],
                                color: AppColors().white,
                                borderRadius: BorderRadius.circular(10)),
                            child: Image.asset('assets/images/giftt 2.png'),
                          ),
                          Container(
                            margin: EdgeInsets.only(right: 4.w),
                            padding: EdgeInsets.symmetric(
                                vertical: 0.9.h, horizontal: 2.w),
                            decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.2),
                                    // Shadow color
                                    spreadRadius: 5,
                                    // How much the shadow spreads
                                    blurRadius: 10,
                                    // How blurred the shadow is
                                    offset: Offset(
                                        0, 4), // How much the shadow is offset
                                  ),
                                ],
                                color: AppColors().white,
                                borderRadius: BorderRadius.circular(10)),
                            child: Image.asset('assets/images/giftt 2.png'),
                          ),
                          Container(
                            margin: EdgeInsets.only(right: 4.w),
                            padding: EdgeInsets.symmetric(
                                vertical: 0.9.h, horizontal: 2.w),
                            decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.2),
                                    // Shadow color
                                    spreadRadius: 5,
                                    // How much the shadow spreads
                                    blurRadius: 10,
                                    // How blurred the shadow is
                                    offset: Offset(
                                        0, 4), // How much the shadow is offset
                                  ),
                                ],
                                color: AppColors().white,
                                borderRadius: BorderRadius.circular(10)),
                            child: Image.asset('assets/images/giftt 2.png'),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                                vertical: 0.9.h, horizontal: 2.w),
                            decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.2),
                                    // Shadow color
                                    spreadRadius: 5,
                                    // How much the shadow spreads
                                    blurRadius: 10,
                                    // How blurred the shadow is
                                    offset: Offset(
                                        0, 4), // How much the shadow is offset
                                  ),
                                ],
                                color: AppColors().white,
                                borderRadius: BorderRadius.circular(10)),
                            child: Image.asset('assets/images/giftt 2.png'),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 2.h, left: 3.w),
                      child: Text(
                        'Where should we send the vouchers..',
                        style: Typogaphy.Regular.copyWith(
                            fontSize: 14.px, color: Colors.black),
                      ),
                    ),
                    ListTile(
                      contentPadding: EdgeInsets.symmetric(
                        vertical: 0,
                      ),
                      horizontalTitleGap: 0,
                      // minVerticalPadding: 0,
                      title: Text(
                        'Email gift vouchers code to my self now (I will share with a friend my self)',
                        style: Typogaphy.Regular.copyWith(
                            fontSize: 12.px,
                            color: Colors.black,
                            overflow: TextOverflow.clip),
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
                    ListTile(
                      contentPadding:
                          EdgeInsets.symmetric(vertical: 0, horizontal: 0),
                      horizontalTitleGap: 0,
                      // minVerticalPadding: 0,
                      title: Text(
                        'Schedule e-gift to a friends email',
                        style: Typogaphy.Regular.copyWith(
                            fontSize: 12.px, color: Colors.black),
                      ),

                      leading: Radio<int>(
                        splashRadius: 1,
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
                    Text(
                      'Recipient email address:',
                      style: Typogaphy.SemiBold.copyWith(
                          fontSize: 14.px, overflow: TextOverflow.clip),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 2.w),
                      margin: EdgeInsets.symmetric(vertical: 1.h),
                      decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.3),
                              // Shadow color with opacity
                              spreadRadius: 1,
                              // How much the shadow spreads
                              blurRadius: 5,
                              // How blurred the shadow is
                              offset:
                                  Offset(0, 4), // Offset of the shadow (x, y)
                            ),
                          ],
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6)),
                      child: TextFormField(
                        // controller: _controller.NameController.value,
                        // maxLength: 100,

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
                            hintText: 'examole@gmail.com',
                            hintStyle:
                                TextStyle(color: Colors.grey, fontSize: 14.px)
                            // Optional: Customize the border when the field is disabled
                            ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        log("this is shop ki id: ${Get.arguments["_id"]}");
                         StripeService.instance.makePayment(amount: 10,shopId: Get.arguments["_id"]);
                      },
                      child: Container(
                        height: 6.h,
                        alignment: Alignment.center,
                        margin: EdgeInsets.only(top: 5.h, bottom: 2.h),
                        decoration: BoxDecoration(
                            color: AppColors().button_color,
                            borderRadius: BorderRadius.circular(10)),
                        child: Text(
                          'Checkout',
                          style: Typogaphy.Regular.copyWith(
                              fontSize: 16.px,
                              overflow: TextOverflow.clip,
                              color: AppColors().white),
                        ),
                      ),
                    ),
                  ]),
            ))),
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
                              style: Typogaphy.Medium.copyWith(fontSize: 13.px),
                            ),
                            Text(
                              '${Get.arguments["speciality"]}',
                              style:
                                  Typogaphy.Regular.copyWith(fontSize: 13.px),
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
                                    fontSize: 13.px, color: AppColors().white),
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
    ]));
  }
}
