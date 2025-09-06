import 'dart:async';
import 'dart:developer';

import 'package:flickclub/service/ApiService.dart';
import 'package:flickclub/service/EndPoints.dart';
import 'package:flickclub/utils/localStorage.dart';
import 'package:flickclub/view/bottomNavbar/nfc/ChatScreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import 'package:socket_io_client/socket_io_client.dart' as IO;

class ChatController extends GetxController {
  RxBool loader = false.obs;
  RxString chatId = "".obs;
  RxString senderId = "".obs;
  RxString reciverId = "".obs;
  RxString shopName = "".obs;
  RxString message = "".obs;
  RxList messageList = [].obs;
  RxList chatList = [].obs;

  Rx<TextEditingController> messageController = TextEditingController().obs;
  late IO.Socket socket;

  // final Rx<IO.Socket> oldsocket = IO.io(
  //   'wss://api.flikclub.com/',
  //   IO.OptionBuilder()
  //       .setTransports(['websocket']) // for Flutter or Dart VM
  //       .enableAutoConnect() // automatically connect
  //       .build(),
  // ).obs;
  // mainConnectFunction(){
  //   StreamSocket streamSocket =StreamSocket();
  //   final IO.Socket socket = IO.io(
  //     'wss://api.flikclub.com/',
  //     IO.OptionBuilder()
  //         .setTransports(['websocket']) // for Flutter or Dart VM
  //         .enableAutoConnect() // automatically connect
  //         .build(),
  //   );
  //   socket.onConnect((_) {
  //     print('Connected to server');
  //   });
  //   socket.on('event', (data) => streamSocket.addResponse(data));
  //   socket.onDisconnect((_) => print('disconnect'));
  // }
  late WebSocketChannel channel;
  RxBool isConnected = false.obs;
  StreamSubscription? subscription;
  Timer? timer;

  @override
  void onInit() {
    super.onInit();
    websocketConnect();
  }

  websocketConnect() {
    socket = IO.io(
      'wss://api.flikclub.com/',
      IO.OptionBuilder()
          .setTransports(['websocket']) // for Flutter or Dart VM
          .enableAutoConnect() // automatically connect
          .build(),
    ); // Connect to the server
    socket.onConnect((_) {
      print('Connected to server with socket ,io');
    });
    socket.on('updateUsers', (data) {
      if (data["users"] != null) {
        log("this is socket created: ${data}");
        Get.to(() => ChatScreen() );
      }
    });
    socket.on(
        'receiveMessage', (data) => print("this is recived message $data"));
    socket.onDisconnect((_) {
      print('Disconnected from server');
    });

// Check if connected
    Future.delayed(Duration(seconds: 2), () {
      if (socket.connected) {
        isConnected.value = true;
        print('Socket is connected');
      } else {
        isConnected.value = false;
        print('Socket is not connected');
      }
    });
  }

  void attemptReconnect() {
    // Wait for a few seconds before attempting to reconnect
    Future.delayed(Duration(seconds: 5), () {
      print('Attempting to reconnect...');
      websocketConnect();
    });
  }

  Future getChats() async {
    try {
      loader.value = true;
      dynamic token = await LocalStorage().getData("token");

      log("i am here $token");
      var response = await Api_Service().getApi(
        createChat_Api,
        {"Authorization": "Bearer $token"},
      );
      log("nisar Ahmad is here ${response?.data}");

      if (response != null && response.statusCode == 200 ||
          response!.statusCode == 201) {
        loader.value = false;
        chatList.value = response.data['data'];
        log("this is chat list valu: ${chatList.value}");

        // Get.to(() => BottomNavBar());
        // CustomSnackBar().apiSnackBar(
        //     "Sucess", "${response?.data["message"]}", SnackPosition.BOTTOM);
        // return true;
      } else {
        loader.value = false;
        // CustomSnackBar().apiSnackBar("${response?.data["result"]}",
        //     "${response?.data["desc"]}", SnackPosition.BOTTOM);
        // LogUtils.logX("getFamilyFeedApi result: fails");
        // return false;
      }
      // emailController.value.clear();
      // confrimPass.value.clear();
    } catch (e) {
      loader.value = false;
      log("this is error: $e");
    } finally {
      loader.value = false;
    }
  }

  Future getChatsMessage() async {
    try {
      loader.value = true;
      dynamic token = await LocalStorage().getData("token");

      log("i am here ${getChat_Api + chatId.value}");
      var response = await Api_Service().getApi(
        getChat_Api + "chat/" + chatId.value,
        {"Authorization": "Bearer $token"},
      );
      log("nisar ahmad aa gya ha ${response?.data}");

      if (response != null && response.statusCode == 200 ||
          response!.statusCode == 201) {
        loader.value = false;
        messageList.value = response.data["data"];

// messageList.value=
        // Get.to(() => BottomNavBar());
        // CustomSnackBar().apiSnackBar(
        //     "Sucess", "${response?.data["message"]}", SnackPosition.BOTTOM);
        // return true;
      } else {
        loader.value = false;
        // CustomSnackBar().apiSnackBar("${response?.data["result"]}",
        //     "${response?.data["desc"]}", SnackPosition.BOTTOM);
        // LogUtils.logX("getFamilyFeedApi result: fails");
        // return false;
      }
      // emailController.value.clear();
      // confrimPass.value.clear();
    } catch (e) {
      loader.value = false;
      log("this is error: $e");
    } finally {
      loader.value = false;
    }
  }
}
