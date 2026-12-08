import 'package:get/get.dart';

import '../../features/kiosk/domen/binding/home_binding.dart';
import '../../features/kiosk/presentation/pages/home_page.dart';
import '../../features/kiosk_viewer/domen/binding/kiosk_viewer_binding.dart';
import '../../features/kiosk_viewer/presentation/pages/kiosk_viewer_page.dart';
import '../../features/splash/domen/binding/splash_binding.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import 'app_routes.dart';

abstract class AppPages {
  static final pages = <GetPage>[
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashPage(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomePage(),
      binding: HomeBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.kioskViewer,
      page: () => const KioskViewerPage(),
      binding: KioskViewerBinding(),
      transition: Transition.fadeIn,
    ),
  ];
}
