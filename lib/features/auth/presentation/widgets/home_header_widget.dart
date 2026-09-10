import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../core/router/app_route_paths.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../finance/presentation/widgets/dashboard_animations.dart';
import '../../data/models/user_model.dart';
import '../providers/user_provider.dart';

class HomeHeaderWidget extends ConsumerWidget {
  const HomeHeaderWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(currentUserProvider);

    return userAsync.when(
      data: (user) {
        if (user == null) return const SizedBox.shrink();

        return StaggeredEntrance(
          index: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.max,
            children: [
              SizedBox(width: 15.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome back',
                      style: TextStyleHelper.textStyle14(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      user.fullName,
                      style: TextStyleHelper.textStyle18(
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () => context.push(AppRoutePaths.profile),
                child: CircleAvatar(
                  radius: 24.r,
                  backgroundColor: AppColors.primaryLight,
                  backgroundImage: _getAvatarProvider(user),
                  child: _getAvatarProvider(user) == null
                      ? Text(
                          user.fullName.isNotEmpty
                              ? user.fullName[0].toUpperCase()
                              : 'U',
                          style: TextStyleHelper.textStyle16(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                      : null,
                ),
              ),
            ],
          ),
        );
      },
      loading: () => const HomeHeaderSkeleton(),
      error: (error, stack) => const HomeHeaderError(),
    );
  }

  ImageProvider? _getAvatarProvider(UserModel user) {
    if (user.userAvatar != null && user.userAvatar!.isNotEmpty) {
      return CachedNetworkImageProvider(user.userAvatar!);
    }
    return null;
  }
}

class HomeHeaderSkeleton extends StatelessWidget {
  const HomeHeaderSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(width: 100.w, height: 14.h, color: Colors.grey[300]),
            SizedBox(height: 8.h),
            Container(width: 120.w, height: 24.h, color: Colors.grey[300]),
          ],
        ),
        CircleAvatar(radius: 20.r, backgroundColor: Colors.grey[300]),
      ],
    );
  }
}

class HomeHeaderError extends StatelessWidget {
  const HomeHeaderError({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          "Welcome!",
          style: TextStyleHelper.textStyle24(fontWeight: FontWeight.bold),
        ),
        SizedBox(width: 10.w),
        const Icon(Icons.error_outline, color: Colors.red),
      ],
    );
  }
}
