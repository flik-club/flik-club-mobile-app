import 'package:flickclub/controller/nfcController.dart';
import 'package:flutter/material.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../utils/appColors.dart';
import 'Search/SearchScreen.dart';
import 'market/market.dart';
import 'nfc/nfcImplementation.dart';
import 'profile/ProfileScreen.dart';
import 'wallet/WalletScreen.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {

  NfcController _controller=Get.put(NfcController());
  // int _selectedIndex = _controller.bottomBarIndex.value;
  bool _isKeyboardVisible = false;
  final List<Widget> _pages = <Widget>[
    MarketHome(),
    SearchScreen(),
    NFCImplementation(),
    WalletScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _controller.bottomBarIndex.value = index;
    });
  }
@override
  void initState() {
  super.initState();
  // You can also use the KeyboardVisibilityController if you want to
  // initialize and check the initial state
  KeyboardVisibilityController().onChange.listen((bool visible) {
    setState(() {
      _isKeyboardVisible = visible;
    });
  });
  }
  @override
  Widget build(BuildContext context) {
    return Obx(()=>KeyboardVisibilityProvider(
      child: Scaffold(
        body: _pages[ _controller.bottomBarIndex.value],
        floatingActionButton:!_isKeyboardVisible
            ? Padding( padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 16, // Adjust based on keyboard height
        ),
          child: GestureDetector(
            onTap: () {
              _controller.bottomBarIndex.value = 2;
              _controller.startNfcScan();
              setState(() {});
            },
            child: Container(
              // height: 10.h,
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: AppColors().button_color,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black,
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: Offset(0, 3), // Shadow offset
                  ),
                  // BoxShadow(
                  //   color: Colors.black.withOpacity(0.1),
                  //   spreadRadius: 1,
                  //   blurRadius: 3,
                  //   offset: Offset(-3, -3), // Shadow offset
                  // ),
                ],
              ),
              child: SvgPicture.asset(
                'assets/images/Layer_1-3.svg',
                // height: 4.h,
              ),
            ),
          ),
        ):null,
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Colors.amber,
          selectedItemColor: AppColors().button_color,
          unselectedItemColor: AppColors().grey,
          selectedFontSize: 0,
          unselectedFontSize: 0,
          items: <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                'assets/images/Layer_1-2.svg',
                // height: 5.h,
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                'assets/images/Layer_1-1.svg',
                // height: 5.h,
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.abc,
                color: Colors.white,
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                'assets/images/Layer_1.svg',
                // height: 5.h,
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                'assets/images/Layer_1-4.svg',
                // height: 5.h,
              ),
              label: '',
            ),
          ],
          currentIndex:  _controller.bottomBarIndex.value,
          onTap: _onItemTapped,
        ),
      ),
    ));
  }
}

class BottomNavClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    // Bottom-left corner to bottom-right corner
    path.lineTo(0, size.height);
    path.lineTo(size.width, size.height);

    // Define cutout dimensions
    double cutoutWidth = 80; // Increased width
    double cutoutHeight = 80; // Increased height
    double cutoutLeft = (size.width / 2) - (cutoutWidth / 2);
    double cutoutTop = -cutoutHeight / 2;

    // Create the cutout shape
    path.addOval(Rect.fromLTWH(
      cutoutLeft,
      cutoutTop,
      cutoutWidth,
      cutoutHeight,
    ));

    // Draw path to bottom-right corner
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
class CustomNavBarClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    final circleRadius = 30.0; // Radius of the circular cutout
    final circleCenter = Offset(size.width / 2, size.height);

    // Draw the path for the BottomNavigationBar
    path.moveTo(0, 0);
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height - circleRadius);
    path.lineTo(0, size.height - circleRadius);
    path.arcToPoint(
      circleCenter,
      radius: Radius.circular(circleRadius),
      clockwise: false,
    );
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
