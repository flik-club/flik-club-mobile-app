import 'dart:developer';

import 'package:flickclub/constants/CustomSnackBar.dart';
import 'package:flickclub/model/MarketShopModel.dart';
import 'package:flickclub/service/ApiService.dart';
import 'package:flickclub/service/EndPoints.dart';
import 'package:flickclub/utils/localStorage.dart';
import 'package:flickclub/view/bottomNavbar/bottomBar.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class HomeController extends GetxController{

  RxBool loader=false.obs;
  MarketShopsModel marketModel=MarketShopsModel();

  Future getMarket() async {
    try {
      loader.value = true;
   var token =  LocalStorage().getData("token");
      var response = await Api_Service().getApi(getShops_Api, {"Authorization":"Bearer $token"}, );
      log("thsi is response: ${response?.data}");

      if (response != null && response.statusCode == 200) {
        loader.value=false;
        log("this is token: ${response.data["data"]['token']}");

        // Get.to(() => BottomNavBar());
        // CustomSnackBar().apiSnackBar(
        //     "Sucess", "${response?.data["message"]}", SnackPosition.BOTTOM);
        // return true;
      } else {
        loader.value=false;
        // CustomSnackBar().apiSnackBar("${response?.data["result"]}",
        //     "${response?.data["desc"]}", SnackPosition.BOTTOM);
        // LogUtils.logX("getFamilyFeedApi result: fails");
        // return false;
      }
      // emailController.value.clear();
      // confrimPass.value.clear();
    } catch (e) {
      loader.value=false;
      log("this is error: $e");
    } finally {
      loader.value=false;}
  }
}