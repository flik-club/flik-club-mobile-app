import 'dart:async';
import 'dart:developer';

import 'package:flickclub/utils/localStorage.dart';
import 'package:flickclub/view/bottomNavbar/bottomBar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../view/registration/loginScreen.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  StreamSubscription? _sub;

  @override
  void initState() {
    // TODO: implement initState
    setState(() {
      getToken();
      // _initUniLinks();
    });
    super.initState();
  }

  getToken() async {
    var res = await LocalStorage().getData("token");
    log("this is toker: $res");
    Timer(
      Duration(seconds: 3),
      () {
        // Navigator.of(context).pushReplacement(
        //   MaterialPageRoute(builder: (context) => LoginScreen()),
        // );
        res != null && res!=""
            ? Get.offAll(() => BottomNavBar())
            : Get.offAll(() => Loginscreen());
      },
    );
  }

  // Future<void> _initUniLinks() async {
  //   // For app launch via deep link
  //   try {
  //     final initialLink = await getInitialLink();
  //     _handleDeepLink(initialLink);
  //   } catch (e) {
  //     print('Failed to get initial link: $e');
  //   }
  //
  //   // For app running in the background
  //   _sub = linkStream.listen((String? link) {
  //     _handleDeepLink(link);
  //   }, onError: (err) {
  //     print('Error occurred: $err');
  //   });
  // }

  void _handleDeepLink(String? link) {
    if (link != null) {
      final uri = Uri.parse(link);
      // Handle the deep link here
      print('Deep link received: $uri');
      // Navigate or handle link based on URI
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(color: Colors.white),
          child: Image.asset('assets/images/logo flik.gif')),
    );
  }
}
