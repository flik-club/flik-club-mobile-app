
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../controller/registrationController.dart';
import '../../utils/appColors.dart';
import '../bottomNavbar/bottomBar.dart';

class EmailPassword extends StatefulWidget {
  const EmailPassword({super.key});

  @override
  State<EmailPassword> createState() => _EmailPasswordState();
}

class _EmailPasswordState extends State<EmailPassword> {
  RegistrationController _controller = Get.find<RegistrationController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffE9E9E9),
      appBar: AppBar(
        backgroundColor: Color(0xffE9E9E9),
        leading: GestureDetector(
            onTap: () {
              Get.back();
            },
            child: Container(
              alignment: Alignment.center,
              margin: EdgeInsets.only(left: 5.w),
              // height: 0.5.h,
              // width: 1,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors().black,
                // image: DecorationImage(fit: BoxFit.cover,
                //     image: AssetImage('assets/images/Go Back.png')),
              ),
              child: Icon(
                Icons.arrow_back,
                color: AppColors().white,
              ),
            )),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 4.w),
        child: Obx(()=> _controller.loader.value==true? Center(
          child: CircularProgressIndicator(
            color: AppColors().button_color,
          ), // Shows the loading spinner
        ): SingleChildScrollView(
          child: Form(
            key: _controller.passwordFormKey.value,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                    child: Image.asset(
                      'assets/images/Flik-club logo colored-02.png',
                      height: 9.h,
                    )),
                SizedBox(
                  height: 5.h,
                ),
                Text(
                  'Email Address',
                  style: TextStyle(fontSize: 16.px),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 2.w),
                  margin: EdgeInsets.symmetric(vertical: 1.h),
                  decoration: BoxDecoration(boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      // Shadow color with opacity
                      spreadRadius: 1,
                      // How much the shadow spreads
                      blurRadius: 5,
                      // How blurred the shadow is
                      offset: Offset(0, 4), // Offset of the shadow (x, y)
                    ),
                  ], color: Colors.white, borderRadius: BorderRadius.circular(6)),
                  child: TextFormField(
                    controller: _controller.emailController.value,
                    // readOnly: har,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter an email';
                      }
                      final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
                      if (!emailRegex.hasMatch(value)) {
                        return 'Please enter a valid email';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                        enabledBorder: InputBorder.none,
                        // Remove the border when the field is not focused
                        focusedBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        hintText: 'example@gmail.com',
                        hintStyle: TextStyle(color: Colors.grey, fontSize: 14.px)
                      // Optional: Customize the border when the field is disabled
                    ),
                  ),
                ),
                SizedBox(
                  height: 4.h,
                ),
                Text(
                  'Enter Password',
                  style: TextStyle(fontSize: 16.px),
                ),
                Obx(() => Container(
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
                          offset: Offset(0, 4), // Offset of the shadow (x, y)
                        ),
                      ],
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(6)),
                  child: TextFormField(
                    obscureText: _controller.showPass.value,
                    controller: _controller.pass.value,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a password';
                      }
                      // Regular expression for password validation
                      final passwordRegex = RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$');
                      if (!passwordRegex.hasMatch(value)) {
                        return 'Enter a strong password';
                      }
                      return null;
                    },

                    decoration: InputDecoration(
                        suffixIcon: IconButton(
                          icon: Icon(
                            _controller.showPass.value
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: _controller.showPass.value
                                ? Colors.grey
                                : Colors.black,
                          ),
                          onPressed: () {
                            // setState(() {
                            _controller.showPass.value = !_controller
                                .showPass.value; // Toggle visibility
                            // });
                          },
                        ),
                        enabledBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        // Remove the border when the field is not focused
                        focusedBorder: InputBorder.none,
                        hintText: 'Password',
                        hintStyle:
                        TextStyle(color: Colors.grey, fontSize: 14.px)
                      // Optional: Customize the border when the field is disabled
                    ),
                  ),
                )),
                RichText(
                    text: TextSpan(
                        text: '•',
                        style: TextStyle(color: Colors.black, fontSize: 22.px),
                        children: [
                          TextSpan(
                              text:
                              '   Password must be at least 8 characters & contain: ',
                              style: TextStyle(color: Colors.black, fontSize: 14.px))
                        ])),
                RichText(
                    text: TextSpan(
                        text: '•',
                        style: TextStyle(color: Colors.black, fontSize: 22.px),
                        children: [
                          TextSpan(
                              text: '   At leat one lowercase & uppercase letter',
                              style: TextStyle(color: Colors.black, fontSize: 14.px))
                        ])),
                RichText(
                    text: TextSpan(
                        text: '•',
                        style: TextStyle(color: Colors.black, fontSize: 22.px),
                        children: [
                          TextSpan(
                              text: '   At least one digit (i.e. 0-9)',
                              style: TextStyle(color: Colors.black, fontSize: 12.px))
                        ])),
                RichText(
                    text: TextSpan(
                        text: '•',
                        style: TextStyle(color: Colors.black, fontSize: 22.px),
                        children: [
                          TextSpan(
                              text: '   At least one special character',
                              style: TextStyle(color: Colors.black, fontSize: 12.px))
                        ])),
                SizedBox(
                  height: 3.h,
                ),
                Text(
                  'Confirm Password',
                  style: TextStyle(fontSize: 16.px),
                ),
                Obx(() => Container(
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
                          offset: Offset(0, 4), // Offset of the shadow (x, y)
                        ),
                      ],
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(6)),
                  child: TextFormField(
                    obscureText: _controller.showPass.value,
                    controller: _controller.confrimPass.value,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please confirm your password';
                      }
                      if (value != _controller.pass.value.text) {
                        return 'Passwords do not match';
                      }
                      return null;
                    },

                    decoration: InputDecoration(
                        suffixIcon: IconButton(
                          icon: Icon(
                            _controller.showPass.value
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: _controller.showPass.value
                                ? Colors.grey
                                : Colors.black,
                          ),
                          onPressed: () {
                            // setState(() {
                            _controller.showPass.value = !_controller
                                .showPass.value; // Toggle visibility
                            // });
                          },
                        ),
                        enabledBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        // Remove the border when the field is not focused
                        focusedBorder: InputBorder.none,
                        hintText: 'Password',
                        hintStyle:
                        TextStyle(color: Colors.grey, fontSize: 14.px)
                      // Optional: Customize the border when the field is disabled
                    ),
                  ),
                )),
                GestureDetector(
                  onTap: () {
                    if(_controller.passwordFormKey.value.currentState!.validate()){
                      _controller.registorApi();
                    }
                  },
                  child: Container(
                    height: 6.h,
                    alignment: Alignment.center,
                    margin: EdgeInsets.only(top: 2.h, bottom: 2.h),
                    decoration: BoxDecoration(
                        color: AppColors().button_color,
                        borderRadius: BorderRadius.circular(10)),
                    child: Text(
                      'Continue',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Get.to(() => BottomNavBar());
                    // Get.to(() => EmailPassword());
                  },
                  child: Container(
                    height: 6.h,
                    alignment: Alignment.center,
                    margin: EdgeInsets.only(top: 0.h, bottom: 2.h),
                    decoration: BoxDecoration(
                        border: Border.all(),
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(10)),
                    child: Text(
                      'Skip for now',
                      style: TextStyle(color: Colors.black),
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
