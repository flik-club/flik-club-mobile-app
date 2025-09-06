import 'package:permission_handler/permission_handler.dart';

class PermissionManager {
  // Function to check if a permission is granted
  static Future<bool> checkPermission(Permission permission) async {
    return await permission.isGranted;
  }

  // Function to request a permission
  static Future<bool> requestPermission(Permission permission) async {
    // Request permission
    var status = await permission.request();

    // Check if permission is granted
    if (status.isGranted) {
      return true;
    } else {
      return false;
    }
  }

  // Function to check and request permission if not granted
  static askSinglePermission(Permission permission) async {
    await permission.request();
  }
  // Function to check and request permission if not granted
  static Future<Map<Permission, PermissionStatus>> askForMultiPermissions(List<Permission> permission) async {
    Map<Permission, PermissionStatus> statuses = await permission.request();
    return statuses;
  }
}

