import 'dart:async';
import 'dart:developer';

import 'package:flickclub/constants/TimeFunctions.dart';
import 'package:flickclub/controller/ChatController.dart';
import 'package:flickclub/utils/appColors.dart';
import 'package:flickclub/utils/typograpgy.dart';
import 'package:flickclub/view/bottomNavbar/nfc/ChatScreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class ChatRoomScreen extends StatefulWidget {
  const ChatRoomScreen({super.key});

  @override
  State<ChatRoomScreen> createState() => _ChatRoomScreenState();
}

class _ChatRoomScreenState extends State<ChatRoomScreen> {
  ChatController _controler = Get.put(ChatController());

  @override
  void initState() {
    setState(() {
      // connectWebSocket();
      _controler.getChats();
    });
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => Column(
            children: [
              Container(
                height: 20.h,
                // alignment: Alignment.bottomCenter,
                padding: EdgeInsets.only(bottom: 1.h),
                width: double.infinity,
                decoration: BoxDecoration(color: Colors.black),
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Text(
                        'Chat Room',
                        style: Typogaphy.Regular.copyWith(
                            color: AppColors().white, fontSize: 20.px),
                      ),
                    ),
                    Positioned(
                      left: 0.w,
                      bottom: 1.h,
                      child: GestureDetector(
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
                            color: AppColors().white,
                            // image: DecorationImage(fit: BoxFit.cover,
                            //     image: AssetImage('assets/images/Go Back.png')),
                          ),
                          child: Icon(
                            Icons.arrow_back,
                            color: AppColors().black,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
              Expanded(
                child: _controler.loader.value == true
                    ? Center(
                        child: CircularProgressIndicator(
                          color: AppColors().button_color,
                        ), // Shows the loading spinner
                      )
                    : _controler.chatList.isEmpty
                        ? Center(
                            child: Text("No Chat",
                                style: Typogaphy.Bold.copyWith(
                                  color: Colors.black,
                                  overflow: TextOverflow.clip,
                                  fontSize: 16.px,
                                )))
                        : ListView.builder(
                            shrinkWrap: true,
                            itemCount: _controler.chatList.length,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: 1.h, horizontal: 2.w),
                                child: GestureDetector(
                                  onTap: () {
                                    log("this is user ${_controler.chatList[index]}");
                                    log("this is caht id: ${_controler.chatList[index]["sender"]["userName"]}    ${_controler.chatList[index]["reciever"]["_id"]}     ${_controler.chatList[index]["sender"]["_id"]}");
                                    log("this is caht id: ${_controler.chatList[index]["sender"]["userName"]}    ${_controler.reciverId.value}     ${_controler.senderId.value}");
                                    _controler.shopName.value =
                                        _controler.chatList[index]["reciever"]
                                            ["userName"];
                                    _controler.socket.emit(
                                      "addUser",
                                      {
                                        "name":
                                            "${_controler.chatList[index]["sender"]["userName"]}",
                                        "userId":
                                            "${_controler.chatList[index]["sender"]["_id"]}",
                                        "chatId":
                                            "${_controler.chatList[index]["_id"]}",
                                        "isChatOpen": false
                                      },
                                    );
                                    _controler.chatId.value =
                                        _controler.chatList[index]["_id"];
                                    _controler.senderId.value = _controler
                                        .chatList[index]["sender"]["_id"];
                                    _controler.reciverId.value = _controler
                                        .chatList[index]["reciever"]["_id"];
                                  },
                                  child: Card(
                                    color: Colors.white,
                                    elevation: 6,
                                    child: Container(
                                      height: 12.h,
                                      child: Stack(
                                        children: [
                                          Row(
                                            children: [
                                              Container(
                                                height: double.infinity,
                                                width: 20.w,
                                                margin: EdgeInsets.symmetric(
                                                    horizontal: 2.w,
                                                    vertical: 1.h),
                                                decoration: BoxDecoration(
                                                    // image: DecorationImage(
                                                    //     image: NetworkImage(
                                                    //         "https://example.com/logos/logo17.png")),
                                                    color: Colors.green),
                                                // child: Image.network("https://example.com/logos/logo17.png"),
                                              ),
                                              Padding(
                                                padding:
                                                    EdgeInsets.only(top: 1.h),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      // "ldsjlkfjds",
                                                      '${_controler.chatList[index]["reciever"]["userName"]}',
                                                      style: Typogaphy.Medium
                                                          .copyWith(
                                                              fontSize: 13.px),
                                                    ),
                                                    Text(
                                                      "ljgfdlkfdglkjfdg",
                                                      // '${_controller.marketModel.data![index].speciality}',
                                                      style: Typogaphy.Regular
                                                          .copyWith(
                                                              fontSize: 13.px),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                          Positioned(
                                            right: 4.w,
                                            bottom: 0.5.h,
                                            // alignment: Alignment.bottomLeft,
                                            child: Text(
                                              // "jdkjfkdsf",
                                              '${TimeFunction().formatDateTime(_controler.chatList[index]["createdAt"])}',
                                              // textAlign: TextAlign.right,
                                              textDirection: TextDirection.rtl,
                                              style: Typogaphy.Regular.copyWith(
                                                  fontSize: 13.px,
                                                  color: AppColors().black),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }),
              )
            ],
          )),
    );
  }
}
