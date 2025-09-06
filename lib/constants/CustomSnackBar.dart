import 'package:get/get.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';

class CustomSnackBar{

  apiSnackBar(String title,String message,SnackPosition position){
    // Get.showSnackbar();
    Get.snackbar(title,message,snackPosition:  position );
  }

}