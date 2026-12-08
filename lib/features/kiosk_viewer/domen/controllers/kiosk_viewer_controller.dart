import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../kiosk/domen/entities/kiosk.dart';

/// Opens a kiosk dashboard URL full-screen in landscape and restores
/// portrait + system bars when the page is closed.
class KioskViewerController extends GetxController {
  late final Kiosk kiosk;
  late final WebViewController webController;

  final progress = 0.obs; // 0..100
  final isLoading = true.obs;
  final hasError = false.obs;
  final errorText = ''.obs;
  final showControls = true.obs;

  @override
  void onInit() {
    super.onInit();
    kiosk = Get.arguments as Kiosk;
    _enterLandscape();

    webController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0xFFFFFFFF))
      ..enableZoom(true)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) {
            isLoading.value = true;
            hasError.value = false;
          },
          onProgress: (p) => progress.value = p,
          onPageFinished: (_) {
            isLoading.value = false;
            progress.value = 100;
          },
          onWebResourceError: (error) {
            if (error.isForMainFrame ?? true) {
              hasError.value = true;
              isLoading.value = false;
              errorText.value = error.description;
            }
          },
        ),
      )
      ..loadRequest(Uri.parse(kiosk.url));
  }

  Future<void> reload() async {
    hasError.value = false;
    isLoading.value = true;
    await webController.loadRequest(Uri.parse(kiosk.url));
  }

  void toggleControls() => showControls.toggle();

  /// Lets the Android back button navigate inside the dashboard first.
  Future<void> handleBack() async {
    if (await webController.canGoBack()) {
      await webController.goBack();
    } else {
      await close();
    }
  }

  /// Restores portrait before popping, so Home never builds a frame against
  /// the still-landscape window size (which caused it to overflow).
  Future<void> close() async {
    await _exitLandscape();
    Get.back();
  }

  Future<void> _enterLandscape() async {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  Future<void> _exitLandscape() async {
    await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  }

  @override
  void onClose() {
    // Safety net in case the viewer is ever closed some other way.
    _exitLandscape();
    super.onClose();
  }
}
