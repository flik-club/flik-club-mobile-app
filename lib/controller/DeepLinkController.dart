
import 'dart:developer';

import 'package:app_links/app_links.dart';
import 'package:get/get.dart';

class DeepLinkService extends GetxService {
  final AppLinks _appLinks = AppLinks();
  final RxString _deepLink = ''.obs;

  String get deepLink => _deepLink.value;

  @override
  void onInit() {
    super.onInit();
    _initDeepLinkListener();
  }

  void _initDeepLinkListener() async {
    // Handle initial deep link if the app was launched from a deep link
    final initialLink = await _appLinks.getInitialLink();
    if (initialLink != null) {
      _deepLink.value = initialLink.toString();
      // Add your logic to handle the initial deep link here
    }

    // Listen for deep link changes
    _appLinks.uriLinkStream.listen((Uri? link) {
      if (link != null) {
        log("link is listen here");
        _deepLink.value = link.toString();
        // Add your logic to handle the deep link here
      }
    });
  }
}
