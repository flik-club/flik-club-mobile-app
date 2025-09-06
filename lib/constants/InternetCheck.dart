
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InternetCheck {
  static Future<bool> isInternetAvailable() async {
    var connectivityResult = await (Connectivity().checkConnectivity());
    return connectivityResult != ConnectivityResult.none;
  }

  static void showNoInternetBottomSheet() {
    Get.defaultDialog(

        content:  Column(children: [


          Text(
            'No Internet Connection!',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            'Please check your internet connection and try again.',
            textAlign: TextAlign.center,
          ),
        ],));
    // showModalBottomSheet(
    //   context: context,
    //   builder: (BuildContext context) {
    //     return Container(
    //       padding: EdgeInsets.all(16),
    //       child: const Column(
    //         mainAxisSize: MainAxisSize.min,
    //         crossAxisAlignment: CrossAxisAlignment.center,
    //         children: [
    //           Text(
    //             'No Internet Connection!',
    //             style: TextStyle(
    //               fontSize: 18,
    //               fontWeight: FontWeight.bold,
    //             ),
    //           ),
    //           SizedBox(height: 8),
    //           Text(
    //             'Please check your internet connection and try again.',
    //             textAlign: TextAlign.center,
    //           ),
    //         ],
    //       ),
    //     );
    //   },
    // );
  }
}