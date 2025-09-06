import 'dart:developer';

import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:flickclub/constants/CustomSnackBar.dart';
import 'package:flickclub/controller/nfcController.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../controller/ProfileController.dart';
import '../../../utils/appColors.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  profileController _controller = Get.put(profileController());

  NfcController _NfcController = Get.find<NfcController>();

  @override
  void initState() {
    // TODO: implement initState
    setState(() {
      _controller.NameController.value.text = _NfcController.userName.value;
      _controller.emailController.value.text = _NfcController.userEmail.value;
      _controller.DOBController.value.text = _NfcController.userDob.value;
      _controller.userGender.value = _NfcController.userGender.value;
      _controller.userId.value = _NfcController.userId.value;
      log("this sin gender: ${_controller.userGender.value}");
      int index = 0;
      if (_controller.userGender.value == "FEMALE") {
        index = 1;
      } else if (_controller.userGender.value == "OTHER") {
        index = 2;
      } else if (_controller.userGender.value == "NONE") {
        index = 3;
      } else {
        index = 0;
      }
      for (int i = 0; i < _controller.gender.length; i++) {
        if (i == index) {
          _controller.gender[i]['color'] = true;
        } else {
          _controller.gender[i]['color'] = false;
        }
      }
      // setState(() {});
      _controller.update();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors().background_color,
        appBar: AppBar(
            backgroundColor: AppColors().background_color,
            leading: GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Container(
                alignment: Alignment.center,
                margin: EdgeInsets.only(left: 5.w),
                padding: EdgeInsets.all(1),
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
              ),
            )),
        body: Padding(
        padding: EdgeInsets.only(bottom: 5.h),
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
    Center(
    child: Image.asset(
    'assets/images/Male User.png',
    height: 18.h,
    ),
    ),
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
    readOnly: true,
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
    // padding: EdgeInsets.all(2),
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
    // height: 1.h,
    // width: 1.w,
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
    _controller.updateProfileApi().whenComplete((){
      _NfcController.profileDetails();
    });
    } else {
    CustomSnackBar().apiSnackBar(
    "Error",
    "Please Enable the button",
    SnackPosition.BOTTOM);
    }
    }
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
