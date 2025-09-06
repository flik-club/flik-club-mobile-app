import 'dart:async';
import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:flickclub/firebase_options.dart';
import 'package:flickclub/service/EndPoints.dart';
import 'package:flickclub/utils/localStorage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_maps_flutter_android/google_maps_flutter_android.dart';
import 'package:google_maps_flutter_platform_interface/google_maps_flutter_platform_interface.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import 'splash/splashScreen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await _setup();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // final GoogleMapsFlutterPlatform mapsImplementation =
  //     GoogleMapsFlutterPlatform.instance;
  // if (mapsImplementation is GoogleMapsFlutterAndroid) {
  //   initializeMapRenderer();
  // }
  await GetStorage.init();
  runApp(MyApp());
}

Future<void> _setup() async {
  WidgetsFlutterBinding.ensureInitialized();
  Stripe.publishableKey = STRIPE_PUBLIC_KEY;
}

Completer<AndroidMapRenderer?>? _initializedRendererCompleter;

/// Initializes map renderer to the `latest` renderer type for Android platform.
///
/// The renderer must be requested before creating GoogleMap instances,
/// as the renderer can be initialized only once per application context.
Future<AndroidMapRenderer?> initializeMapRenderer() async {
  if (_initializedRendererCompleter != null) {
    return _initializedRendererCompleter!.future;
  }

  final Completer<AndroidMapRenderer?> completer =
      Completer<AndroidMapRenderer?>();
  _initializedRendererCompleter = completer;

  WidgetsFlutterBinding.ensureInitialized();

  final GoogleMapsFlutterPlatform mapsImplementation =
      GoogleMapsFlutterPlatform.instance;
  if (mapsImplementation is GoogleMapsFlutterAndroid) {
    unawaited(mapsImplementation
        .initializeWithRenderer(AndroidMapRenderer.latest)
        .then((AndroidMapRenderer initializedRenderer) =>
            completer.complete(initializedRenderer)));
  } else {
    completer.complete(null);
  }

  return completer.future;
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Position? _currentPosition;
  String _locationMessage = "";

  @override
  void initState() {
    super.initState();
    _determinePosition();
  }

  Future<void> _determinePosition() async {
    log("i am here");
    bool serviceEnabled;
    LocationPermission permission;

    // Test if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _locationMessage = 'Location services are disabled.';
      setState(() {});
      return;
    }

    // Check for permissions
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        _locationMessage = 'Location permissions are denied';
        setState(() {});
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      _locationMessage =
          'Location permissions are permanently denied, we cannot request permissions.';
      setState(() {});
      return;
    }

    // Get the current position
    _currentPosition = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    _locationMessage =
        'Latitude: ${_currentPosition!.latitude}, Longitude: ${_currentPosition!.longitude}';

    setState(() {
      setLonLAt();
      log("this is location result: ${_locationMessage}");
      setLonLAt();
    });
  }

  setLonLAt() async {
    await LocalStorage().setData("lat", _currentPosition!.latitude);
    await LocalStorage().setData("lon", _currentPosition!.longitude);
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(builder: (context, orientation, screenType) {
      // return GetMaterialApp.router(r)
      return GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Deep Link Example',
        initialRoute: '/',
        getPages: [
          GetPage(name: '/', page: () => Splashscreen()),
          // GetPage(name: '/specificScreen', page: () => Otpscreen(token: "token")),
        ],
        onInit: () {
          // final AppLinks _appLinks = AppLinks();
          // _appLinks.uriLinkStream.listen((Uri uri) {
          //   final path = uri.path;
          //   if (path == '/specificScreen') {
          //     Get.toNamed('/specificScreen');
          //   }
          // });
        },
      );
    });
  }
}
