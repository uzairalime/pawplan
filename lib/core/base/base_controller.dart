import 'package:pawplan/data/store/key_value_storage.dart';
import 'package:pawplan/utils/log.dart';
import 'package:get/get.dart' hide Trans;

class BaseController extends GetxController {
  //Get.find all the common services here.

  final KeyValueStorage keyValueStorage = KeyValueStorage();

  @override
  void onInit() async {
    super.onInit();
    Log.info('onInit: $runtimeType');
  }

  @override
  void onReady() {
    super.onReady();
    Log.info('onReady: $runtimeType');
  }

  @override
  void onClose() {
    super.onClose();
    Log.info('onClose: $runtimeType');
  }
}
