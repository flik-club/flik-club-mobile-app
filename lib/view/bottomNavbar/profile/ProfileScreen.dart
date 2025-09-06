import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flickclub/controller/nfcController.dart';
import 'package:flickclub/service/EndPoints.dart';
import 'package:flickclub/splash/splashScreen.dart';
import 'package:flickclub/utils/localStorage.dart';
import 'package:flickclub/view/registration/loginWithEmail.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../utils/appColors.dart';
import '../../../utils/typograpgy.dart';
import 'Activity.dart';
import 'EidtProfile.dart';
import 'EnterCodeScreen.dart';
import 'Refer bussinessScreen.dart';
import 'SupportScreen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  NfcController _controller = Get.find<NfcController>();
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    clientId: GOOGLE_CLIENT_ID, // From Google Cloud OAuth 2.0 credentials
    scopes: ['email', 'openid'],
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Color(0xffE9E9E9),
      body: Obx(() => _controller.loader.value == true
          ? Center(
              child: CircularProgressIndicator(
                color: AppColors().button_color,
              ), // Shows the loading spinner
            )
          : Padding(
              padding: EdgeInsets.symmetric(vertical: 1.h, horizontal: 3.w),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 5.h,
                    ),
                    Text(
                      'Profile',
                      style: Typogaphy.Regular.copyWith(
                          fontSize: 18.px, color: AppColors().black),
                    ),
                    Container(
                      // height: 12.h,
                      padding: EdgeInsets.symmetric(vertical: 2.h),
                      decoration: BoxDecoration(
                          color: AppColors().black,
                          borderRadius: BorderRadius.circular(10)),
                      child: ListTile(
                        leading: Image.asset('assets/images/Ellipse 3.png'),
                        title: Text(
                          'Profile',
                          style: Typogaphy.Regular.copyWith(
                              fontSize: 18.px, color: AppColors().white),
                        ),
                        subtitle: Text(
                          '${_controller.userEmail.value}',
                          style: Typogaphy.Regular.copyWith(
                              fontSize: 12.px, color: AppColors().white),
                        ),
                        trailing: SvgPicture.asset(
                          'assets/images/notePad.svg',
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 4.h,
                    ),
                    Text(
                      'Need help?',
                      style: Typogaphy.Regular.copyWith(
                          fontSize: 18.px, color: AppColors().black),
                    ),
                    Container(
                      margin: EdgeInsets.only(top: 1.h, bottom: 4.h),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: AppColors().white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            // Shadow color with opacity
                            offset: Offset(0, 2),
                            // Shadow position
                            blurRadius: 8,
                            // Shadow blur radius
                            spreadRadius: 1, // Shadow spread radius
                          ),
                        ],
                      ),
                      child: ListTile(
                        onTap: () {
                          Get.to(() => SupportScreen());
                        },
                        leading: SvgPicture.asset('assets/images/chats.svg'),
                        title: Text(
                          'Chat with our support team',
                          style: Typogaphy.Regular.copyWith(
                              fontSize: 14.px, color: AppColors().black),
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios,
                        ),
                        // contentPadding: EdgeInsets.all(0),
                      ),
                    ),
                    Text(
                      'My account',
                      style: Typogaphy.Regular.copyWith(
                          fontSize: 18.px, color: AppColors().black),
                    ),
                    Container(
                      // height: 200,
                      margin: EdgeInsets.only(top: 1.h, bottom: 4.h),
                      padding:
                          EdgeInsets.symmetric(vertical: 1.h, horizontal: 3.w),
                      decoration: BoxDecoration(
                          color: AppColors().white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              // Shadow color with opacity
                              offset: Offset(0, 2),
                              // Shadow position
                              blurRadius: 8,
                              // Shadow blur radius
                              spreadRadius: 1, // Shadow spread radius
                            ),
                          ],
                          borderRadius: BorderRadius.circular(10)),
                      child: Column(
                        children: [
                          ListTile(
                            onTap: () {
                              _controller.userId.value == ""
                                  ?loginSnack():   Get.to(() => ActivityScreen());
                            },
                            leading:
                            SvgPicture.asset('assets/images/clock.svg'),
                            title: Text(
                              'Activity Tracker',
                              style: Typogaphy.Regular.copyWith(
                                  fontSize: 14.px, color: AppColors().black),
                            ),
                            trailing: Icon(
                              Icons.arrow_forward_ios,
                            ),
                            contentPadding: EdgeInsets.all(0),
                          ), Divider(),
                          ListTile(
                            onTap: () {
                              _controller.userId.value == ""
                                  ?loginSnack():    Get.to(() => EditProfile());
                            },
                            leading:
                                SvgPicture.asset('assets/images/Profile.svg'),
                            title: Text(
                              'Profile',
                              style: Typogaphy.Regular.copyWith(
                                  fontSize: 14.px, color: AppColors().black),
                            ),
                            trailing: Icon(
                              Icons.arrow_forward_ios,
                            ),
                            contentPadding: EdgeInsets.all(0),
                          ),
                          _controller.userId.value == ""
                              ? SizedBox()
                              : Divider(),
                          _controller.userId.value == ""
                              ? SizedBox()
                              : ListTile(
                            onTap: () async {
                              var user =
                              await LocalStorage().getData("user");
                              log("this is user: ${user["_id"]}");
                              Get.defaultDialog(
                                title:
                                "Are you sure you want to delete account?",
                                titleStyle: Typogaphy.Regular.copyWith(
                                    overflow: TextOverflow.clip,
                                    fontSize: 18.px,
                                    color: AppColors().black),
                                middleText: "",
                                cancel: GestureDetector(
                                  onTap: () {
                                    Get.back();
                                  },
                                  child: Container(
                                    alignment: Alignment.center,
                                    margin: EdgeInsets.only(right: 2.w),
                                    height: 4.h,
                                    width: 20.w,
                                    decoration: BoxDecoration(
                                        color: AppColors()
                                            .grey_card_color
                                            .withOpacity(0.3),
                                        borderRadius:
                                        BorderRadius.circular(10)),
                                    child: Text(
                                      "Cancel",
                                      style: Typogaphy.Regular.copyWith(
                                          fontSize: 18.px,
                                          color: AppColors().black),
                                    ),
                                  ),
                                ),
                                confirm: GestureDetector(
                                  onTap: () {
                                    _controller.deleteUser(
                                        user["_id"].toString());
                                  },
                                  child: Container(
                                    margin: EdgeInsets.only(left: 2.w),
                                    alignment: Alignment.center,
                                    // margin: EdgeInsets.only(right: 10.w),
                                    height: 4.h,
                                    width: 20.w,
                                    decoration: BoxDecoration(
                                        color: AppColors().button_color,
                                        borderRadius:
                                        BorderRadius.circular(10)),
                                    child: Text(
                                      "Yes",
                                      style: Typogaphy.Regular.copyWith(
                                          fontSize: 18.px,
                                          color: AppColors().white),
                                    ),
                                  ),
                                ),
                              );
                            },
                            leading: SvgPicture.asset(
                                'assets/images/delete.svg'),
                            title: Text(
                              'Delete account',
                              style: Typogaphy.Regular.copyWith(
                                  fontSize: 14.px,
                                  color: AppColors().black),
                            ),
                            trailing: Icon(
                              Icons.arrow_forward_ios,
                            ),
                            contentPadding: EdgeInsets.all(0),
                          ),
                          // Divider(),
                          // ListTile(
                          //   onTap: () {
                          //     _controller.userId.value == ""
                          //         ?loginSnack():    Get.to(() => EnterCodeScreen());
                          //   },
                          //   leading:
                          //       SvgPicture.asset('assets/images/addSqure.svg'),
                          //   title: Text(
                          //     'Enter a code',
                          //     style: Typogaphy.Regular.copyWith(
                          //         fontSize: 14.px, color: AppColors().black),
                          //   ),
                          //   trailing: Icon(
                          //     Icons.arrow_forward_ios,
                          //   ),
                          //   contentPadding: EdgeInsets.all(0),
                          // ),
                        ],
                      ),
                    ),

                    Text(
                      'Bussiness',
                      style: Typogaphy.Regular.copyWith(
                          fontSize: 18.px, color: AppColors().black),
                    ),
                    Container(
                      // height: 200,
                      margin: EdgeInsets.only(top: 1.h, bottom: 3.h),
                      padding:
                          EdgeInsets.symmetric(vertical: 1.h, horizontal: 3.w),
                      decoration: BoxDecoration(
                          color: AppColors().white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              // Shadow color with opacity
                              offset: Offset(0, 2),
                              // Shadow position
                              blurRadius: 8,
                              // Shadow blur radius
                              spreadRadius: 1, // Shadow spread radius
                            ),
                          ],
                          borderRadius: BorderRadius.circular(10)),
                      child: Column(
                        children: [
                          // ListTile(
                          //   leading:
                          //       SvgPicture.asset('assets/images/Favourit.svg'),
                          //   title: Text(
                          //     'Do you like the app',
                          //     style: Typogaphy.Regular.copyWith(
                          //         fontSize: 14.px, color: AppColors().black),
                          //   ),
                          //   trailing: Icon(
                          //     Icons.arrow_forward_ios,
                          //   ),
                          //   contentPadding: EdgeInsets.all(0),
                          // ),
                          // Divider(),
                          ListTile(
                            onTap: () {
                              Get.to(() => ReferBussinessScreen());
                            },
                            leading: SvgPicture.asset(
                                'assets/images/shareSqure.svg'),
                            title: Text(
                              'Refer a bussiness',
                              style: Typogaphy.Regular.copyWith(
                                  fontSize: 14.px, color: AppColors().black),
                            ),
                            trailing: Icon(
                              Icons.arrow_forward_ios,
                            ),
                            contentPadding: EdgeInsets.all(0),
                          ),
                          Divider(),
                          ListTile(
                            leading:
                                SvgPicture.asset('assets/images/notePad1.svg'),
                            title: Text(
                              'Sigup as a bussiness',
                              style: Typogaphy.Regular.copyWith(
                                  fontSize: 14.px, color: AppColors().black),
                            ),
                            trailing: Icon(
                              Icons.arrow_forward_ios,
                            ),
                            contentPadding: EdgeInsets.all(0),
                          ),
                        ],
                      ),
                    ),
                    // Text(
                    //   'Boring Stuff',
                    //   style: Typogaphy.Regular.copyWith(
                    //       fontSize: 18.px, color: AppColors().black),
                    // ),
                    Container(
                      // height: 200,
                      margin: EdgeInsets.only(top: 1.h, bottom: 6.h),
                      padding:
                          EdgeInsets.symmetric(vertical: 1.h, horizontal: 3.w),
                      decoration: BoxDecoration(
                          color: AppColors().white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              // Shadow color with opacity
                              offset: Offset(0, 2),
                              // Shadow position
                              blurRadius: 8,
                              // Shadow blur radius
                              spreadRadius: 1, // Shadow spread radius
                            ),
                          ],
                          borderRadius: BorderRadius.circular(10)),
                      child: Column(
                        children: [
                          ListTile(
                            leading:
                                SvgPicture.asset('assets/images/prtection.svg'),
                            title: Text(
                              'Privacy Policy',
                              style: Typogaphy.Regular.copyWith(
                                  fontSize: 14.px, color: AppColors().black),
                            ),
                            trailing: Icon(
                              Icons.arrow_forward_ios,
                            ),
                            contentPadding: EdgeInsets.all(0),
                          ),

                          Divider(),
                          ListTile(
                            onTap: () {
                              _controller.userId.value == ""
                                  ? Get.offAll(() => Loginwithemail())
                                  : Get.defaultDialog(
                                      title:
                                          "  Are you sure you want to Log out ? ",
                                      titleStyle: Typogaphy.Regular.copyWith(
                                          overflow: TextOverflow.clip,
                                          fontSize: 18.px,
                                          color: AppColors().black),
                                      middleText: "",
                                      cancel: GestureDetector(
                                        onTap: () {
                                          Get.back();
                                        },
                                        child: Container(
                                          alignment: Alignment.center,
                                          margin: EdgeInsets.only(right: 2.w),
                                          height: 4.h,
                                          width: 20.w,
                                          decoration: BoxDecoration(
                                              color: AppColors()
                                                  .grey_card_color
                                                  .withOpacity(0.3),
                                              borderRadius:
                                                  BorderRadius.circular(10)),
                                          child: Text(
                                            "Cancel",
                                            style: Typogaphy.Regular.copyWith(
                                                fontSize: 18.px,
                                                color: AppColors().black),
                                          ),
                                        ),
                                      ),
                                      confirm: GestureDetector(
                                        onTap: () {
                                          LocalStorage()
                                              .eraseData()
                                              .whenComplete(() {
                                            _signOut();
                                            Get.offAll(() => Splashscreen());
                                          });
                                        },
                                        child: Container(
                                          margin: EdgeInsets.only(left: 2.w),
                                          alignment: Alignment.center,
                                          // margin: EdgeInsets.only(right: 10.w),
                                          height: 4.h,
                                          width: 20.w,
                                          decoration: BoxDecoration(
                                              color: AppColors().button_color,
                                              borderRadius:
                                                  BorderRadius.circular(10)),
                                          child: Text(
                                            "Yes",
                                            style: Typogaphy.Regular.copyWith(
                                                fontSize: 18.px,
                                                color: AppColors().white),
                                          ),
                                        ),
                                      ),
                                    );
                            },
                            leading:
                                SvgPicture.asset('assets/images/logout.svg'),
                            title: Text(
                              _controller.userId.value == ""
                                  ? "Login"
                                  : 'Logout',
                              style: Typogaphy.Regular.copyWith(
                                  fontSize: 14.px, color: AppColors().black),
                            ),
                            trailing: Icon(
                              Icons.arrow_forward_ios,
                            ),
                            contentPadding: EdgeInsets.all(0),
                          ),
                        ],
                      ),
                    ),
                    Center(
                      child: Text(
                        'FlikClub-Loyalty + Reward',
                        style: Typogaphy.Regular.copyWith(
                            fontSize: 18.px, color: AppColors().black),
                      ),
                    ),
                    Center(
                      child: Text(
                        'V1.1.10',
                        style: Typogaphy.Regular.copyWith(
                            fontSize: 14.px, color: AppColors().black),
                      ),
                    ),
                    SizedBox(
                      height: 5.h,
                    )
                  ],
                ),
              ),
            )),
    );
  }

  Future<void> _signOut() async {
    try {
      // Attempt to sign out the user
      await _googleSignIn.signOut();
      print("User signed out successfully.");
      _controller.userId.value = "";
      _controller.userEmail.value="";
    } catch (error) {
      print("Error during Google Sign-Out: $error");
    }
  }
  loginSnack(){
    Get.defaultDialog(
      title:
      "  Please login your account ? ",
      titleStyle: Typogaphy.Regular.copyWith(
          overflow: TextOverflow.clip,
          fontSize: 18.px,
          color: AppColors().black),
      middleText: "",
      cancel: GestureDetector(
        onTap: () {
          Get.back();
        },
        child: Container(
          alignment: Alignment.center,
          margin: EdgeInsets.only(right: 2.w),
          height: 4.h,
          width: 20.w,
          decoration: BoxDecoration(
              color: AppColors()
                  .grey_card_color
                  .withOpacity(0.3),
              borderRadius:
              BorderRadius.circular(10)),
          child: Text(
            "Cancel",
            style: Typogaphy.Regular.copyWith(
                fontSize: 18.px,
                color: AppColors().black),
          ),
        ),
      ),
      confirm: GestureDetector(
        onTap: () {

          // LocalStorage()
          //     .eraseData()
          //     .whenComplete(() {
          //   Get.offAll(() => Splashscreen());
          // });
        },
        child: Container(
          margin: EdgeInsets.only(left: 2.w),
          alignment: Alignment.center,
          // margin: EdgeInsets.only(right: 10.w),
          height: 4.h,
          width: 20.w,
          decoration: BoxDecoration(
              color: AppColors().button_color,
              borderRadius:
              BorderRadius.circular(10)),
          child: Text(
            "Yes",
            style: Typogaphy.Regular.copyWith(
                fontSize: 18.px,
                color: AppColors().white),
          ),
        ),
      ),
    );
  }
}
