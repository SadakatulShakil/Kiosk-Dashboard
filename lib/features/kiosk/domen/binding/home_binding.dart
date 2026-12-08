import 'package:get/get.dart';

import '../../../../core/network/api_client.dart';
import '../../data/datasources/kiosk_remote_data_source.dart';
import '../../data/repositories/kiosk_repository_impl.dart';
import '../controllers/home_controller.dart';
import '../repositories/kiosk_repository.dart';
import '../usecases/get_kiosks.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<KioskRemoteDataSource>(() => KioskRemoteDataSourceImpl(ApiClient()));
    Get.lazyPut<KioskRepository>(() => KioskRepositoryImpl(Get.find()));
    Get.lazyPut<GetKiosks>(() => GetKiosks(Get.find()));
    Get.lazyPut<HomeController>(() => HomeController(Get.find()));
  }
}
