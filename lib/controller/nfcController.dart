import 'dart:developer';
import 'dart:io';

import 'package:android_intent_plus/android_intent.dart';
import 'package:android_intent_plus/flag.dart';
import 'package:flickclub/constants/CustomSnackBar.dart';
import 'package:flickclub/model/MarketShopModel.dart';
import 'package:flickclub/model/WalletDetailsModel.dart';
import 'package:flickclub/model/WalletModel.dart';
import 'package:flickclub/service/ApiService.dart';
import 'package:flickclub/service/EndPoints.dart';
import 'package:flickclub/service/StripeService.dart';
import 'package:flickclub/splash/splashScreen.dart';
import 'package:flickclub/utils/appColors.dart';
import 'package:flickclub/utils/localStorage.dart';
import 'package:flickclub/utils/typograpgy.dart';
import 'package:flickclub/view/bottomNavbar/nfc/ChatRoom.dart';
import 'package:flickclub/view/bottomNavbar/nfc/ChatScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:nfc_manager/nfc_manager.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import 'package:android_intent_plus/flag.dart';

class NfcController extends GetxController {
  Rx<ValueNotifier<Null>> result = ValueNotifier(null).obs;

  // static const platform = MethodChannel('com.example.nfc/nfc_status');

  var nfcStatus = ''.obs;
  RxString userId = "".obs;
  RxString userEmail = "".obs;
  RxString userName = "".obs;

  RxString userDob = "".obs;
  RxString paymentInentId = "".obs;
  RxString userGender = "".obs;
  RxString tagId = "".obs;
  RxInt activeDay=0.obs;
  RxBool isWalletRoute = false.obs;
  RxBool isLocation = false.obs;
  RxInt bottomBarIndex = 2.obs;
  RxDouble latitude = 37.7749.obs;
  RxDouble longitude = (-122.4194).obs;
  RxList typesLit = [
    {"name": "All", "status": true},
    {"name": "Specially coffee", "status": false},
    {"name": "Cafe", "status": false},
    {"name": "Restaurant ", "status": false},
    {"name": "HairDresser", "status": false},
    {"name": "Great", "status": false},
  ].obs;
  RxBool loader = false.obs;
  MarketShopsModel marketModel = MarketShopsModel();
  WalletModel walletModel = WalletModel();
  WalletDetailsModel walletDeatilsModel = WalletDetailsModel();
  RxString isNFC = 'Checking...'.obs;

