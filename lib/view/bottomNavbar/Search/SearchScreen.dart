import 'dart:developer';
import 'dart:ui' as ui;
import 'package:flickclub/controller/nfcController.dart';
import 'package:flickclub/utils/localStorage.dart';
import 'package:flickclub/view/bottomNavbar/market/ShopDeatils.dart';
import 'package:flickclub/view/registration/loginScreen.dart';
import 'package:flickclub/view/bottomNavbar/nfc/ChatScreen.dart';
import 'package:flickclub/view/bottomNavbar/wallet/ResturantScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../utils/appColors.dart';
import '../../../utils/typograpgy.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen>
    with TickerProviderStateMixin {
  late GoogleMapController _mapController;
  late BitmapDescriptor _customIcon;
  final CameraPosition _initialPosition = CameraPosition(
    target: LatLng(37.7749, -122.4194), // Coordinates of San Francisco
    zoom: 12,
  );
  NfcController _controller = Get.find<NfcController>();
  late final TabController _tabController;

  final Set<Marker> _markers = {};

  void _onMapCreated(GoogleMapController controller) {
    _mapController = controller;
  }

// double lat=37.7749;
// double lon=-122.4194;

  Position? _currentPosition;
  String _locationMessage = "";
  Offset? _tapScreenPosition;
  GlobalKey _mapKey = GlobalKey();

  void _onMapTapped(LatLng position) async {
    log("this is marker length: ${_markers.length}");
    // Get screen coordinates from the map
    ScreenCoordinate screenCoordinate =
    await _mapController.getScreenCoordinate(position);

    // Get the map widget's position and size
    RenderBox mapBox = _mapKey.currentContext?.findRenderObject() as RenderBox;
    Offset mapOffset = mapBox.localToGlobal(Offset.zero);
    Size mapSize = mapBox.size;

    setState(() {
      // Calculate position relative to the widget
      _tapScreenPosition = Offset(
        (screenCoordinate.x.toDouble() - mapOffset.dx).clamp(
            0, mapSize.width - 200),
        (screenCoordinate.y.toDouble() - mapOffset.dy).clamp(
            0, mapSize.height - 100),
      );
    });

    // Debug output for verification
    print("LatLng: $position");
    print("ScreenCoordinate: ${screenCoordinate.x}, ${screenCoordinate.y}");
    print("Map Offset: $mapOffset");
    print("Tap Position: $_tapScreenPosition");
  }


  @override
  void initState() {
    // TODO: implement initState
    setState(() {
      _tabController = TabController(length: 2, vsync: this);

      _loadCustomMarker();
      _determinePosition();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _tabController.addListener(() {
          if (!mounted) return;
          setState(() {
            _tabController.index;

            // _controller.isButtonColor.value=true;
            // _controller.currentDate.value=DateTime.now();
          });
        });
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xffE9E9E9),
        body: Obx(() =>
            Column(
              children: [
                Card(
                  elevation: 2,
                  margin: EdgeInsets.symmetric(vertical: 1.h, horizontal: 3.w),
                  color: Colors.white,
                  child: TextFormField(
                    textAlign: TextAlign.left,
                    // controller: _controller.emailController.value,
                    // validator: (value) {
                    //   if (value == null || value.isEmpty) {
                    //     return 'Please enter an email';
                    //   }
                    //   final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
                    //   if (!emailRegex.hasMatch(value)) {
                    //     return 'Please enter a valid email';
                    //   }
                    //   return null;
                    // },
                    decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 3.w, vertical: 1.4.h),
                        suffixIcon: Icon(Icons.search),
                        enabledBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        // Remove the border when the field is not focused
                        focusedBorder: InputBorder.none,
                        hintText: 'Search business or Location',
                        hintStyle:
                        TextStyle(color: Colors.grey, fontSize: 14.px)
                      // Optional: Customize the border when the field is disabled
                    ),
                  ),
                ),
                SizedBox(
                  height: 1.h,
                ),
                Container(
                  height: 5.h,
                  margin: EdgeInsets.only(bottom: 2.h, right: 10, left: 10),
                  decoration: BoxDecoration(
                      border: Border.all(),
                      color: Colors.transparent,
                      // color: AppColors().button_color,
                      borderRadius: BorderRadius.circular(10)),
                  child: TabBar(
                    onTap: (v) async {
                      log("this is on tap of tabbar: $v");
                      // await Future.delayed(Duration(seconds: 20));

                      // _controller.contactsList.assignAll([]);
                      // _controller.filteredRecordsofWatchList
                      //     .assignAll(_controller.contactsList);
                      // _tabController.index = v;
                      // _controller.tabBar.value = v;
                      // await tabbarChnageData();
                      setState(() {});
                      // tabBarDateChange();
                      // _controller.isButtonColor.value = true;
                    },
                    indicator: BoxDecoration(
                        color: AppColors().button_color,
                        borderRadius: BorderRadius.circular(10)),
                    labelStyle: Typogaphy.Regular.copyWith(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                    unselectedLabelStyle: Typogaphy.Regular.copyWith(
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                    unselectedLabelColor: Colors.grey,
                    labelColor: Colors.white,
                    controller: _tabController,
                    indicatorSize: TabBarIndicatorSize.tab,
                    indicatorWeight: 0,
                    dividerHeight: 0,
                    tabs: [
                      Tab(text: 'List'),
                      Tab(text: 'Map'),
                    ],
                  ),
                ),
                Expanded(
                    child: TabBarView(
                        controller: _tabController,
                        children: <Widget>[
                          tabBar1(),
                          tabBar2(),
                        ])),
              ],
            )),
      ),
    );
  }

  Widget tabBar1() {
    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(
                _controller.typesLit.length,
                    (index) =>
                    InkWell(
                      onTap: () {
                        for (int i = 0; i < _controller.typesLit.length; i++) {
                          if (i == index) {
                            _controller.typesLit[i]['status'] = true;
                          } else {
                            _controller.typesLit[i]['status'] = false;
                          }
                        }
                        setState(() {});
                        _controller.update();
                      },
                      child: Container(
                        margin: EdgeInsets.only(
                            right: 0.5.w, left: 3.w, bottom: 0.h),
                        padding: EdgeInsets.symmetric(
                            horizontal: 3.w, vertical: 0.5.h),
                        decoration: BoxDecoration(
                            color: _controller.typesLit[index]["status"] == true
                                ? AppColors().button_color
                                : Colors.transparent,
                            border: Border.all(color: AppColors().grey),
                            borderRadius: BorderRadius.circular(8)),
                        child: Text(
                          "${_controller.typesLit.value[index]["name"]}",
                          style: Typogaphy.Regular.copyWith(
                              color:
                              _controller.typesLit[index]["status"] == true
                                  ? AppColors().white
                                  : AppColors().grey,
                              fontSize: 12.px),
                        ),
                      ),
                    )),
          ),
        ),
        SizedBox(
          height: 2.h,
        ),
        _controller.loader.value == true
            ? Center(
          child: CircularProgressIndicator(
            color: AppColors().button_color,
          ), // Shows the loading spinner
        )
            : _controller.walletModel.shops == null
            ? Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "You are not login! Please login",
              style: Typogaphy.SemiBold.copyWith(
                  color: AppColors().black, fontSize: 18.px),
            ),
            RawMaterialButton(
              onPressed: () {
                Get.to(() => Loginscreen());
              },
              child: Container(
                height: 6.h,
                alignment: Alignment.center,
                margin:
                EdgeInsets.only(top: 3.h, right: 8.w, left: 8.w),
                decoration: BoxDecoration(
                    color: AppColors().button_color,
                    borderRadius: BorderRadius.circular(10)),
                child: Text(
                  'Login',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        )
            : Expanded(
            child: _controller.marketModel.data!.isEmpty ||
                _controller.marketModel == null
                ? Text("No Data Found")
                : ListView.builder(
                itemCount: _controller.marketModel.data!.length,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Get.to(() => ShopDeatils(),
                          arguments: _controller
                              .marketModel.data![index]
                              .toJson());
                    },
                    child: Card(
                      shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(15.0)),
                      margin: EdgeInsets.only(
                          top: index == 0 ? 0 : 2.h,
                          bottom: 2.h,
                          left: 3.w,
                          right: 3.w),
                      elevation: 8,
                      child: Container(
                        // height: 20.h,
                        decoration: BoxDecoration(
                            color: Colors.transparent),
                        child: Stack(
                          children: [
                            Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: 10.h,
                                  decoration: BoxDecoration(
                                      borderRadius:
                                      BorderRadius.circular(15),
                                      image: DecorationImage(
                                          fit: BoxFit.cover,
                                          image: AssetImage(
                                              'assets/images/Rectangle 14.png')),
                                      color: Colors.transparent),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      vertical: 1.h,
                                      horizontal: 3.w),
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${_controller.marketModel.data![index]
                                            .shopName!}',
                                        style: Typogaphy.SemiBold
                                            .copyWith(
                                            color: AppColors()
                                                .black,
                                            fontSize: 12.px),
                                      ),
                                      // Text(
                                      //   "fkdslfkds",
                                      //   // '${_controller.walletModel.shops![index].shopId!.speciality}',
                                      //   style: Typogaphy.Regular.copyWith(
                                      //       color: AppColors().black,
                                      //       fontSize: 12.px),
                                      // ),
                                      Row(
                                        children: [
                                          Text(
                                            "Open  ",
                                            // '${_controller.walletModel.shops![index].shopId!.speciality}',
                                            style: Typogaphy.Regular
                                                .copyWith(
                                                color: Colors
                                                    .green,
                                                fontSize:
                                                12.px),
                                          ),
                                          Text(
                                            '${_controller.marketModel
                                                .data![index].speciality!}',
                                            style: Typogaphy.Regular
                                                .copyWith(
                                                color:
                                                AppColors()
                                                    .black,
                                                fontSize:
                                                12.px),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 1.h,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment
                                            .spaceBetween,
                                        children: [
                                          // Icon(Icons.location_on_sharp),
                                          Expanded(
                                            child: Row(
                                              children: [
                                                SvgPicture.asset(
                                                    'assets/images/map pin.svg'),
                                                Expanded(
                                                  child: Text(
                                                    "   ${_controller
                                                        .marketModel
                                                        .data![index]
                                                        .address!}",
                                                    // maxLines:  1,
                                                    // '${_controller.walletModel.shops![index].pointsEarned}/${_controller.walletModel.shops![index].shopId!.pointLimit}',
                                                    style: Typogaphy
                                                        .SemiBold
                                                        .copyWith(
                                                      // overflow: TextOverflow.ellipsis,
                                                        color: AppColors()
                                                            .black,
                                                        fontSize:
                                                        12.px),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          InkWell(
                                            onTap: () {
                                              log(
                                                  "this is shop id: ${_controller
                                                      .marketModel.data![index]
                                                      .toJson()}");
                                              _controller.createChat(
                                                  _controller
                                                      .marketModel
                                                      .data![index]
                                                      .id
                                                      .toString());
                                            },
                                            child: SvgPicture.asset(
                                                'assets/images/chat room.svg'),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            Positioned(
                              top: 2.h,
                              left: 3.w,
                              child: Container(
                                height: 6.h,
                                width: 12.w,
                                decoration: BoxDecoration(
                                    color: Colors.amber,
                                    borderRadius:
                                    BorderRadius.circular(15)),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  );
                })),
      ],
    );
  }

  Widget tabBar2() {
    double height = MediaQuery
        .of(context)
        .size
        .height;
    double width = MediaQuery
        .of(context)
        .size
        .width;
    return Obx(() =>
    _controller.isLocation.value == true
        ? Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      SvgPicture.asset("assets/images/map.svg"),
      Padding(
        padding: EdgeInsets.symmetric(vertical: 2.h),
        child: Text(
          "Location Services disabled ",
          style: Typogaphy.SemiBold.copyWith(
              color: AppColors().black, fontSize: 18.px),
        ),
      ),
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        child: Text(
          "Your location services are not enabled,so we're unable to load this page. Please go to your setting to enable location services",
          style: Typogaphy.Regular.copyWith(
              overflow: TextOverflow.clip,
              color: AppColors().black,
              fontSize: 14.px),
        ),
      ),
    ])
        : Stack(
      children: [
        GoogleMap(key: _mapKey,
          // Assign the key to access the widget's position

          onTap: _onMapTapped,
          // myLocationEnabled: true,
          // mapType: MapType.terrain,
          markers: _markers,
          // polygons: {
          //   Polygon(polygonId: PolygonId("polygon1"))
          // },
          onMapCreated: _onMapCreated,
          initialCameraPosition: CameraPosition(
            target: LatLng(
                _controller.latitude.value, _controller.longitude.value),
            // Coordinates of San Francisco
            zoom: 14,
          ),
        ),
        // if (_tapScreenPosition != null)
        //   Positioned(
        //     top: _tapScreenPosition!.dy,
        //     left: _tapScreenPosition!.dx,
        //     child: Container(
        //       height: height * 0.2,
        //       width: width * 0.7,
        //       decoration: BoxDecoration(
        //           color: Colors.white,
        //           borderRadius: BorderRadius.circular(20)),
        //       child: Stack(
        //         children: [
        //
        //           Column(
        //             crossAxisAlignment:
        //             CrossAxisAlignment.start,
        //             children: [
        //               Container(
        //                 height: 10.h,
        //                 decoration: BoxDecoration(
        //                     borderRadius:
        //                     BorderRadius.circular(15),
        //                     image: DecorationImage(
        //                         fit: BoxFit.cover,
        //                         image: AssetImage(
        //                             'assets/images/Rectangle 14.png')),
        //                     color: Colors.transparent),
        //               ),
        //               Padding(
        //                 padding: EdgeInsets.symmetric(
        //                     vertical: 1.h,
        //                     horizontal: 3.w),
        //                 child: Column(
        //                   crossAxisAlignment:
        //                   CrossAxisAlignment.start,
        //                   children: [
        //                     Text(
        //                       "Shop test 1",
        //                       // '${_controller.marketModel.data![index].shopName!}',
        //                       style: Typogaphy.SemiBold
        //                           .copyWith(
        //                           color: AppColors()
        //                               .black,
        //                           fontSize: 12.px),
        //                     ),
        //                     // Text(
        //                     //   "fkdslfkds",
        //                     //   // '${_controller.walletModel.shops![index].shopId!.speciality}',
        //                     //   style: Typogaphy.Regular.copyWith(
        //                     //       color: AppColors().black,
        //                     //       fontSize: 12.px),
        //                     // ),
        //                     Row(
        //                       children: [
        //                         Text(
        //                           "Open  ",
        //                           // '${_controller.walletModel.shops![index].shopId!.speciality}',
        //                           style: Typogaphy.Regular
        //                               .copyWith(
        //                               color: Colors
        //                                   .green,
        //                               fontSize:
        //                               12.px),
        //                         ),
        //                         Text(
        //                           // '${_controller.marketModel.data![index].speciality!}',
        //                           "Special coffee",
        //                           style: Typogaphy.Regular
        //                               .copyWith(
        //                               color:
        //                               AppColors()
        //                                   .black,
        //                               fontSize:
        //                               12.px),
        //                         ),
        //                       ],
        //                     ),
        //                     SizedBox(
        //                       height: 0.2.h,
        //                     ),
        //                     Row(
        //                       mainAxisAlignment:
        //                       MainAxisAlignment
        //                           .spaceBetween,
        //                       children: [
        //                         // Icon(Icons.location_on_sharp),
        //                         Expanded(
        //                           child: Row(
        //                             children: [
        //                               SvgPicture.asset(
        //                                   'assets/images/map pin.svg'),
        //                               Expanded(
        //                                 child: Text(
        //                                   "sdfdskjf",
        //                                   // "   ${_controller.marketModel.data![index].address!}",
        //                                   // maxLines:  1,
        //                                   // '${_controller.walletModel.shops![index].pointsEarned}/${_controller.walletModel.shops![index].shopId!.pointLimit}',
        //                                   style: Typogaphy
        //                                       .SemiBold
        //                                       .copyWith(
        //                                     // overflow: TextOverflow.ellipsis,
        //                                       color: AppColors()
        //                                           .black,
        //                                       fontSize:
        //                                       12.px),
        //                                 ),
        //                               ),
        //                             ],
        //                           ),
        //                         ),
        //                         InkWell(
        //                           onTap: () {
        //                             // log("this is shop id: ${_controller.marketModel.data![index].id}");
        //                             // _controller.createChat(
        //                             //     _controller
        //                             //         .marketModel
        //                             //         .data![index]
        //                             //         .userId
        //                             //         .toString());
        //                           },
        //                           child: SvgPicture.asset(
        //                               height: 3.h,
        //                               'assets/images/chat room.svg'),
        //                         ),
        //                       ],
        //                     ),
        //                   ],
        //                 ),
        //               ),
        //             ],
        //           ),
        //           Positioned(
        //             top: 2.h,
        //             left: 3.w,
        //             child: Container(
        //               height: 5.h,
        //               width: 11.w,
        //               decoration: BoxDecoration(
        //                   color: Colors.amber,
        //                   borderRadius:
        //                   BorderRadius.circular(15)),
        //             ),
        //           )
        //         ],
        //       ),
        //     ),),
      ],
    ));
  }

  void _setCustomMapPin() async {
    // Load the asset image as a BitmapDescriptor
    _customIcon = await BitmapDescriptor.fromAssetImage(
      ImageConfiguration(size: Size(1, 1)),
      'assets/images/restaurant.png',
    );
  }

  Future<void> _loadCustomMarker() async {
    final BitmapDescriptor customIcon = await _resizeMarkerIcon(
        'assets/images/restaurant.png', 150);
    setState(() {

    });
    for (var i = 0; i < _controller.marketModel.data!.length; i++) {
      final item = _controller.marketModel.data![i];
      final String? id = item.id;
      final String name = item.shopName!;
      double latitude = item.lat!;
      double longitude = item.long!;

      // Override lat/long for index 0
      if (i == 0) {
        _markers.add(
          Marker(
              markerId: const MarkerId('custom_marker'),
              position: LatLng(_controller.latitude.value - 0.008,
                  _controller.longitude.value),
              // infoWindow: InfoWindow(title: "this is sample"), // Example location
              icon: customIcon,

              onTap: (){


                resturantDialog(item.toJson());
              }
          ),
        );
      }else{
        _markers.add(
          Marker(
            markerId: MarkerId(id.toString()),
            position: LatLng(latitude, longitude),
            icon: BitmapDescriptor.defaultMarker,
            onTap: () {
              log("item $item");
              resturantDialog(item.toJson());
            },
          ),
        );
      }

      // Create a marker for each item

    }
  }

  Future<BitmapDescriptor> _resizeMarkerIcon(String path, int size) async {
    final ByteData data = await DefaultAssetBundle.of(context).load(path);
    final ui.Codec codec = await ui.instantiateImageCodec(
      data.buffer.asUint8List(),
      targetWidth: size,
      targetHeight: size,
    );
    final ui.FrameInfo frameInfo = await codec.getNextFrame();
    final ByteData? resizedData = await frameInfo.image.toByteData(
        format: ui.ImageByteFormat.png);

    return BitmapDescriptor.fromBytes(resizedData!.buffer.asUint8List());
  }

  Future<void> _determinePosition() async {
    log("this is location get side:");

    bool serviceEnabled;
    LocationPermission permission;

    // Test if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _locationMessage = 'Location services are disabled.';
      log("location is off");
      _controller.isLocation.value = true;
      setState(() {}); // Update UI state to reflect location service status
      return;
    } else {
      _controller.isLocation.value = false;
      return;
    }

    // Check for permissions
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        _locationMessage = 'Location permissions are denied';
        setState(() {}); // Update UI state to reflect permission status
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      _locationMessage =
      'Location permissions are permanently denied, we cannot request permissions.';
      setState(() {}); // Update UI state to reflect permission status
      return;
    }

    // Get the current position
    try {
      _currentPosition = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      _locationMessage =
      'Latitude: ${_currentPosition!.latitude}, Longitude: ${_currentPosition!
          .longitude}';

      // Update UI state with location message
      setState(() {
        // You can update any state that depends on location here
      });

      // Save location data
      await LocalStorage().setData("lat", _currentPosition!.latitude);
      await LocalStorage().setData("lon", _currentPosition!.longitude);
    } catch (e) {
      // Handle any errors that occur during location fetching
      log("Error fetching location: $e");
      _locationMessage = 'Error fetching location.';
      setState(() {}); // Update UI state to reflect error
    }

    log("this is location result: ${_locationMessage}");
  }


  resturantDialog( var shopDetails) {
    log("i am inside of dialog $shopDetails");
    Get.defaultDialog(
      titlePadding: EdgeInsets.all(0),
      title: "",
      contentPadding: EdgeInsets.symmetric(horizontal: 3.w),
      content:  Stack(
        children: [

          Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Container(
                height: 10.h,
                decoration: BoxDecoration(
                    borderRadius:
                    BorderRadius.circular(15),
                    image: DecorationImage(
                        fit: BoxFit.cover,
                        image: AssetImage(
                            'assets/images/Rectangle 14.png')),
                    color: Colors.transparent),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                    vertical: 1.h,
                    horizontal: 3.w),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${shopDetails["shop_name"]}",
                      // '${_controller.marketModel.data![index].shopName!}',
                      style: Typogaphy.SemiBold
                          .copyWith(
                          color: AppColors()
                              .black,
                          fontSize: 12.px),
                    ),
                    // Text(
                    //   "fkdslfkds",
                    //   // '${_controller.walletModel.shops![index].shopId!.speciality}',
                    //   style: Typogaphy.Regular.copyWith(
                    //       color: AppColors().black,
                    //       fontSize: 12.px),
                    // ),
                    Row(
                      children: [
                        Text(
                          "Open  ",
                          // '${_controller.walletModel.shops![index].shopId!.speciality}',
                          style: Typogaphy.Regular
                              .copyWith(
                              color: Colors
                                  .green,
                              fontSize:
                              12.px),
                        ),
                        Text(
                          // '${_controller.marketModel.data![index].speciality!}',
                          "${shopDetails["speciality"]}",
                          style: Typogaphy.Regular
                              .copyWith(
                              color:
                              AppColors()
                                  .black,
                              fontSize:
                              12.px),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 0.2.h,
                    ),
                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment
                          .spaceBetween,
                      children: [
                        // Icon(Icons.location_on_sharp),
                        Expanded(
                          child: Row(
                            children: [
                              SvgPicture.asset(
                                  'assets/images/map pin.svg'),
                              Expanded(
                                child: Text(
                                  "${shopDetails["address"]}",
                                  // "   ${_controller.marketModel.data![index].address!}",
                                  // maxLines:  1,
                                  // '${_controller.walletModel.shops![index].pointsEarned}/${_controller.walletModel.shops![index].shopId!.pointLimit}',
                                  style: Typogaphy
                                      .SemiBold
                                      .copyWith(
                                    // overflow: TextOverflow.ellipsis,
                                      color: AppColors()
                                          .black,
                                      fontSize:
                                      12.px),
                                ),
                              ),
                            ],
                          ),
                        ),
                        InkWell(
                          onTap: () {
log("i am here in side of dialog");
Get.back();
                            _controller.createChat(
                                shopDetails["_id"].toString()).whenComplete((){

                            });
                          },
                          child: SvgPicture.asset(
                              height: 3.h,
                              'assets/images/chat room.svg'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          Positioned(
            top: 2.h,
            left: 3.w,
            child: Container(
              height: 5.h,
              width: 11.w,
              decoration: BoxDecoration(
                  color: Colors.amber,
                  borderRadius:
                  BorderRadius.circular(15)),
            ),
          )
        ],
      )

    );

  }

}
