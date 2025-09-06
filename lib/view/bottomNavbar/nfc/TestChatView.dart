// import 'package:chatview/chatview.dart';
// import 'package:flutter/material.dart';
//
// class TestChatView extends StatefulWidget {
//   const TestChatView({super.key});
//
//   @override
//   State<TestChatView> createState() => _TestChatViewState();
// }
// List<Message> messageList = [
//   Message(
//     id: '1',
//     message: "Hi",
//     createdAt: DateTime.now(),
//     sentBy: "2",
//   ),
//   Message(
//     id: '2',
//     message: "Hello",
//     createdAt: DateTime.now(),
//     sentBy: "1",
//   ),
// ];
//
// class _TestChatViewState extends State<TestChatView> {final chatController = ChatController(
//   initialMessageList: messageList,
//   scrollController: ScrollController(),
//   currentUser: ChatUser(id: '1', name: 'Flutter'),
//   otherUsers: [ChatUser(id: '2', name: 'Simform')],
// );
// void onSendTap(String message, ReplyMessage replyMessage, MessageType messageType){
//   final message = Message(
//     id: '3',
//     message: "How are you",
//     createdAt: DateTime.now(),
//     sentBy: "1",
//     replyMessage: replyMessage,
//     messageType: messageType,
//   );
//   chatController.addMessage(message);
// }
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: ChatView(
//           chatController: chatController,
//           onSendTap: onSendTap,
//           chatViewState: ChatViewState.hasMessages,
//         ),
//       ),
//     );
//   }
// }
