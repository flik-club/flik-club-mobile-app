import 'dart:developer';

import 'package:flickclub/constants/CustomSnackBar.dart';
import 'package:flickclub/service/ApiService.dart';
import 'package:flickclub/service/EndPoints.dart';
import 'package:flickclub/utils/localStorage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class profileController extends GetxController {
  RxBool toggle = true.obs;
  RxBool loader = false.obs;
  RxBool showPass = true.obs;
  RxString userGender = "MALE".obs;
  RxString userId = "".obs;
  Rx<GlobalKey<FormState>> updateProfileFormKey = GlobalKey<FormState>().obs;

  Rx<TextEditingController> NameController = TextEditingController().obs;
  Rx<TextEditingController> emailController = TextEditingController().obs;
  Rx<TextEditingController> DOBController = TextEditingController().obs;
  Rx<TextEditingController> pass = TextEditingController().obs;
  Rx<TextEditingController> confrimPass = TextEditingController().obs;
  RxList gender = [
    {
      'name': 'Male',
      'image': 'assets/images/male.svg',
      'color': false,
    },
    {
      'name': 'Female',
      'image': 'assets/images/female.svg',
      'color': false,
    },
    {
      'name': 'Other',
      'image': 'assets/images/other.svg',
      'color': true,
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
    // profileDetails();
    // Show the bottom sheet when the controller is initialized
    // bottomSheet();
  }

  profileDetails()async{
    var res = await LocalStorage().getData("user");
    log("this is user: $res");
    userId.value=res["_id"];
    emailController.value.text=res["email"];
    NameController.value.text=res["userName"];
    DOBController.value.text=res["dob"];
    userGender.value=res["gender"];
  }
  Future updateProfileApi() async {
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
        log("this is data: ${response.data["data"]}");
 await LocalStorage().removeData("user");
 await LocalStorage().setData("user", response.data["data"]);

        // log("this is data: ${res}");
       Get.back();
        // profileDetails();
        // isPasswordField.value = true;
        // Get.offAll(() => Loginwithemail());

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
}
