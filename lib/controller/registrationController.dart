import 'dart:developer';

import 'package:flickclub/main.dart';
import 'package:flickclub/service/EndPoints.dart';
import 'package:flickclub/utils/localStorage.dart';
import 'package:flickclub/view/bottomNavbar/bottomBar.dart';
import 'package:flickclub/view/registration/EmailPassword.dart';
import 'package:flickclub/view/registration/OtpScreen.dart';
import 'package:flickclub/view/registration/SimpleLogin.dart';
import 'package:flickclub/view/registration/loginWithEmail.dart';
import 'package:flickclub/view/registration/profileSetup.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../constants/CustomSnackBar.dart';
import '../service/ApiService.dart';

class RegistrationController extends GetxController {
  RxBool toggle = true.obs;
  RxBool showPass = true.obs;
  RxBool loader = false.obs;
  RxBool isPasswordField = false.obs;
  RxString userId = "".obs;
  RxString userGender = "MALE".obs;
  RxString authToken = "".obs;
  Rx<GlobalKey<FormState>> formKey = GlobalKey<FormState>().obs;
  Rx<GlobalKey<FormState>> passwordFormKey = GlobalKey<FormState>().obs;
  Rx<GlobalKey<FormState>> otpFormKey = GlobalKey<FormState>().obs;
  Rx<GlobalKey<FormState>> updateProfileFormKey = GlobalKey<FormState>().obs;
  Rx<TextEditingController> NameController = TextEditingController().obs;
  Rx<TextEditingController> emailController = TextEditingController().obs;
  Rx<TextEditingController> DOBController = TextEditingController().obs;
  Rx<TextEditingController> pass = TextEditingController().obs;
  Rx<TextEditingController> confrimPass = TextEditingController().obs;
  Rx<TextEditingController> otpText = TextEditingController().obs;
  RxList gender = [
    {
      'name': 'Male',
      'image': 'assets/images/male.svg',
      'color': true,
    },
    {
      'name': 'Female',
      'image': 'assets/images/female.svg',
      'color': false,
    },
    {
      'name': 'Other',
      'image': 'assets/images/other.svg',
      'color': false,
    },
    {
      'name': 'Rather not say',
      'image': 'assets/images/rather not to say.svg',
      'color': false,
    },
  ].obs;

  @override
  void onInit() {
    super.onInit();
    // Show the bottom sheet when the controller is initialized
    // bottomSheet();
  }

