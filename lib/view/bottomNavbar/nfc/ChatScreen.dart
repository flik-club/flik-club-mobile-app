import 'dart:developer';

import 'package:flickclub/controller/ChatController.dart';
import 'package:flickclub/utils/appColors.dart';
import 'package:flickclub/utils/typograpgy.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:web_socket_channel/status.dart' as status;

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  ChatController _controler = Get.put(ChatController());

  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    // setState(() {
    // });

    setValue();
    super.initState();
  }

  void _scrollToBottom() {
    _scrollController.animateTo(
      _scrollController.position.maxScrollExtent,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  setValue() {
    // _controler.chatId.value = Get.arguments["chatId"];
    // _controler.senderId.value = Get.arguments["senderId"];
    // _controler.reciverId.value = Get.arguments["reciverId"];
    // log("this is chat id: ${_controler.chatId.value} sender id: ${_controler.senderId.value}    ${_controler.reciverId.value}");
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controler.getChatsMessage().whenComplete((){
        WidgetsBinding.instance.addPostFrameCallback((_) {  _scrollToBottom();});

      });
    });
  }

  void dispose() {
    _controler.subscription?.cancel();
    _controler.channel.sink.close(status.goingAway);
    _controler.timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: GestureDetector(
            onTap: () {
              Get.back();
            },
            child: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Colors.black,
            )),
        centerTitle: true,
        title: Row(
          children: [
            // SvgPicture.asset(
            //     // height: 5.h,
            //     // '${_controller.items[index]["icon"].toString()}',
            //     "assets/images/contact.svg"),
            SizedBox(
              width: 5.w,
            ),
            Text("${_controler.shopName.value}",
                style: Typogaphy.Bold.copyWith(
                  color: Colors.black,
                  fontSize: 18.px,
                )),
          ],
        ),
        actions: [
          GestureDetector(
            onTap: () {
              log("i m here");
              // _controller.refreshC.value = true;
              // _controllerHome.textMessageHistory().whenComplete(() {
              //   _controller.refreshController().whenComplete(() {
              //     _controller.refreshC.value = false;
              //   });
              // });
              // setState(() {});
            },
            child: Icon(Icons.more_vert_sharp),
          ),
          SizedBox(
            width: 3.w,
          )
        ],
      ),
      bottomSheet: BottomAppBar(
        // notchMargin: 0,
        // height: 10.h,
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(0),
          child: Row(
            children: [
              // Text input field
              Expanded(
                child: TextFormField(
                  controller: _controler.messageController.value,
                  onChanged: (value) {
                    // setState(() {
                    _controler.message.value = value;
                    // });
                  },
                  // validator: (v){
                  //
                  // },
                  decoration: InputDecoration(
                    hintText: 'Type a message',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        30.0,
                      ),
                    ),
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  ),
                ),
              ),
              SizedBox(width: 8),
              // Send button
              GestureDetector(
                onTap: () {
                  if (_controler.message.value.trim().isNotEmpty) {
                    print(
                        "Message sent: ${_controler.message.value}"); // Replace this with your actual message sending logic
                    // Clear the text field after sending
                    // setState(() {
                    // log("this message send json: ${{
                    //   "sendTo":"${_controler.reciverId.value}",
                    //   "sendBy":"${_controler.senderId.value}",
                    //   "chatId":"${_controler.chatId.value}",
                    //   "message":"${ _controler.messageController.value.text.trim()}",
                    //   "messageType":"TEXT"
                    // }}");
                    if (_controler.socket.connected) {
                      _controler.socket.emit("sendMessage", {
                        "sendTo": "${_controler.reciverId.value}",
                        "sendBy": "${_controler.senderId.value}",
                        "chatId": "${_controler.chatId.value}",
                        "message":
                            "${_controler.messageController.value.text.trim()}",
                        "messageType": "TEXT"
                      });

                      _controler.messageController.value.clear();

                      _controler.getChatsMessage();
                    } else {
                      print("message send nhn hoa");
                    }
                    // _controler.message.value = '';
                    // });
                  }
                },
                child: CircleAvatar(
                  backgroundColor: Colors.blue,
                  radius: 25,
                  child: Icon(Icons.send, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
      body: Obx(() => Padding(
            padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 2.w),
            child: Column(
              children: [
                Expanded(
                  child: _controler.messageList.isEmpty
                      ? Center(
                          child: Text("No Message",
                              style: Typogaphy.Bold.copyWith(
                                color: Colors.black,
                                overflow: TextOverflow.clip,
                                fontSize: 16.px,
                              )))
                      : ListView.builder(
                          controller: _scrollController,
                          itemCount: _controler.messageList.length,
                          itemBuilder: (context, index) => Align(
                                alignment: _controler.senderId.value ==
                                        _controler.messageList.value[index]
                                            ["user"]["_id"]
                                    ? Alignment.topRight
                                    : Alignment.topLeft,
                                child: ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  horizontalTitleGap: 2.w,
                                  leading: _controler.senderId.value !=
                                          _controler.messageList.value[index]
                                              ["user"]["_id"]
                                      ? Container(
                                          height: 6.h,
                                          width: 12.w,
                                          decoration: BoxDecoration(
                                              color: Colors.amber,
                                              shape: BoxShape.circle),
                                        )
                                      : null,
                                  trailing: _controler.senderId.value ==
                                          _controler.messageList.value[index]
                                              ["user"]["_id"]
                                      ? Container(
                                          height: 6.h,
                                          width: 12.w,
                                          decoration: BoxDecoration(
                                              color: Colors.amber,
                                              shape: BoxShape.circle),
                                        )
                                      : null,
                                  title: Container(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 1.h, horizontal: 4.w),
                                    margin: EdgeInsets.only(
                                        top: 2.h,
                                        left: _controler.senderId.value ==
                                                _controler.messageList
                                                    .value[index]["user"]["_id"]
                                            ? 10.w
                                            : 0,
                                        right: _controler.senderId.value !=
                                                _controler.messageList
                                                    .value[index]["user"]["_id"]
                                            ? 10.w
                                            : 0),
                                    // height: 15.h,
                                    // width: 100,
                                    decoration: BoxDecoration(
                                        color: _controler.senderId.value !=
                                                _controler.messageList.value[index]
                                                    ["user"]["_id"]
                                            ? Colors.grey.withOpacity(0.1)
                                            : AppColors().button_color,
                                        borderRadius: BorderRadius.only(
                                            topLeft: _controler.senderId.value ==
                                                    _controler.messageList.value[index]
                                                        ["user"]["_id"]
                                                ? Radius.circular(15)
                                                : Radius.zero,
                                            topRight: _controler.senderId.value !=
                                                    _controler.messageList.value[index]
                                                        ["user"]["_id"]
                                                ? Radius.circular(15)
                                                : Radius.zero,
                                            bottomLeft: Radius.circular(15),
                                            bottomRight: Radius.circular(15))),
                                    child: Column(
                                      children: [
                                        Align(
                                          alignment: Alignment.topLeft,
                                          child: Text(
                                              "${_controler.messageList.value[index]["message"]}",
                                              style: Typogaphy.Regular.copyWith(
                                                color: _controler
                                                            .senderId.value !=
                                                        _controler.messageList
                                                                .value[index]
                                                            ["user"]["_id"]
                                                    ? Colors.black
                                                    : AppColors().white,
                                                overflow: TextOverflow.clip,
                                                fontSize: 16.px,
                                              )),
                                        ),
                                        SizedBox(
                                          height: 1.h,
                                        ),
                                        Align(
                                          alignment: Alignment.topLeft,
                                          child: Text(
// "10:00 pm",
                                              "${DateFormat('hh:mm a').format(DateTime.parse(_controler.messageList.value[index]["createdAt"]))}",
                                              style: Typogaphy.Regular.copyWith(
                                                color: _controler
                                                            .senderId.value !=
                                                        _controler.messageList
                                                                .value[index]
                                                            ["user"]["_id"]
                                                    ? Colors.grey
                                                    : AppColors().white,
                                                fontSize: 12.px,
                                              )),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              )),
                ),
                SizedBox(
                  height: 12.h,
                ),
              ],
            ),
          )),
    );
  }
}
