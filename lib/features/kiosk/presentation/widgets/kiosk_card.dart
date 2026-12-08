import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domen/entities/kiosk.dart';

class KioskCard extends StatelessWidget {
  const KioskCard({
    super.key,
    required this.kiosk,
    required this.onTap,
    required this.onCall,
  });

  final Kiosk kiosk;
  final VoidCallback onTap;
  final VoidCallback onCall;

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.forKey(kiosk.district);

    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(16.r),
      elevation: 0,
      shadowColor: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16.r),
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: AppColors.divider),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.05),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          padding: EdgeInsets.all(12.r),
          child: Row(
            children: [
              _Avatar(text: kiosk.upazila, color: accent, isActive: kiosk.isActive),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            kiosk.upazila,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 15.5.sp,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                        SizedBox(width: 6.w),
                        _StatusPill(isActive: kiosk.isActive),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    _InfoRow(
                      icon: Icons.location_on_rounded,
                      iconColor: accent,
                      text: '${kiosk.district} District',
                      bold: true,
                    ),
                    SizedBox(height: 3.h),
                    _InfoRow(
                      icon: Icons.person_rounded,
                      text: kiosk.hasPerson ? kiosk.authorizedPerson : 'Not assigned',
                      muted: !kiosk.hasPerson,
                    ),
                    SizedBox(height: 3.h),
                    _InfoRow(
                      icon: Icons.phone_rounded,
                      text: kiosk.hasPhone ? kiosk.phone : 'No number',
                      muted: !kiosk.hasPhone,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _CallButton(enabled: kiosk.hasPhone, onPressed: onCall),
                  SizedBox(height: 8.h),
                  Icon(Icons.open_in_full_rounded,
                      size: 16.r, color: AppColors.textSecondary),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.text, required this.color, required this.isActive});

  final String text;
  final Color color;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final initial = text.isNotEmpty ? text[0].toUpperCase() : '?';
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 48.r,
          height: 48.r,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [color, color.withValues(alpha: 0.7)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(14.r),
          ),
          child: Text(
            initial,
            style: TextStyle(
              color: Colors.white,
              fontSize: 20.sp,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        Positioned(
          right: -2,
          bottom: -2,
          child: Container(
            width: 14.r,
            height: 14.r,
            decoration: BoxDecoration(
              color: isActive ? AppColors.success : AppColors.danger,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
            ),
          ),
        ),
      ],
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.isActive});

  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final color = isActive ? AppColors.success : AppColors.danger;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        isActive ? 'Active' : 'Inactive',
        style: TextStyle(
          color: color,
          fontSize: 10.sp,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.text,
    this.iconColor,
    this.bold = false,
    this.muted = false,
  });

  final IconData icon;
  final String text;
  final Color? iconColor;
  final bool bold;
  final bool muted;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14.r, color: iconColor ?? AppColors.textSecondary),
        SizedBox(width: 5.w),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12.5.sp,
              fontWeight: bold ? FontWeight.w600 : FontWeight.w400,
              fontStyle: muted ? FontStyle.italic : FontStyle.normal,
              color: muted
                  ? AppColors.textSecondary.withValues(alpha: 0.7)
                  : (bold ? AppColors.textPrimary : AppColors.textSecondary),
            ),
          ),
        ),
      ],
    );
  }
}

class _CallButton extends StatelessWidget {
  const _CallButton({required this.enabled, required this.onPressed});

  final bool enabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final color = enabled ? AppColors.call : AppColors.textSecondary.withValues(alpha: 0.35);
    return Tooltip(
      message: enabled ? 'Call' : 'No number',
      child: Material(
        color: color,
        shape: const CircleBorder(),
        elevation: enabled ? 3 : 0,
        shadowColor: AppColors.call.withValues(alpha: 0.4),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: enabled ? onPressed : null,
          child: Padding(
            padding: EdgeInsets.all(11.r),
            child: Icon(Icons.call_rounded, color: Colors.white, size: 20.r),
          ),
        ),
      ),
    );
  }
}
