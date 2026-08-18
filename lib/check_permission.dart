import 'package:device_info_plus/device_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';

class CheckPermission {
  isStoragePermission() async {
    if (Platform.isAndroid) {
      var androidInfo = await DeviceInfoPlugin().androidInfo;
      if (androidInfo.version.sdkInt >= 33) {
        return true;
      }
    }

    var status = await Permission.storage.status;
    if (!status.isGranted) {
      status = await Permission.storage.request();
    }

    if (!status.isGranted && await Permission.manageExternalStorage.status.isDenied) {
      var manageStatus = await Permission.manageExternalStorage.request();
      return manageStatus.isGranted;
    }

    return status.isGranted;
  }
}