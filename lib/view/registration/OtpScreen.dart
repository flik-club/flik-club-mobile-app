import 'dart:developer';

import 'package:flickclub/utils/typograpgy.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../controller/DeepLinkController.dart';
import '../../controller/registrationController.dart';
import '../../utils/appColors.dart';

class Otpscreen extends StatefulWidget {
  final String token;
  final String email;

  Otpscreen({super.key, required this.token, required this.email});

  @override
  State<Otpscreen> createState() => _OtpscreenState();
}

class _OtpscreenState extends State<Otpscreen> {
  RegistrationController _controller = Get.put(RegistrationController());

  @override
  void initState() {
    // TODO: implement initState
    setState(() {
      _controller.userId.value = widget.token.toString();
      _controller.emailController.value.text = widget.email.toString();
      log("this is userId: ${ _controller.userId.value}");
    });
    super.initState();
  }

  // final deepLinkService = Get.find<DeepLinkService>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffE9E9E9),
      // appBar: AppBar(
      //   backgroundColor: Color(0xffE9E9E9),
      //   leading: GestureDetector(
      //       onTap: () {
      //         Get.back();
      //       },
      //       child: Container(
      //         alignment: Alignment.center,
      //         margin: EdgeInsets.only(left: 5.w),
      //         // height: 0.5.h,
      //         // width: 1,
      //         decoration: BoxDecoration(
      //           shape: BoxShape.circle,
      //           color: AppColors().black,
      //           // image: DecorationImage(fit: BoxFit.cover,
      //           //     image: AssetImage('assets/images/Go Back.png')),
      //         ),
      //         child: Icon(
      //           Icons.arrow_back,
      //           color: AppColors().white,
      //         ),
      //       )),
      // ),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 4.w),
        child: Obx(() =>
        _controller.loader.value == true
            ? Center(
          child: CircularProgressIndicator(
            color: AppColors().button_color,
          ), // Shows the loading spinner
        )
            : Form(
          key: _controller.otpFormKey.value,
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 4.h,
                ),
                Center(
                    child: Image.asset(
                      'assets/images/Flik-club logo colored-02.png',
                      height: 12.h,
                    )),
                SizedBox(
                  height: 7.h,
                ),
                Center(
                  child: Text(
                    "Check email for the OTP",
                    style: Typogaphy.SemiBold.copyWith(
                        fontSize: 19.px,
                        overflow: TextOverflow.clip,
                        color: AppColors().green_text_color),
                  ),
                ),
                SizedBox(
                  height: 3.h,
                ),
                Text(
                  'Enter OTP code',
                  style: TextStyle(fontSize: 16.px),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 2.w),
                  margin: EdgeInsets.symmetric(vertical: 1.h),
                  decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          // Shadow color with opacity
                          spreadRadius: 1,
                          // How much the shadow spreads
                          blurRadius: 5,
                          // How blurred the shadow is
                          offset:
                          Offset(0, 4), // Offset of the shadow (x, y)
                        ),
                      ],
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(6)),
                  child: TextFormField(
                    keyboardType: TextInputType.number,
                    controller: _controller.otpText.value,
                    // maxLength: 5, // Optional: Restricts the field to 5 characters
                    onChanged: (value) {
                      if (value.length > 6) {
                        _controller.otpText.value.text =
                            value.substring(0, 6);
                        // _controller.selection = TextSelection.fromPosition(
                        //   TextPosition(offset: _controller.otpText.value.text.length),
                        // );
                      }
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a number';
                      }
                      final numberRegex = RegExp(
                          r'^\d{6}$'); // Regex for exactly 5 digits
                      if (!numberRegex.hasMatch(value)) {
                        return 'Please enter a valid 6-digit number';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                        enabledBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        // Remove the border when the field is not focused
                        focusedBorder: InputBorder.none,
                        hintText: '12345',
                        hintStyle:
                        TextStyle(color: Colors.grey, fontSize: 14.px)
                      // Optional: Customize the border when the field is disabled
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    if (_controller.otpFormKey.value.currentState!
                        .validate()) {
                      _controller.otpVerificationApi();
                      // Get.to(()=>EmailPassword());
                    }
                    // log("thius is email: ${_controller.emailController.value
                    //     .text} user id: ${_controller.userId.value}");
                  },
                  child: Container(
                    height: 6.h,
                    alignment: Alignment.center,
                    margin: EdgeInsets.only(top: 7.h, bottom: 2.h),
                    decoration: BoxDecoration(
                        color: AppColors().button_color,
                        borderRadius: BorderRadius.circular(10)),
                    child: Text(
                      'Submit',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        )),
      ),
    );
  }
}
