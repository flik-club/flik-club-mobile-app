import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flickclub/constants/PermissionManger.dart';
import 'package:flickclub/controller/registrationController.dart';
import 'package:flickclub/service/EndPoints.dart';
import 'package:flickclub/service/StripeService.dart';
import 'package:flickclub/utils/appColors.dart';
import 'package:flickclub/utils/typograpgy.dart';
import 'package:flickclub/view/bottomNavbar/Search/MapScreen.dart';
import 'package:flickclub/view/bottomNavbar/bottomBar.dart';
import 'package:flickclub/view/registration/SimpleLogin.dart';
import 'package:flickclub/view/registration/profileSetup.dart';
import 'package:flutter/material.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import 'loginWithEmail.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  RegistrationController _controller = Get.put(RegistrationController());

  // Position? _currentPosition;
  // String _locationMessage = "Your location will appear here";
  ValueNotifier userCredential = ValueNotifier('');
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    clientId: GOOGLE_CLIENT_ID, // From Google Cloud OAuth 2.0 credentials
    scopes: ['email', 'openid'],
  );

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        bool isPermissionLocationGranted =
            await PermissionManager.checkPermission(Permission.location);

        print(
            "TPXTPXTPX   _getPermissions:  isPermissionLocationGranted : $isPermissionLocationGranted ");
        // _getCurrentLocation();
        List<Permission> permissionsToRequest = [];
        if (!isPermissionLocationGranted) {
          permissionsToRequest.add(Permission.location);
        } else {}

        await PermissionManager.askForMultiPermissions(permissionsToRequest);
        isPermissionLocationGranted =
            await PermissionManager.checkPermission(Permission.location);
        print("  isPermissionLocationGranted : $isPermissionLocationGranted ");

        bottomSheet();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
          alignment: Alignment.topCenter,
          margin: EdgeInsets.only(top: 4.h),
          decoration: BoxDecoration(color: Colors.white),
          child: Image.asset(height: 35.h, 'assets/images/black gif.gif')),
    );
  }

  bottomSheet() {
    Get.bottomSheet(
      WillPopScope(
        onWillPop: () async {
          // Perform any action here before the bottom sheet is dismissed
          // For example, show a confirmation dialog or prevent dismissal
          // bool shouldPop = await _showConfirmationDialog(context);

          log("user is poping");
          Get.back();
          Get.back();
          Get.back();

          return true;
        },
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          width: double.infinity,
          height: 50.h,
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30), topRight: Radius.circular(30))),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(vertical: 1.h),
                child: Text(
                  'Sign up to collect more stamps!',
                  style: Typogaphy.Regular.copyWith(
                      fontSize: 16.px,
                      overflow: TextOverflow.clip,
                      color: AppColors().black),
                ),
              ),
              SizedBox(
                height: 3.h,
              ),
              GestureDetector(
                onTap: () {
                  _signIn();
                  // Get.to(()=>BottomNavBar());
                },
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 10.w),
                  padding: EdgeInsets.symmetric(horizontal: 6.w,vertical: 1.2.h),
                  // height: 6.h,
                  decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(10)),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        'assets/images/google..svg',
                        // height: 3.h,
                      ),
                      // Image.asset('assets/images/g.png'),
                      SizedBox(
                        width: 4.w,
                      ),
                      Text(
                        'Continue with Google',
                        style: TextStyle(color: Colors.grey),
                      ),
                      // SvgPicture.asset(
                      //   'assets/images/image 1.svg',
                      //   // Set the desired width
                      // ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 2.h,
              ),
              GestureDetector(
                onTap: () async {
                  // StripeService.instance.makePayment();
                  // userCredential.value = await signInWithGoogle();
                  // if (userCredential.value != null)
                  //   print("google Social:  ${userCredential.value.user!.email}");
                },
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 10.w),
                  padding: EdgeInsets.symmetric(horizontal: 6.w,vertical: 1.2.h),
                  // height: 6.h,
                  decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(10)),
                  child: Row(
                    children: [
                      SvgPicture.asset('assets/images/fb icon.svg'),
                      SizedBox(
                        width: 4.w,
                      ),
                      Text(
                        'Continue with Facebook',
                        style: TextStyle(color: Colors.grey),
                      ),
                      // SvgPicture.asset(
                      //   'assets/images/image 1.svg',
                      //   // Set the desired width
                      // ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 2.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Row(
                  children: [
                    Container(
                      height: 1,
                      width: 32.w,
                      decoration: BoxDecoration(color: Colors.grey),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 3.w),
                      child: Text(
                        'or',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                    Container(
                      height: 1,
                      width: 32.w,
                      decoration: BoxDecoration(color: Colors.grey),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () {
                  Get.to(() => Loginwithemail());
                },
                child: Container(
                  alignment: Alignment.center,
                  margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 2.h),
                  padding: EdgeInsets.symmetric(horizontal: 2.w,vertical: 1.4.h),
                  // height: 6.h,
                  decoration: BoxDecoration(
                      color: Color(0xffE9E9E9),
                      borderRadius: BorderRadius.circular(10)),
                  child: Text(
                    'Continue with Email',
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ),
              // SizedBox(height: 2.h,),
              GestureDetector(
                onTap: () {
                  Get.offAll(() => BottomNavBar());
                  // Get.to(()=>MapScreen());
                },
                child: Text(
                  'Skip for Now',
                  style: TextStyle(
                      decoration: TextDecoration.underline,
                      color: Colors.black),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 1.h),
                child: Text(
                  'By creating an account, you are agreeing to the terms of our',
                  style: TextStyle(color: Colors.grey, fontSize: 10.px),
                ),
              ),
              Text(
                'privacy policy',
                style: TextStyle(
                    decoration: TextDecoration.underline,
                    color: Colors.grey,
                    fontSize: 10.px),
              ),
            ],
          ),
        ),
      ),
      isDismissible: false, // Disable dismissing
      enableDrag: false, // Disable drag-to-dismiss
    );
  }

  Future<dynamic> signInWithGoogle() async {
    print('google Social:  started ');
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

      final GoogleSignInAuthentication? googleAuth =
          await googleUser?.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth?.accessToken,
        idToken: googleAuth?.idToken,
      );

      var returnIi =
          await FirebaseAuth.instance.signInWithCredential(credential);
      print(
          'google Social:   displayName  : ${returnIi.user?.displayName.toString()}');
      print('google Social:   email  : ${returnIi.user?.email.toString()}');
      print(
          'google Social:   emailVerified  : ${returnIi.user?.emailVerified.toString()}');
      print(
          'google Social:   phoneNumber  : ${returnIi.user?.phoneNumber.toString()}');
      return returnIi;
    } on Exception catch (e) {
      print('google Social:   exception->$e');
    }
  }

  Future<void> _signIn() async {
    try {
      // Attempt to sign in the user
      GoogleSignInAccount? account = await _googleSignIn.signIn();

      // Check if the account is not null
      if (account != null) {
        // Retrieve the authentication details
        GoogleSignInAuthentication authentication =
            await account.authentication;
        // Access token
        String? accessToken = authentication.accessToken;
        String? idToken = authentication.idToken;

        print("Access Token: $accessToken");

        print("ID Token: $idToken");
        if (idToken != null) {
          _controller.googleLogin(idToken);
        }
      }
    } catch (error) {
      print("Error during Google Sign-In: $error");
    }
  }



  signInWithFb() async {
    final LoginResult result = await FacebookAuth.instance
        .login(permissions: ['public_profile', 'email']);
    if (result.status == LoginStatus.success) {
      // you are logged
      final AccessToken accessToken = result.accessToken!;

      print("accessToken  $accessToken");
    } else {
      print("accessToken status: ${result.status}");
      print("accessToken message:  ${result.message}");
    }
  }

  signOutFromFb() async {
    await FacebookAuth.instance.logOut();
  }

  Future<void> _handlePayment() async {
    try {
      // Create a payment method
      final paymentMethod = await Stripe.instance.createPaymentMethod(
        params: PaymentMethodParams.card(
          // card: _cardDetails, // Pass the card details

          paymentMethodData: PaymentMethodData(
              billingDetails: BillingDetails(
            email: 'email@example.com', // Optional
            phone: '+48888000888', // Optional
            address: Address(
              city: 'London',
              // Optional
              country: 'GB',
              // Optional
              line1: '221B Baker Street',
              // Optional
              postalCode: 'NW1 6XE',
              // Optional
              state: 'London',
              line2: 'dfgdsagf', // Optional
            ),
          )),
        ),
      );

      // Log the payment method ID and other details
      print('Payment Method Created: ${paymentMethod.id}');
      print('Payment Method Details: $paymentMethod');
      // Now send the paymentMethod.id to your server for further processing
    } catch (e) {
      print('Error: $e');
    }
  }

// Future<void> _getCurrentLocation() async {
//   try {
//     log("ye function chal rha ha");
//     // Check permissions
//     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     LocationPermission permission = await Geolocator.checkPermission();
//
//     if (!serviceEnabled) {
//       setState(() {
//         _locationMessage = "Location services are disabled.";
//       });
//       return;
//     }
//
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission != LocationPermission.whileInUse && permission != LocationPermission.always) {
//         setState(() {
//           _locationMessage = "Location permissions are denied.";
//         });
//         return;
//       }
//     }
//
//     // Get current position
//     Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
//     setState(() {
//       _currentPosition = position;
//       _locationMessage = "Latitude: ${position.latitude}, Longitude: ${position.longitude}";
//     });
//   } catch (e) {
//     setState(() {
//       _locationMessage = "Error occurred while fetching location.";
//     });
//   }
// }
}
