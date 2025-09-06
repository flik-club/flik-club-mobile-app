import 'dart:developer';

import 'package:get_storage/get_storage.dart';

class LocalStorage {
  final box = GetStorage();

  setData(String key, dynamic value) async {
    var res = box.write(key, value);
    // log("this sis data: $res");
    return res;
  }

  Future getData(String key) async {
    var res = await box.read(key);
    return res;
  }

  Future removeData(String key) async {
    var res = await box.remove(key);
    return res;
  }

  Future eraseData() async {
    var res = await box.erase();
    // log("this is nfrom local $res");
    return res;
  }
// GetStorage().w('quote', 'GetX is the best');
}
