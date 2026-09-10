import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hasbi/core/theme/spacing_helper.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/text_styles.dart';
import 'dashboard_animations.dart';

class FinanceStat extends StatelessWidget {
  final String label;
  final String amount;
  final IconData iconData;
  final Color color;
  final Color bgColor;

  const FinanceStat({
    super.key,
    required this.label,
    required this.amount,
    required this.iconData,
    required this.color,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    double? numericAmount = double.tryParse(amount.replaceAll(RegExp(r'[^0-9.]'), ''));

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: SpacingHelper.pAllMedium,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              padding: SpacingHelper.pAllSmall,
              decoration: BoxDecoration(
                color: bgColor.withValues(alpha: 0.4),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: color.withValues(alpha: 0.1),
                    blurRadius: 8,
                    spreadRadius: 2,
                  )
                ],
              ),
              child: Icon(
                iconData,
                color: color,
                size: 20.sp,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyleHelper.textStyle12(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  AnimatedNumberText(
                    value: numericAmount ?? 0.0,
                    style: TextStyleHelper.textStyle16(
                      fontWeight: FontWeight.w700,
                      color: AppColors.black,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}