import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domen/controllers/home_controller.dart';
import '../widgets/district_filter_bar.dart';
import '../widgets/home_header.dart';
import '../widgets/kiosk_card.dart';
import '../widgets/state_views.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Column(
            children: [
              HomeHeader(showStats: false),
              Expanded(child: LoadingView(text: 'Loading kiosks…')),
            ],
          );
        }

        if (controller.errorMessage.value.isNotEmpty && controller.kiosks.isEmpty) {
          return Column(
            children: [
              const HomeHeader(showStats: false),
              Expanded(
                child: ErrorView(
                  message: controller.errorMessage.value,
                  onRetry: controller.loadKiosks,
                ),
              ),
            ],
          );
        }

        final items = controller.filteredKiosks;
        return Column(
          children: [
            const HomeHeader(),
            const DistrictFilterBar(),
            Padding(
              padding: EdgeInsets.fromLTRB(18.w, 4.h, 18.w, 8.h),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '${items.length} kiosk${items.length == 1 ? '' : 's'}',
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ),
            Expanded(
              child: RefreshIndicator(
                color: AppColors.primary,
                onRefresh: controller.refreshKiosks,
                child: items.isEmpty
                    ? LayoutBuilder(
                        builder: (context, constraints) => SingleChildScrollView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          child: ConstrainedBox(
                            constraints: BoxConstraints(minHeight: constraints.maxHeight),
                            child: const EmptyView(),
                          ),
                        ),
                      )
                    : ListView.separated(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: EdgeInsets.fromLTRB(14.w, 0, 14.w, 24.h),
                        itemCount: items.length,
                        separatorBuilder: (_, __) => SizedBox(height: 10.h),
                        itemBuilder: (_, i) {
                          final k = items[i];
                          return KioskCard(
                            kiosk: k,
                            onTap: () => controller.openKiosk(k),
                            onCall: () => controller.callKiosk(k),
                          );
                        },
                      ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
