import 'dart:developer';

import 'package:flickclub/service/ApiService.dart';
import 'package:flickclub/service/EndPoints.dart';
import 'package:flickclub/utils/localStorage.dart';
import 'package:get/get.dart';

class NotificationController extends GetxController {
  RxBool loader = false.obs;
  RxList notificationList = [].obs;

  Future getNotification() async {
    try {
      loader.value = true;
      var token = await LocalStorage().getData("token");
      log("this is token: $token");
      var response = await Api_Service().getApi(
        getNotification_Api,
        {"Authorization": "Bearer $token"},
      );
      // log("thsi is response: ${response?.data}");

      if (response != null && response.statusCode == 200) {
        loader.value = false;
        notificationList.value = response.data["notifications"];
        log("this si notification List: ${notificationList.value}");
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
}
