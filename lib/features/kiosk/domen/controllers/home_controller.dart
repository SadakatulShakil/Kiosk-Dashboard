import 'package:get/get.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../core/services/call_service.dart';
import '../entities/kiosk.dart';
import '../usecases/get_kiosks.dart';

class HomeController extends GetxController {
  HomeController(this._getKiosks);

  static const allDistricts = 'All';

  final GetKiosks _getKiosks;

  final isLoading = true.obs;
  final errorMessage = ''.obs;
  final kiosks = <Kiosk>[].obs;
  final query = ''.obs;
  final selectedDistrict = allDistricts.obs;

  @override
  void onInit() {
    super.onInit();
    loadKiosks();
  }

  Future<void> loadKiosks({bool silent = false}) async {
    try {
      if (!silent) isLoading.value = true;
      errorMessage.value = '';
      kiosks.assignAll(await _getKiosks());
    } catch (e) {
      errorMessage.value = e.toString();
      if (silent && kiosks.isNotEmpty) {
        Get.snackbar('Refresh failed', e.toString(),
            snackPosition: SnackPosition.BOTTOM);
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refreshKiosks() => loadKiosks(silent: true);

  // ---------- derived state (read inside Obx) ----------

  List<String> get districts =>
      [allDistricts, ...{for (final k in kiosks) k.district}];

  List<Kiosk> get filteredKiosks {
    final q = query.value.trim().toLowerCase();
    final d = selectedDistrict.value;
    return kiosks.where((k) {
      if (d != allDistricts && k.district != d) return false;
      if (q.isEmpty) return true;
      return k.upazila.toLowerCase().contains(q) ||
          k.district.toLowerCase().contains(q) ||
          k.authorizedPerson.toLowerCase().contains(q) ||
          k.phone.contains(q);
    }).toList();
  }

  int get totalCount => kiosks.length;
  int get activeCount => kiosks.where((k) => k.isActive).length;
  int get inactiveCount => totalCount - activeCount;

  // ---------- actions ----------

  void onSearch(String value) => query.value = value;

  void selectDistrict(String district) => selectedDistrict.value = district;

  void openKiosk(Kiosk kiosk) {
    if (!kiosk.hasUrl) {
      Get.snackbar('No dashboard', 'This kiosk has no dashboard link.',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }
    Get.toNamed(AppRoutes.kioskViewer, arguments: kiosk);
  }

  Future<void> callKiosk(Kiosk kiosk) => CallService.call(kiosk.phone);
}
