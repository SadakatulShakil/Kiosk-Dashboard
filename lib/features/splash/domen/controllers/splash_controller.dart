import 'package:get/get.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../core/constants/app_constants.dart';

class SplashController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    Future.delayed(AppConstants.splashDuration, () {
      Get.offAllNamed(AppRoutes.home);
    });
  }
}
