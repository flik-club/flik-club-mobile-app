// import 'dart:async';
// import 'dart:developer';
//
// import 'package:flutter/services.dart';
// // import 'package:uni_links2/uni_links.dart';
//
// class UniService {
//   static String _code = "";
//
//   static String get code => _code;
//
//   static bool get hasCode => _code.isNotEmpty;
//
//   static void reset() => _code = "";
//
//   static init() async {
//     late StreamSubscription _sub;
//     try {} on PlatformException {
//       log("faield to recieved the code");
//     } on FormatException {
//       log("wrong formate code");
//     }
//
//   //   _sub = linkStream.listen((String? link) {
//   //     // Parse the link and warn the user, if it is not correct
//   //     uniHandler(Uri.parse(link!));
//   //   }, onError: (err) {
//   //     // Handle exception by warning the user their action did not succeed
//   //   });
//   // }
//
//   static uniHandler(Uri uri) {
//     if (uri == null || uri.queryParameters.isEmpty) return;
//     Map<String, String> parms = uri.queryParameters;
//     String recivedCode = parms["code"] ?? "";
//   }
// }
