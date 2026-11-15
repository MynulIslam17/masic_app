import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:masic_generation/core/enums/loading_state.dart';
import 'package:masic_generation/core/routes/app_routes.dart';
import 'package:masic_generation/core/theme/app_colors.dart';
import 'package:masic_generation/core/utils/assets_path/assets.gen.dart';
import 'package:masic_generation/core/widgets/empty_data_widget.dart';
import 'package:masic_generation/core/widgets/widgets.dart';
import 'package:masic_generation/features/home/presentation/controllers/home_controller.dart';
import 'package:masic_generation/features/auth/presentation/controller/auth_controller.dart';
import 'package:masic_generation/features/home/presentation/widgets/home_content.dart';
import 'package:masic_generation/features/home/presentation/widgets/home_simmer.dart';
import 'package:masic_generation/core/widgets/localized_name_text.dart';
import 'package:masic_generation/features/profile/data/models/user_model.dart';
import 'package:masic_generation/features/profile/presentation/controllers/profile_controller.dart';
import 'package:masic_generation/features/translation/presentation/controller/translation_controller.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = HomeController.to;
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              actions: [
                Padding(
                  padding: EdgeInsetsDirectional.only(end: 16.w),
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => Get.toNamed(AppRoutes.notificationScreen),
                    child: Assets.icons.noti.svg(),
                  ),
                ),
              ],
              expandedHeight: 110.h,
              floating: false,
              pinned: true,
              elevation: 0,
              scrolledUnderElevation: 0,
              title: Builder(
                builder: (context) {
                  final settings = context
                      .dependOnInheritedWidgetOfExactType<
                        FlexibleSpaceBarSettings
                      >();
                  final isCollapsed = settings?.isScrolledUnder ?? false;
                  return Obx(() {
                    TranslationController.to.currentLanguage.value;
                    final userData = ProfileController.to.userData;
                    final authUser = AuthController.to.cachedUser;
                    final name = userData?.name ?? authUser?.name;
                    final arabicName =
                        userData?.arabicName ?? authUser?.arabicName;
                    final hasName = (name?.trim().isNotEmpty ?? false) ||
                        (arabicName?.trim().isNotEmpty ?? false);
                    final roleLabel = UserModel.roleLabelOf(
                      userData?.role ?? authUser?.role,
                    );
                    final titleColor = isCollapsed
                        ? AppColors.primaryColor
                        : Colors.white;
                    return Row(
                      children: [
                        CustomNetworkImage(
                          boxShape: BoxShape.circle,
                          height: 42.r,
                          width: 42.r,
                          imageUrl: userData?.profileImage,
                          fallbackAsset: Assets.images.profile.image(),
                        ),
                        SizedBox(width: 8.w),
                        Flexible(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (hasName)
                                LocalizedNameText(
                                  name: name,
                                  arabicName: arabicName,
                                  fontSize: 14.sp,
                                  color: titleColor,
                                  textAlign: TextAlign.start,
                                )
                              else if (roleLabel != null)
                                CustomText(
                                  text: roleLabel,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                  color: titleColor,
                                  textAlign: TextAlign.start,
                                ),
                              CustomText(
                                color: titleColor,
                                textAlign: TextAlign.start,
                                text: hasName && roleLabel != null
                                    ? roleLabel
                                    : 'Welcome to MASIC Generation',
                                fontSize: 10.sp,
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  });
                },
              ),
              backgroundColor: AppColors.bgColor,
              flexibleSpace: FlexibleSpaceBar(
                titlePadding: EdgeInsets.only(left: 16.w, bottom: 60.h),
                background: Stack(
                  children: [
                    Positioned.fill(
                      child: Obx(
                         () {
                          return CustomNetworkImage(
                            height: 110.h,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            imageUrl: controller.bannerUrl,
                            fallbackAsset: Assets.images.homeBanner.image(
                              fit: BoxFit.cover,
                            ),
                          );
                        }
                      ),
                    ),
                    Positioned(
                      right: -40.w,
                      bottom: -24.h,
                      child: Assets.images.bannerDesign.image(
                        fit: BoxFit.cover,
                        width: 405.w,
                        height: 251.h,
                      ),
                    ),

                    Positioned(
                      bottom: -2,
                      left: 0,
                      right: 0,
                      child: CustomContainer(
                        topLeftRadius: 33.r,
                        topRightRadius: 33.r,
                        height: 36.h,
                        linearColors: List.generate(
                          31,
                          (i) => AppColors.bgColor.withOpacity((70 + i) / 100),
                        ),

                        child: Obx(
                           () {
                             if(controller.announcements.isEmpty) return SizedBox();
                            return CustomText(
                              top: 12.h,
                              left: 20.w,
                              right: 20.w,
                              textAlign: TextAlign.start,
                              color: AppColors.primaryColor,
                              text: 'Announcement',
                              fontSize: 16.sp,
                            );
                          }
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ];
        },
        body: Obx(() {
          switch (controller.loadingState) {
            case LoadingState.initial:
            case LoadingState.loading:
              return HomeShimmer();
            case LoadingState.offline:
            case LoadingState.error:
              return EmptyDataWidget(
                message: 'Failed to load data. Please try again.',
                onRefresh: () async => await controller.refresh(),
              );

            case LoadingState.loaded:
              return HomeContent();
          }
        }),
      ),
    );
  }
}
