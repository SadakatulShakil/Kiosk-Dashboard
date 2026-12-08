import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domen/controllers/home_controller.dart';

/// Horizontal district chips: All / Jamalpur / Kurigram / ...
class DistrictFilterBar extends GetView<HomeController> {
  const DistrictFilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52.h,
      child: Obx(() {
        final districts = controller.districts;
        final selected = controller.selectedDistrict.value;
        return ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.fromLTRB(14.w, 12.h, 14.w, 4.h),
          itemCount: districts.length,
          separatorBuilder: (_, __) => SizedBox(width: 8.w),
          itemBuilder: (_, i) {
            final d = districts[i];
            final isSelected = d == selected;
            return ChoiceChip(
              label: Text(d),
              selected: isSelected,
              showCheckmark: false,
              onSelected: (_) => controller.selectDistrict(d),
              labelStyle: TextStyle(
                fontSize: 12.5.sp,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : AppColors.textPrimary,
              ),
              selectedColor: AppColors.primary,
              backgroundColor: Colors.white,
              side: BorderSide(
                color: isSelected ? AppColors.primary : AppColors.divider,
              ),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
              padding: EdgeInsets.symmetric(horizontal: 6.w),
              visualDensity: VisualDensity.compact,
            );
          },
        );
      }),
    );
  }
}
