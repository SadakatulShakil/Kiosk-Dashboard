import 'package:get/get.dart';

import '../controllers/kiosk_viewer_controller.dart';

class KioskViewerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<KioskViewerController>(() => KioskViewerController());
  }
}