  @override
  void onInit() {
    super.onInit();
    // longitude.value=-122.4194;
    getLongLat();
    startNfcScan();
    getMarket();
    getWallet();
    profileDetails();
    checkNfcStatus();
  }
  getLongLat() async {
    // log("i am in side of map");
    latitude.value = await LocalStorage().getData("lat");
    longitude.value = await LocalStorage().getData("lon");
    log("this is latitude: ${longitude.value},");
  }
  Future<void> checkNfcStatus() async {
    bool isNfcSupported = await NfcManager.instance.isAvailable();

    if (isNfcSupported) {
      isNFC.value = 'NFC is supported.';
    } else {
      isNFC.value = 'NFC is not supported on this device.';
      if (Platform.isAndroid) {
        Get.defaultDialog(
          title: "FlikClub Loyality feature requried NFC to Turned ON",
          titleStyle: Typogaphy.Regular.copyWith(
              fontSize: 16.px,
              overflow: TextOverflow.clip,
              color: Colors.black),
          content: Column(
            children: [
              Text(
                "Enable NFC to access all features",
                style: Typogaphy.Regular.copyWith(
                    fontSize: 14.px,
                    overflow: TextOverflow.clip,
                    color: Colors.black),
              ),
              SizedBox(
                height: 2.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  RawMaterialButton(
                      onPressed: () {
                        Get.back();
                      },
                      child: Text("CANCEL")),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 3.w),
                    child: RawMaterialButton(
                        onPressed: () async {
                          try {
                            // Get.back();
                            final intent = AndroidIntent(
                              action: 'android.settings.NFC_SETTINGS',
                              // You generally don't need to specify `data` or `componentName` for this action
                              package: 'com.android.settings',
                            );

                            await intent.launch();
                          } catch (e) {
                            CustomSnackBar().apiSnackBar(
                                "Error",
                                "There is an error to enable NFC",
                                SnackPosition.BOTTOM);
                          }
                        },
                        child: Text("SETTINGS")),
                  ),
                ],
              )
            ],
          ),
        );
      }
    }
    log("this is the result of NFC: ${isNFC.value}");
  }

  Future<void> checkNfcAndOpenSettings(BuildContext context) async {
    try {
      // Check if NFC is supported and enabled
      final nfcManager = NfcManager.instance;

      bool isNfcEnabled = await nfcManager.isAvailable();
      if (isNfcEnabled) {
      } else {
        // NFC is not enabled, open NFC settings
        final intent = AndroidIntent(
          action: 'android.settings.NFC_SETTINGS',
          // You generally don't need to specify `data` or `componentName` for this action
          package: 'com.android.settings',
        );

        await intent.launch();

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Opening NFC settings...')),
        );
      }
    } catch (e) {
      // Handle any exceptions or errors
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error checking NFC status: $e')),
      );
    }
  }

  Future<void> openNfcSettings() async {
    final AndroidIntent intent = AndroidIntent(
      action: 'action_application_details_settings',
      data:
          'package:com.example.app', // replace com.example.app with your applicationId
    );
    await intent.launch();
    // final intent = AndroidIntent(
    //   action: 'android.settings.NFC_SETTINGS',
    //   package: 'com.android.settings',
    //   componentName: 'com.android.settings/.NfcSettings',
    //   // packageName: 'com.android.settings',
    //   flags: <int>[Flag.FLAG_ACTIVITY_NEW_TASK],
    // );
    //
    // try {
    //   await intent.launch();
    // } catch (e) {
    //   log("this is Error in Setting open: $e");
    //   // setState(() {
    //   //   _nfcStatus = 'Cannot open NFC settings.';
    //   // });
    // }
  }

  profileDetails() async {
    var res = await LocalStorage().getData("user");
    log("this is user: $res");
    userId.value = res["_id"];
    userEmail.value = res["email"];
    userName.value = res["userName"];
    userDob.value = res["dob"];
    userGender.value = res["gender"];
  }

  void _tagRead() {
    NfcManager.instance.startSession(onDiscovered: (NfcTag tag) async {
      result.value = tag.data as ValueNotifier<Null>;
      NfcManager.instance.stopSession();
    });
  }
  String identifierToHex(List<int> identifier) {
    return identifier.map((b) => b.toRadixString(16).padLeft(2, '0')).join().toUpperCase();
  }
  Future<void> startNfcScan() async {
    try {
      NfcManager.instance.startSession(
        onDiscovered: (NfcTag tag) async {
          // Handle NFC tag discovery
          print('NFC Tag discovered: ${tag.data }');
          final uidHex = identifierToHex(List<int>.from(tag.data["nfca"]["identifier"]));
          print("UID in hex: $uidHex");

          print('NFC Tag: ${tag.handle}');
          nfcStatus.value =
              'NFC scanning started. ${tag.data} this is Id: ${tag.handle}';
          tagId.value = tag.handle;
          checkTag(uidHex).then((v) async {
            log("this ois tag vlaue::${v}");
            if (v == true) {
              startNfcScan();
                            await getWallet().then((v) {
                if (v == true) {
                  bottomSheet();
                }
              });
            }
          });
        },
      );
      // setState(() {
      // });
    } catch (e) {
      // setState(() {
      nfcStatus.value = 'Failed to start NFC scan: $e';
      // });
    }
  }

  Future deleteUser(String userId) async {
    try {
      loader.value = true;
      Map<String, dynamic> payload = {"userID": userId, "status": true};
      log("this is pay load: $payload");
      var response =
          await Api_Service().putApi(deleteUser_Api, {}, payload, {});
      log("thsi is response: ${response?.data}");

      if (response != null && response.statusCode == 200) {
        loader.value = false;

        LocalStorage().eraseData().whenComplete(() {
          Get.offAll(() => Splashscreen());
        });
      } else {
        loader.value = false;
        // CustomSnackBar().apiSnackBar("${response?.data["result"]}",
        //     "${response?.data["desc"]}", SnackPosition.BOTTOM);
        // LogUtils.logX("getFamilyFeedApi result: fails");
        // return false;
      }
      // emailController.value.clear();
      // confrimPass.value.clear();
    } catch (e) {
      loader.value = false;
      log("this is error: $e");
    } finally {
      loader.value = false;
    }
  }

  Future getMarket() async {
    // try {
      loader.value = true;
      dynamic token = await LocalStorage().getData("token");
      if (token == null) {
        throw Exception("Token is null");
      }
      log("i am is token $token");
      var response = await Api_Service().getApi(
        getShops_Api,
        {"Authorization": "Bearer $token"},
      );
      // log("thsi is response of market model: ${response?.data}");

      if ( response?.statusCode == 200) {
        loader.value = false;
        marketModel = MarketShopsModel.fromJson(response?.data);
        log("thsi is response of market model: ${marketModel.toJson()}");
        // log("this is token: ${response.data["data"]['token']}");

        // Get.to(() => BottomNavBar());
        // CustomSnackBar().apiSnackBar(
        //     "Sucess", "${response?.data["message"]}", SnackPosition.BOTTOM);
        // return true;
      } else {
        loader.value = false;
        CustomSnackBar().apiSnackBar("${response?.data["result"]}",
            "${response?.data["desc"]}", SnackPosition.BOTTOM);
        // LogUtils.logX("getFamilyFeedApi result: fails");
        // return false;
      }
      // emailController.value.clear();
      // confrimPass.value.clear();
    // } catch (e) {
    //   loader.value = false;
    //   log("this is error of market get api: $e");
    // } finally {
    //   loader.value = false;
    // }
  }

  Future getWallet() async {
    try {
      loader.value = true;
      dynamic token = await LocalStorage().getData("token");

      log("i am here $token");
      var response = await Api_Service().getApi(
        getWalletShop_Api,
        {"Authorization": "Bearer $token"},
      );
      log("thsi is response of wallet: ${response?.data}");

      if (response != null && response.statusCode == 200) {
        loader.value = false;
        walletModel = WalletModel.fromJson(response.data);

        // Get the current day of the week
        DateTime now = DateTime.now();
        activeDay.value = now.weekday % 7; // Map Monday=0, ..., Sunday=6
     if(activeDay.value>0){

       activeDay.value--;

     }
        print("Today's day value is: ${activeDay.value}");
        // bottomSheet();
        // log("this is token: ${response.data["data"]['token']}");

        // Get.to(() => BottomNavBar());
        // CustomSnackBar().apiSnackBar(
        //     "Sucess", "${response?.data["message"]}", SnackPosition.BOTTOM);
        return true;
      } else {
        loader.value = false;
        // CustomSnackBar().apiSnackBar("${response?.data["result"]}",
        //     "${response?.data["desc"]}", SnackPosition.BOTTOM);
        // LogUtils.logX("getFamilyFeedApi result: fails");
        // return false;
      }
      // emailController.value.clear();
      // confrimPass.value.clear();
    } catch (e) {
      loader.value = false;
      log("this is error: $e");
    } finally {
      loader.value = false;
    }
  }

  Future getWalletDetails(String UserId) async {
    try {
      log("this is ural: ${getWalletShop_Api + UserId}");
      loader.value = true;
      dynamic token = await LocalStorage().getData("token");

      log("i am here $token");
      var response = await Api_Service().getApi(
        getWalletShop_Api + UserId,
        {"Authorization": "Bearer $token"},
      );
      log("thsi is response of wallet: ${response?.data}");

      if (response != null && response.statusCode == 200) {
        loader.value = false;
        walletDeatilsModel = WalletDetailsModel.fromJson(response.data);
        // log("this is token: ${response.data["data"]['token']}");

        // Get.to(() => BottomNavBar());
        // CustomSnackBar().apiSnackBar(
        //     "Sucess", "${response?.data["message"]}", SnackPosition.BOTTOM);
        // return true;
      } else {
        loader.value = false;
        // CustomSnackBar().apiSnackBar("${response?.data["result"]}",
        //     "${response?.data["desc"]}", SnackPosition.BOTTOM);
        // LogUtils.logX("getFamilyFeedApi result: fails");
        // return false;
      }
      // emailController.value.clear();
      // confrimPass.value.clear();
    } catch (e) {
      loader.value = false;
      log("this is error: $e");
    } finally {
      loader.value = false;
    }
  }

  Future checkTag( String tagID) async {
    try {
      loader.value = true;
      dynamic token = await LocalStorage().getData("token");
      Map<String, dynamic> payload = {
        // "tagId": "68b899be-6196-4236-951c-86ff9c7e6f04",
        "tagId": tagID.toString(),
        // "password": pass.value.text.trim()
      };
      log("this is payload: $token");
      var response = await Api_Service()
          .postApi(tabTag_Api, {"Authorization": "Bearer $token"}, payload);
      log("thsi is response: ${response?.data}");

      if (response != null && response.statusCode == 200) {
        loader.value = false;
        bottomBarIndex.value = 3;
        update();
        // log("this is token: ${response.data["data"]['token']}");
        // await LocalStorage().setData("token", response.data["data"]['token']);
        // await LocalStorage().setData("user", response.data["data"]['user']);
        // Get.to(() => BottomNavBar());
        CustomSnackBar().apiSnackBar(
            "Sucess", "${response?.data["message"]}", SnackPosition.BOTTOM);
        return true;
      } else {
        loader.value = false;
        CustomSnackBar().apiSnackBar(
            "Error", "Your tag is not readable", SnackPosition.BOTTOM);

        // Get.defaultDialog(
        //     title: 'Check You email',
        //     titleStyle: TextStyle(fontSize: 18.px),
        //     barrierDismissible: false,
        //     // Prevents dialog from being dismissed by tapping outside
        //     onWillPop: () async {
        //       // Prevents the dialog from being dismissed by the back button
        //       return Future.value(false);
        //     },
        //     content: Padding(
        //       padding: EdgeInsets.symmetric(horizontal: 4.w),
        //       child: Column(
        //         children: [
        //           Text(
        //             'Please check your email ${emailController.value.text} and verify account to continue',
        //             style: TextStyle(fontSize: 12.px),
        //           ),
        //           // Text(
        //           //   'Enter this Otp: ${response.data["data"]["userID"]}',
        //           //   style: TextStyle(fontSize: 12.px),
        //           // ),
        //           GestureDetector(
        //             onTap: () {
        //               // userId.value= response.data["data"]["userID"].toString();
        //               Get.back();
        //
        //               Get.off(() => Otpscreen(
        //                 token: "",
        //                 email: emailController.value.text,
        //               ));
        //             },
        //             child: Align(
        //               alignment: Alignment.topRight,
        //               child: Text(
        //                 'OK',
        //                 style: TextStyle(
        //                     fontSize: 16.px, fontWeight: FontWeight.w600),
        //               ),
        //             ),
        //           ),
        //         ],
        //       ),
        //     ));
        // LogUtils.logX("getFamilyFeedApi result: fails");
        // return false;
      }
      // emailController.value.clear();
      // pass.value.clear();
    } catch (e) {
      loader.value = false;
      log("this is error: $e");
    } finally {
      loader.value = false;
    }
  }

  Future createChat(String shopId) async {
    try {
      loader.value = true;
      dynamic token = await LocalStorage().getData("token");

      log("i am here $token");
      Map<String, dynamic> payload = {"reciever": shopId.toString()};
      log("this is pay load: $payload");
      var response = await Api_Service()
          .postApi(createChat_Api, {"Authorization": "Bearer $token"}, payload);
      log("thsi is response: ${response?.data}");

      if (response != null && response.statusCode == 200 ||
          response!.statusCode == 201) {
        loader.value = false;
        log("mna code 201 ma ha");

        Get.to(() => ChatScreen(), arguments: {
          "chatId": response.data["data"]["_id"],
          "senderId": response.data["data"]["sender"],
          "reciverId": response.data["data"]["reciever"],
        });
        // LocalStorage().eraseData().whenComplete(() {
        //   Get.offAll(() => Splashscreen());
        // });
      } else if (response!.statusCode == 400) {
        loader.value = false;
        Get.defaultDialog(
            radius: 9,
            content: Padding(
              padding: EdgeInsets.only(top: 1.h, left: 3.w, right: 3.w),
              child: Row(
                children: [
                  InkWell(
                      onTap: () {
                        Get.back();
                      },
                      child: Icon(Icons.close_sharp)),
                  SizedBox(
                    width: 2.w,
                  ),
                  Expanded(
                    child: Text(
                      "You don't have enough coins to chat",
                      style: Typogaphy.Regular.copyWith(
                          overflow: TextOverflow.clip,
                          color: AppColors().black,
                          fontSize: 16.px),
                    ),
                  )
                ],
              ),
            ),
            contentPadding: EdgeInsets.all(0),
            titlePadding: EdgeInsets.all(0),
            title: "",
            titleStyle: TextStyle(fontSize: 0));
        // CustomSnackBar().apiSnackBar("${response?.data["result"]}",
        //     "${response?.data["desc"]}", SnackPosition.BOTTOM);
        // LogUtils.logX("getFamilyFeedApi result: fails");
        // return false;
      } else {
        loader.value = false;
      }
      // emailController.value.clear();
      // confrimPass.value.clear();
    } catch (e) {
      loader.value = false;
      log("this is error: $e");
    } finally {
      loader.value = false;
    }
  }

  _checkNfcStatus() async {
    // try {
    //   final bool isNfcEnabled = await platform.invokeMethod('isNfcEnabled');
    //   nfcStatus.value = isNfcEnabled ? 'NFC is enabled.' : 'NFC is disabled.';
    // } on PlatformException catch (e) {
    //   nfcStatus.value = 'Failed to check NFC status: ${e.message}';
    // }
  }

  bottomSheet() {
    Get.bottomSheet(
      isScrollControlled: true,
      // isDismissible: true, // Allows dismissing the bottom sheet by tapping outside
      // enableDrag: true, //
      Container(
        margin: EdgeInsets.only(
          top: 0.h,
        ),
        width: double.infinity,
        height: 90.h,
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30), topRight: Radius.circular(30))),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Align(
            //   alignment: Alignment.topRight,
            //   child: IconButton(
            //       onPressed: () {
            //         Get.back();
            //       },
            //       icon: Icon(Icons.close_sharp)),
            // ),
            InkWell(
              onTap: () {
                Get.back();
              },
              child: Padding(
                padding: EdgeInsets.only(top: 1.5.h, right: 3.w),
                child: Align(
                  alignment: Alignment.topRight,
                  child: Image.asset(
                    "assets/images/Multiply.png",
                    height: 3.h,
                  ),
                ),
              ),
            ),
            // Text('Sign up to collect more stamps!'),
            Container(
              padding: EdgeInsets.symmetric(vertical: 1.5.h, horizontal: 8.w),
              margin: EdgeInsets.symmetric(vertical: 1.h),
              decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(15)),
              child: Image.asset("assets/images/coffee1.png"),
            ),
            Text(
              "Stamp Added",
              style: Typogaphy.SemiBold.copyWith(
                  fontSize: 20.px,
                  overflow: TextOverflow.clip,
                  color: Colors.black),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
              child: Text(
                "You have earned 1 stamp. You now have ${walletModel.shops![0].pointsEarned} out of ${walletModel.shops![0].shopId!.pointLimit} Stamp for Bearwood Edge Coffee",
                textAlign: TextAlign.center,
                style: Typogaphy.Regular.copyWith(
                    fontSize: 14.px,
                    overflow: TextOverflow.clip,
                    color: AppColors().button_color),
              ),
            ),
            Image.asset("assets/images/flik 2.png"),

            SizedBox(
              height: 2.h,
            ),

            Container(
              // height: 25.h,
              width: double.infinity,
              margin:
                  EdgeInsets.only(top: 1.h, bottom: 2.h, left: 7.w, right: 7.w),
              padding:
                  EdgeInsets.only(top: 3.h, right: 3.w, left: 3.w, bottom: 1.h),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: AppColors().grey_card_color),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Wrap(
                          spacing: 5.w,
                          runSpacing: 2.h,
                          children: List.generate(
                              walletModel.shops![0].shopId!.pointLimit!.toInt(),
                              (index) => Container(
                                    height: 7.h,
                                    width: 14.w,
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: AppColors().grey_stamp_color),
                                    child: index <
                                            walletModel.shops![0].pointsEarned!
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
                    padding: EdgeInsets.only(top: 2.h),
                    child: Text(
                      'Collect 6 stamps, Get 1 free coffee',
                      style: Typogaphy.Regular.copyWith(
                          fontSize: 13.px, color: AppColors().white),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
      // isDismissible: false, // Disable dismissing
      // enableDrag: false, // Disable drag-to-dismiss
    );
  }
}
