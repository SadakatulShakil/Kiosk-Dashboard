import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domen/controllers/kiosk_viewer_controller.dart';

class KioskViewerPage extends GetView<KioskViewerController> {
  const KioskViewerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) controller.handleBack();
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            Positioned.fill(
              // Keyed by orientation: on some Android skins the WebView's
              // SurfaceView keeps a stale buffer sized for the pre-rotation
              // layout and never repaints after the landscape switch, even
              // though the page is loaded and running. Forcing Flutter to
              // tear down and recreate the platform view on rotation gets
              // it a fresh surface at the right size.
              child: OrientationBuilder(
                builder: (context, orientation) => WebViewWidget(
                  key: ValueKey(orientation),
                  controller: controller.webController,
                ),
              ),
            ),

            // Top progress bar
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Obx(() => controller.isLoading.value
                  ? LinearProgressIndicator(
                      value: controller.progress.value == 0
                          ? null
                          : controller.progress.value / 100,
                      minHeight: 3,
                      backgroundColor: Colors.transparent,
                      color: AppColors.primaryLight,
                    )
                  : const SizedBox.shrink()),
            ),

            // Initial loading overlay
            Positioned.fill(
              child: Obx(() => controller.isLoading.value && controller.progress.value < 30
                  ? Container(
                      color: Colors.white,
                      alignment: Alignment.center,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const CircularProgressIndicator(),
                          const SizedBox(height: 14),
                          Text(
                            'Loading ${controller.kiosk.upazila} dashboard…',
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    )
                  : const SizedBox.shrink()),
            ),

            // Error overlay
            Positioned.fill(
              child: Obx(() => controller.hasError.value
                  ? Container(
                      color: Colors.white,
                      alignment: Alignment.center,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.wifi_off_rounded,
                              size: 54, color: AppColors.danger),
                          const SizedBox(height: 10),
                          const Text(
                            'Dashboard could not be loaded',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            controller.errorText.value,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: AppColors.textSecondary),
                          ),
                          const SizedBox(height: 14),
                          FilledButton.icon(
                            onPressed: controller.reload,
                            icon: const Icon(Icons.refresh_rounded),
                            label: const Text('Retry'),
                          ),
                        ],
                      ),
                    )
                  : const SizedBox.shrink()),
            ),

            // Floating controls (collapsible so they never hide the dashboard)
            Positioned(
              top: 10,
              left: 10,
              child: SafeArea(
                child: Obx(() => AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      child: controller.showControls.value
                          ? _ControlBar(key: const ValueKey('bar'), c: controller)
                          : _RoundButton(
                              key: const ValueKey('mini'),
                              icon: Icons.menu_rounded,
                              onTap: controller.toggleControls,
                            ),
                    )),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ControlBar extends StatelessWidget {
  const _ControlBar({super.key, required this.c});

  final KioskViewerController c;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(30),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 3)),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: 'Close',
            onPressed: c.close,
            icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  c.kiosk.upazila,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                Text(
                  c.kiosk.district,
                  style: const TextStyle(color: Colors.white70, fontSize: 11),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Reload',
            onPressed: c.reload,
            icon: const Icon(Icons.refresh_rounded, color: Colors.white),
          ),
          IconButton(
            tooltip: 'Hide',
            onPressed: c.toggleControls,
            icon: const Icon(Icons.close_fullscreen_rounded, color: Colors.white),
          ),
        ],
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({super.key, required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primary.withValues(alpha: 0.75),
      shape: const CircleBorder(),
      elevation: 4,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Icon(icon, color: Colors.white, size: 22),
        ),
      ),
    );
  }
}
