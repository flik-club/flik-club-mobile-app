import 'dart:developer';

import 'package:flickclub/controller/nfcController.dart';
import 'package:flickclub/view/registration/loginScreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../utils/appColors.dart';
import '../../../utils/typograpgy.dart';
import 'ShopDeatils.dart';

class MarketHome extends StatefulWidget {
  const MarketHome({super.key});

  @override
  State<MarketHome> createState() => _MarketHomeState();
}

class _MarketHomeState extends State<MarketHome> {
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
          : _controller.walletModel.shops == null
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "You are not login! Please login",
                      style: Typogaphy.SemiBold.copyWith(
                          color: AppColors().black, fontSize: 18.px),
                    ),
                    RawMaterialButton(
                      onPressed: () {
                        Get.to(() => Loginscreen());
                      },
                      child: Container(
                        height: 6.h,
                        alignment: Alignment.center,
                        margin:
                            EdgeInsets.only(top: 3.h, right: 8.w, left: 8.w),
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
                )
              : Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 20.h,
                      width: double.infinity,
                      decoration: BoxDecoration(color: Colors.black),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Marketplace',
                            style: Typogaphy.Regular.copyWith(
                                color: AppColors().white, fontSize: 20.px),
                          ),
                          Text(
                            'Purchase & Gift Digital Voucher',
                            style: Typogaphy.Regular.copyWith(
                                color: AppColors().white, fontSize: 16.px),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: _controller.marketModel.data!.isEmpty ||
                              _controller.marketModel == null
                          ? Text("No Data Found")
                          : ListView.builder(
                              shrinkWrap: true,
                              itemCount: _controller
                                  .marketModel.data!.length,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding: EdgeInsets.symmetric(
                                      vertical: 1.h, horizontal: 2.w),
                                  child: GestureDetector(
                                    onTap: () {
                                      // log("this is shop: ${_controller.marketModel.data![index].toJson()}");
                                      Get.to(() => ShopDeatils(),
                                          arguments: _controller
                                              .marketModel.data![index]
                                              .toJson());
                                    },
                                    child: Card(
                                      color: Colors.white,
                                      elevation: 6,
                                      child: Container(
                                        height: 12.h,
                                        child: Row(
                                          children: [
                                            Container(
                                              height: double.infinity,
                                              width: 20.w,
                                              margin: EdgeInsets.symmetric(
                                                  horizontal: 2.w,
                                                  vertical: 1.h),
                                              decoration: BoxDecoration(
                                                  // image: DecorationImage(
                                                  //     image: NetworkImage(
                                                  //         "https://example.com/logos/logo17.png")),
                                                  color: Colors.green),
                                              // child: Image.network("https://example.com/logos/logo17.png"),
                                            ),
                                            Padding(
                                              padding:
                                                  EdgeInsets.only(top: 1.h),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    '${_controller.marketModel.data![index].shopName}',
                                                    style: Typogaphy.Medium
                                                        .copyWith(
                                                            fontSize: 13.px),
                                                  ),
                                                  Text(
                                                    '${_controller.marketModel.data![index].speciality}',
                                                    style: Typogaphy.Regular
                                                        .copyWith(
                                                            fontSize: 13.px),
                                                  ),
                                                  Container(
                                                    margin: EdgeInsets.only(
                                                        top: 0.3.h),
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 2.w,
                                                            vertical: 0.3.h),
                                                    decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(5),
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
