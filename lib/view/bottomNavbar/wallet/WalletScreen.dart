import 'dart:developer';

import 'package:flickclub/controller/nfcController.dart';
import 'package:flickclub/view/registration/loginScreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../utils/appColors.dart';
import '../../../utils/typograpgy.dart';
import 'ResturantScreen.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  NfcController _controller = Get.find<NfcController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors().background_color,
      body: Obx(() => _controller.loader.value == true
          ? Center(
              child: CircularProgressIndicator(
                color: AppColors().button_color,
              ), // Shows the loading spinner
            )
          : _controller.walletModel.shops==null?Column(mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("You are not login! Please login",
                style: Typogaphy.SemiBold.copyWith(
                    color: AppColors().black, fontSize: 18.px),), RawMaterialButton(
                onPressed: () {Get.to(()=>Loginscreen());},
                child: Container(
                  height: 6.h,
                  alignment: Alignment.center,
                  margin: EdgeInsets.only(
                      top: 3.h, right: 8.w, left: 8.w),
                  decoration: BoxDecoration(
                      color: AppColors().button_color,
                      borderRadius: BorderRadius.circular(10)),
                  child: Text(
                    'Login',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ): Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  height: 20.h,
                  alignment: Alignment.bottomCenter,
                  padding: EdgeInsets.only(bottom: 1.h),
                  width: double.infinity,
                  decoration: BoxDecoration(color: Colors.black),
                  child: Text(
                    'Your Wallet',
                    style: Typogaphy.Regular.copyWith(
                        color: AppColors().white, fontSize: 20.px),
                  ),
                ),
                _controller.walletModel.shops!.isEmpty
                    ? Padding(
                        padding: EdgeInsets.symmetric(vertical: 2.h),
                        child: Column(
                          children: [
                            Text(
                              "You don’t have any cards yet !",
                              style: Typogaphy.SemiBold.copyWith(
                                  color: AppColors().black, fontSize: 18.px),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 3.h),
                              child: Text(
                                "Your loyalty cards will appear here when you tap a tag & collect a stamp",
                                style: Typogaphy.Regular.copyWith(
                                    color: AppColors().black, fontSize: 15.px),
                              ),
                            ),
                            RawMaterialButton(
                              onPressed: () {},
                              child: Container(
                                height: 6.h,
                                alignment: Alignment.center,
                                margin: EdgeInsets.only(
                                    top: 3.h, right: 8.w, left: 8.w),
                                decoration: BoxDecoration(
                                    color: AppColors().button_color,
                                    borderRadius: BorderRadius.circular(10)),
                                child: Text(
                                  'Discover More Places',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    : Expanded(
                        child: ListView.builder(
                            itemCount: _controller.walletModel.shops!.length,
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: () {
                                  log("this is shop id:${_controller.walletModel.shops![index].shopId!.id}");
                                  _controller.loader.value = true;
                                  _controller.isWalletRoute.value = true;
                                  Get.to(() => ResturantScreen(),
                                      arguments: _controller.walletModel.shops![index].shopId!.id);
                                },
                                child: Card(
                                  shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(15.0)),
                                  margin: EdgeInsets.only(
                                      top: index == 0 ? 0 : 2.h,
                                      bottom: 2.h,
                                      left: 3.w,
                                      right: 3.w),
                                  elevation: 8,
                                  child: Container(
                                    // height: 20.h,
                                    decoration: BoxDecoration(
                                        color: Colors.transparent),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          height: 10.h,
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                              image: DecorationImage(
                                                  fit: BoxFit.cover,
                                                  image: AssetImage(
                                                      'assets/images/Rectangle 14.png')),
                                              color: Colors.transparent),
                                        ),
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                              vertical: 1.h, horizontal: 3.w),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                '${_controller.walletModel.shops![index].shopId!.shopName}',
                                                style:
                                                    Typogaphy.SemiBold.copyWith(
                                                        color:
                                                            AppColors().black,
                                                        fontSize: 12.px),
                                              ),
                                              Text(
                                                '${_controller.walletModel.shops![index].shopId!.speciality}',
                                                style:
                                                    Typogaphy.Regular.copyWith(
                                                        color:
                                                            AppColors().black,
                                                        fontSize: 12.px),
                                              ),
                                              Row(
                                                children: [
                                                  Icon(Icons.location_on_sharp),
                                                  Text(
                                                    'Lahore, Pk',
                                                    style: Typogaphy.Regular
                                                        .copyWith(
                                                            color: AppColors()
                                                                .black,
                                                            fontSize: 12.px),
                                                  ),
                                                ],
                                              ),
                                              ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                child: LinearProgressIndicator(
                                                  value:_controller
                                                      .walletModel
                                                      .shops![index]
                                                      .pointsEarned!
                                                      .toDouble() >
                                                      _controller
                                                          .walletModel
                                                          .shops![index]
                                                          .shopId!
                                                          .pointLimit!
                                                          .toDouble()?0.5:
                                                    _controller
                                                          .walletModel
                                                          .shops![index]
                                                          .pointsEarned!
                                                          .toDouble() /
                                                      _controller
                                                          .walletModel
                                                          .shops![index]
                                                          .shopId!
                                                          .pointLimit!
                                                          .toDouble(),
                                                  minHeight: 10,
                                                  // Sets the progress value (0.0 to 1.0)
                                                  backgroundColor:
                                                      Colors.grey[300],
                                                  valueColor:
                                                      AlwaysStoppedAnimation<
                                                              Color>(
                                                          AppColors()
                                                              .button_color),
                                                ),
                                              ),
                                              SizedBox(
                                                height: 1.h,
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  // Icon(Icons.location_on_sharp),
                                                  Text(
                                                    '${_controller.walletModel.shops![index].pointsEarned}/${_controller.walletModel.shops![index].shopId!.pointLimit}',
                                                    style: Typogaphy.SemiBold
                                                        .copyWith(
                                                            color: AppColors()
                                                                .black,
                                                            fontSize: 12.px),
                                                  ),
                                                  Text(
                                                    'Earn 1 free coffee',
                                                    style: Typogaphy.Regular
                                                        .copyWith(
                                                            color: AppColors()
                                                                .button_color,
                                                            fontSize: 12.px),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }))
              ],
            )),
    );
  }
}