  Future registorApi() async {
    try {
      loader.value = true;
      Map<String, dynamic> payload = {
        "email": emailController.value.text.trim(),
        "password": confrimPass.value.text.trim()
      };
      var response = await Api_Service().postApi(registor_Api, {}, payload);
      if (response != null && response.statusCode == 200) {
        loader.value = false;
        Get.defaultDialog(
            title: 'Check You email',
            titleStyle: TextStyle(fontSize: 18.px),
            barrierDismissible: false,
            // Prevents dialog from being dismissed by tapping outside
            onWillPop: () async {
              // Prevents the dialog from being dismissed by the back button
              return Future.value(false);
            },
            content: Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: Column(
                children: [
                  Text(
                    'Please check your email ${emailController.value.text} and verify account to continue',
                    style: TextStyle(fontSize: 12.px),
                  ),
                  // Text(
                  //   'Enter this Otp: ${response.data["data"]["userID"]}',
                  //   style: TextStyle(fontSize: 12.px),
                  // ),
                  GestureDetector(
                    onTap: () {
                      userId.value = response.data["data"]["userID"].toString();
                      Get.back();

                      Get.offAll(() => Otpscreen(
                            token: response.data["data"]["userID"].toString(),
                            email: emailController.value.text,
                          ));
                    },
                    child: Align(
                      alignment: Alignment.topRight,
                      child: Text(
                        'OK',
                        style: TextStyle(
                            fontSize: 16.px, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ],
              ),
            ));
        // return true;
      } else {
        loader.value = false;
        CustomSnackBar().apiSnackBar("${response!.data["result"]}",
            "${response!.data["desc"]}", SnackPosition.BOTTOM);
        // LogUtils.logX("getFamilyFeedApi result: fails");
        // return false;
      }
      // emailController.value.clear();
      confrimPass.value.clear();
      pass.value.clear();
    } catch (e) {
      loader.value = false;
      log("this is error: $e");
    } finally {
      loader.value = false;
    }
  }

  Future googleLogin(String accessToken) async {
    try {
      loader.value = true;
      Map<String, dynamic> payload = {
        "token": accessToken.toString(),
      };
      var response = await Api_Service().postApi(googleLogin_Api, {}, payload);
      log("this is google: ${response!.data}");
      if (response != null && response.statusCode == 200) {
        loader.value = false;
        if (response.data["data"]["user"]["gender"] != null) {


          await LocalStorage().setData("token", response.data["data"]['token']);
          await LocalStorage().setData("user", response.data["data"]['user']);
          Get.offAll(() => BottomNavBar());
          CustomSnackBar().apiSnackBar(
              "Sucess", "${response?.data["message"]}", SnackPosition.BOTTOM);
        } else {
          log("i am in gender null ${response.data}");
          Get.offAll(() => ProfileSetup(
                userId: response.data["data"]["user"]["_id"],
                email: response.data["data"]["user"]["email"],
            isGmailRoute: true,

            authToken:authToken.value ,
              ));
          authToken.value=response.data["data"]["token"].toString();
          log("this is setting token here: ${authToken.value}");
        }
        // return true;
      } else {
        loader.value = false;
        CustomSnackBar().apiSnackBar("${response!.data["result"]}",
            "${response!.data["desc"]}", SnackPosition.BOTTOM);
        // LogUtils.logX("getFamilyFeedApi result: fails");
        // return false;
      }
      // emailController.value.clear();
      confrimPass.value.clear();
      pass.value.clear();
    } catch (e) {
      loader.value = false;
      log("this is error: $e");
    } finally {
      loader.value = false;
    }
  }

  Future validateUser() async {
    try {
      loader.value = true;
      Map<String, dynamic> payload = {
        "email": emailController.value.text.trim(),
        // "password": confrimPass.value.text.trim()
      };
      var response = await Api_Service().postApi(validateUser_Api, {}, payload);
      if (response != null && response.statusCode == 200) {
        loader.value = false;
        if (response.data["success"] == true) {
          loader.value = false;
          isPasswordField.value = true;
        }
        // return true;
      } else if (response!.data["desc"] == "User does not exist" &&
          response.data["result"] == "error") {
        log("i am here");
        loader.value = false;
        Get.offAll(() => EmailPassword());
      } else {
        loader.value = false;
        // CustomSnackBar().apiSnackBar("Error",
        //     "Your Account is not verified", SnackPosition.BOTTOM);
        Get.defaultDialog(
            title: 'Check You email',
            titleStyle: TextStyle(fontSize: 18.px),
            barrierDismissible: false,
            // Prevents dialog from being dismissed by tapping outside
            onWillPop: () async {
              // Prevents the dialog from being dismissed by the back button
              return Future.value(false);
            },
            content: Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: Column(
                children: [
                  Text(
                    'Please check your email ${emailController.value.text} and verify account to continue',
                    style: TextStyle(fontSize: 12.px),
                  ),
                  // Text(
                  //   'Enter this Otp: ${response.data["data"]["otp"]}',
                  //   style: TextStyle(fontSize: 12.px),
                  // ),
                  GestureDetector(
                    onTap: () {
                      Get.back();

                      Get.offAll(() => Otpscreen(
                            token: "",
                            email: emailController.value.text,
                          ));
                    },
                    child: Align(
                      alignment: Alignment.topRight,
                      child: Text(
                        'OK',
                        style: TextStyle(
                            fontSize: 16.px, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ],
              ),
            ));
      }
      // else {
      //   loader.value = false;
      //   CustomSnackBar().apiSnackBar("${response!.data["result"]}",
      //       "${response!.data["desc"]}", SnackPosition.BOTTOM);
      //   // LogUtils.logX("getFamilyFeedApi result: fails");
      //   // return false;
      // }
      // emailController.value.clear();
      // confrimPass.value.clear();
      pass.value.clear();
    } catch (e) {
      loader.value = false;
      log("this is error: $e");
    } finally {
      loader.value = false;
    }
  }

  Future loginApi() async {
    try {
      loader.value = true;
      Map<String, dynamic> payload = {
        "email": emailController.value.text.trim(),
        "password": pass.value.text.trim()
      };
      log("this is payload: $payload");
      var response = await Api_Service().postApi(login_Api, {}, payload);
      log("thsi is response: ${response?.data}");

      if (response != null && response.statusCode == 200) {
        loader.value = false;
        log("this is token: ${response.data["data"]['token']}");
        await LocalStorage().setData("token", response.data["data"]['token']);
        await LocalStorage().setData("user", response.data["data"]['user']);
        Get.offAll(() => BottomNavBar());
        CustomSnackBar().apiSnackBar(
            "Sucess", "${response?.data["message"]}", SnackPosition.BOTTOM);
        // return true;
      } else if (response != null && response.statusCode == 400) {
        loader.value = false;
        log("i am here");
        userId.value = response.data["userId"];
        log("this is userId: ${userId.value}");
        Get.offAll(() => ProfileSetup(
              email: emailController.value.text,
              userId: userId.value,
          isGmailRoute: false,authToken: "",
            ));
        // LogUtils.logX("getFamilyFeedApi result: fails");
        // return false;
      } else {
        loader.value = false;
        userId.value = response!.data["userId"].toString();
        log("this is the user id from else:${userId.value}");
        Get.defaultDialog(
            title: 'Check You email',
            titleStyle: TextStyle(fontSize: 18.px),
            barrierDismissible: false,
            // Prevents dialog from being dismissed by tapping outside
            onWillPop: () async {
              // Prevents the dialog from being dismissed by the back button
              return Future.value(false);
            },
            content: Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: Column(
                children: [
                  Text(
                    'Please check your email ${emailController.value.text} and verify account to continue',
                    style: TextStyle(fontSize: 12.px),
                  ),
                  // Text(
                  //   'Enter this Otp: ${response.data["data"]["userID"]}',
                  //   style: TextStyle(fontSize: 12.px),
                  // ),
                  GestureDetector(
                    onTap: () {
                      // userId.value= response.data["data"]["userID"].toString();
                      Get.back();

                      Get.off(() => Otpscreen(
                            token: userId.value,
                            email: emailController.value.text,
                          ));
                    },
                    child: Align(
                      alignment: Alignment.topRight,
                      child: Text(
                        'OK',
                        style: TextStyle(
                            fontSize: 16.px, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ],
              ),
            ));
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

  Future otpVerificationApi() async {
    try {
      loader.value = true;
      Map<String, dynamic> payload = {
        "otp": otpText.value.text,
        // "email": emailController.value.text
      };
      log("this is payload: $payload");
      var response = await Api_Service().putApi(OtpVerify_Api, {}, payload, {});
      if (response != null && response.statusCode == 200) {
        loader.value = false;
        Get.offAll(() => ProfileSetup(
              email: emailController.value.text,
              userId: userId.value,
          isGmailRoute: false,
          authToken: "",
            ));

        CustomSnackBar().apiSnackBar(
            "Success", "OTP verified successfully!", SnackPosition.BOTTOM);
        // return true;
      } else {
        loader.value = false;
        CustomSnackBar()
            .apiSnackBar("Error", "Enter a valid Otp", SnackPosition.BOTTOM);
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

  Future updateProfileApi(bool isGmailRoute) async {
    try {
      loader.value = true;
      Map<String, dynamic> payload = {
        "userID": userId.value,
        "userName": NameController.value.text.trim(),
        "dob": DOBController.value.text.trim(), //Date Format: DD-MM-YYYY
        "gender": userGender.value
      };
      log("this is payload: $payload");
      var response =
          await Api_Service().putApi(userUpdate_Api, {}, payload, {});
      if (response != null && response.statusCode == 200) {
        loader.value = false;
        // isPasswordField.value = true;
        if(isGmailRoute==true){

          await LocalStorage().setData("token", authToken.value);
          await LocalStorage().setData("user", response.data["data"]);
        }

      isGmailRoute==true?Get.offAll(()=>BottomNavBar()):  Get.offAll(() => Loginwithemail());

        CustomSnackBar().apiSnackBar(
            "Sucess", "${response!.data["message"]}", SnackPosition.BOTTOM);
        // return true;
      } else {
        loader.value = false;
        CustomSnackBar().apiSnackBar("${response!.data["result"]}",
            "${response!.data["desc"]}", SnackPosition.BOTTOM);
        // LogUtils.logX("getFamilyFeedApi result: fails");
        // return false;
      }
      // emailController.value.clear();
      confrimPass.value.clear();
      pass.value.clear();
    } catch (e) {
      loader.value = false;
      log("this is error: $e");
    } finally {
      loader.value = false;
    }
  }

  Future deleteUserApi() async {
    try {
      Map<String, dynamic> payload = {"userID": "66ccb6082fed96fd3ad6c16b"};
      var response = await Api_Service().deleteApi(
        deleteUser_Api,
        {},
        payload,
      );
      if (response != null && response.statusCode == 200) {
        // return true;
      } else {
        CustomSnackBar().apiSnackBar("${response!.data["result"]}",
            "${response.data["desc"]}", SnackPosition.BOTTOM);
        // LogUtils.logX("getFamilyFeedApi result: fails");
        // return false;
      }
      // emailController.value.clear();
      // confrimPass.value.clear();
    } catch (e) {
      log("this is error: $e");
    } finally {}
  }
}
