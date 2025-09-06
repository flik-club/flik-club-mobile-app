import 'dart:developer';

import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:flickclub/constants/CustomSnackBar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../controller/registrationController.dart';
import '../../utils/appColors.dart';
import '../bottomNavbar/bottomBar.dart';

class ProfileSetup extends StatefulWidget {
  String email;
  String userId;
  bool isGmailRoute;
  String authToken;

  ProfileSetup(
      {super.key,
      required this.email,
      required this.userId,
      required this.isGmailRoute,
      required this.authToken});

  @override
  State<ProfileSetup> createState() => _ProfileSetupState();
}

class _ProfileSetupState extends State<ProfileSetup> {
  // RegistrationController _controller = Get.find<RegistrationController>();
  RegistrationController _controller = Get.put(RegistrationController());

  @override
  void initState() {
    // TODO: implement initState
    setState(() {
      _controller.emailController.value.text = widget.email;
      _controller.userId.value = widget.userId;
      _controller.authToken.value=widget.authToken;
      log("this is email: ${_controller.emailController.value.text} this is userId: ${_controller.userId.value}");
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors().background_color,
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 5.h),
        child: Obx(() => _controller.loader.value == true
            ? Center(
                child: CircularProgressIndicator(
                  color: AppColors().button_color,
                ), // Shows the loading spinner
              )
            : SingleChildScrollView(
                child: Form(
                  key: _controller.updateProfileFormKey.value,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 2.h,
                      ),
                      Center(
                          child: Image.asset(
                        'assets/images/Male User.png',
                        height: 18.h,
                      )),
                      Container(
                        margin: EdgeInsets.symmetric(
                            vertical: 3.h, horizontal: 4.w),
                        padding: EdgeInsets.symmetric(
                            vertical: 3.h, horizontal: 4.w),
                        // height: 200,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextFormField(
                              controller: _controller.NameController.value,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter Name';
                                }

                                return null;
                              },
                              onChanged: (String v) {
                                // if(v.isEmpty){
                                //   return 'Enter your Name';
                                // }else{
                                //   return '';
                                // }
                              },
                              decoration: InputDecoration(
                                label: Text('Name'),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color: Colors.blue, width: 1.0),
                                ),
                                // Customize the enabled border (when the TextFormField is not focused)
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color: Colors.grey, width: 1.0),
                                ),
                                // Optional: Customize the border when the field is disabled
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 2.h),
                              child: TextFormField(
                                // readOnly: true,
                                controller: _controller.emailController.value,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter an email';
                                  }
                                  final emailRegex =
                                      RegExp(r'^[^@]+@[^@]+\.[^@]+$');
                                  if (!emailRegex.hasMatch(value)) {
                                    return 'Please enter a valid email';
                                  }
                                  return null;
                                },
                                onChanged: (String v) {
                                  // if(v.isEmpty){
                                  //   return 'Enter your Name';
                                  // }else{
                                  //   return '';
                                  // }
                                },
                                decoration: InputDecoration(
                                  label: Text('Email Address'),
                                  focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                        color: Colors.blue, width: 1.0),
                                  ),
                                  // Customize the enabled border (when the TextFormField is not focused)
                                  enabledBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                        color: Colors.grey, width: 1.0),
                                  ),
                                  // Optional: Customize the border when the field is disabled
                                ),
                              ),
                            ),
                            TextFormField(
                              readOnly: true,
                              onTap: () async {
                                var results =
                                    await showCalendarDatePicker2Dialog(
                                  context: context,
                                  config:
                                      CalendarDatePicker2WithActionButtonsConfig(),
                                  dialogSize: const Size(325, 400),
                                  borderRadius: BorderRadius.circular(15),
                                );
                                log('this is result: $results');
                                _controller.DOBController.value.text =
                                    DateFormat('dd-MM-yyyy').format(
                                        DateTime.parse(
                                            results!.last.toString()));
                              },
                              controller: _controller.DOBController.value,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter Date of Birth';
                                }

                                return null;
                              },
                              onChanged: (String v) {
                                // if(v.isEmpty){
                                //   return 'Enter your Name';
                                // }else{
                                //   return '';
                                // }
                              },
                              decoration: InputDecoration(
                                label: Text('Date of Birth'),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color: Colors.blue, width: 1.0),
                                ),
                                // Customize the enabled border (when the TextFormField is not focused)
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color: Colors.grey, width: 1.0),
                                ),
                                // Optional: Customize the border when the field is disabled
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 3.h),
                              child: Text('Gender Identity'),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: List.generate(_controller.gender.length,
                                  (index) {
                                return Column(
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        int v = 0;
                                        log('this is index:$index');
                                        if (index == 1) {
                                          _controller.userGender.value =
                                              "FEMALE";
                                        } else if (index == 2) {
                                          _controller.userGender.value =
                                              "OTHER";
                                        } else if (index == 3) {
                                          _controller.userGender.value = "NONE";
                                        } else {
                                          _controller.userGender.value = "MALE";
                                        }

                                        log('this is index:${_controller.userGender.value}');
                                        for (int i = 0;
                                            i < _controller.gender.length;
                                            i++) {
                                          if (i == index) {
                                            _controller.gender[i]['color'] =
                                                true;
                                          } else {
                                            _controller.gender[i]['color'] =
                                                false;
                                          }
                                        }
                                        setState(() {});
                                        _controller.update();
                                      },
                                      child: Obx(() => Container(
                                            margin:
                                                EdgeInsets.only(bottom: 1.h),
                                            height: 8.h,
                                            width: 17.w,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.rectangle,
                                              border: _controller.gender[index]
                                                          ['color'] ==
                                                      true
                                                  ? null
                                                  : Border.all(
                                                      color: Colors.grey),
                                              color: _controller.gender[index]
                                                          ['color'] ==
                                                      true
                                                  ? AppColors().button_color
                                                  : Colors.transparent,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: Center(
                                              child: SvgPicture.asset(
                                                '${_controller.gender[index]['image']}',
                                                color: _controller.gender[index]
                                                            ['color'] ==
                                                        true
                                                    ? Colors.white
                                                    : Colors.grey,
                                              ),
                                            ),
                                          )),
                                    ),
                                    Text(
                                      '${_controller.gender[index]['name']}',
                                      style: TextStyle(
                                          fontSize: index == 3 ? 10.px : 14.px),
                                    )
                                  ],
                                );
                              }),
                            ),
                            SizedBox(
                              height: 1.h,
                            ),
                            Row(
                              children: [
                                Expanded(
                                    child: Text(
                                  'Join our email list and you’ll never miss out on important updated or discounts (e.g. free coffees)',
                                  overflow: TextOverflow.clip,
                                  softWrap: true,
                                  style: TextStyle(fontSize: 12.px),
                                )),
                                Obx(
                                  () => Transform.scale(
                                    scale: 0.08.h,
                                    child: Switch(
                                      value: _controller.toggle.value,
                                      onChanged: (v) {
                                        _controller.toggle.value = v;
                                      },
                                      // activeColor: Colors.green,
                                      activeTrackColor: Colors.green,
                                      splashRadius: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            GestureDetector(
                              onTap: () {
                                if (_controller
                                    .updateProfileFormKey.value.currentState!
                                    .validate()) {
                                  if (_controller.toggle.value == true) {
                                    // log("this is token: ${_controller.authToken.value}");
                                    _controller.updateProfileApi(widget.isGmailRoute);
                                  } else {
                                    CustomSnackBar().apiSnackBar(
                                        "Error",
                                        "Please Enable the button",
                                        SnackPosition.BOTTOM);
                                  }
                                }

                                // log("this is date of birth: ${_controller.DOBController.value.text}");
                                // Get.to(() => BottomNavBar());
                              },
                              child: Container(
                                height: 6.h,
                                alignment: Alignment.center,
                                margin: EdgeInsets.symmetric(vertical: 2.h),
                                decoration: BoxDecoration(
                                    color: AppColors().button_color,
                                    borderRadius: BorderRadius.circular(10)),
                                child: Text(
                                  'Update Account',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            )
                          ],
                        ),
                      )
                      // SvgPicture.asset(
                      //   'assets/images/Male User.svg',
                      //   height: 200,
                      //   width: 200,
                      // ),
                    ],
                  ),
                ),
              )),
      ),
    );
  }
}
