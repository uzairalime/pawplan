import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pawplan/core/app_assets/assets.gen.dart';
import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/screens/common/base_scaffold.dart';
import 'package:pawplan/utils/form_validations.dart';
import 'package:pawplan/screens/common/custom_text_button.dart';
import 'package:pawplan/screens/common/custom_text_field.dart';
import 'package:pawplan/screens/auth/onboardingscreen/controller/onboarding_controller.dart';

class OnboardingScreen extends StatelessWidget {
  static const String routeName = '/onboardingScreen';

  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final OnboardingController controller = Get.find<OnboardingController>();

    return BaseScaffold(
      backgroundColor: ThemeManager.authScaffoldBackground,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              ThemeManager.authBackgroundTop,
              ThemeManager.authBackgroundMiddle,
              ThemeManager.authBackgroundBottom,
            ],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: responsiveWidth(24)),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Column(
                    children: [
                      SizedBox(height: responsiveHeight(86)),
                      const _PawLogo(),
                      SizedBox(height: responsiveHeight(26)),
                      Text(
                        'Pawsitive Growth',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                              color: ThemeManager.authTitleColor,
                              fontSize: responsiveFontSize(34),
                              fontWeight: FontWeight.w800,
                              height: 1.05,
                            ),
                      ),
                      SizedBox(height: responsiveHeight(16)),
                      Text(
                        'Start Your Journey',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: ThemeManager.authBodyColor,
                          fontSize: responsiveFontSize(16),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: responsiveHeight(44)),
                      _EmailCard(controller: controller),
                      SizedBox(height: responsiveHeight(42)),
                      const _TrustedByPill(),
                      SizedBox(height: responsiveHeight(58)),
                      const _BottomMark(),
                      SizedBox(height: responsiveHeight(28)),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _PawLogo extends StatelessWidget {
  const _PawLogo();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: responsiveWidth(70),
      height: responsiveWidth(70),
      decoration: BoxDecoration(
        color: ThemeManager.primaryColor,
        borderRadius: BorderRadius.circular(responsiveRadius(20)),
        boxShadow: [
          BoxShadow(
            color: ThemeManager.primaryColor.withValues(alpha: 0.13),
            blurRadius: 24,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Icon(
        Icons.pets_rounded,
        color: ThemeManager.authLogoIconColor,
        size: responsiveFontSize(38),
      ),
    );
  }
}

class _EmailCard extends StatelessWidget {
  const _EmailCard({required this.controller});

  final OnboardingController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        responsiveWidth(20),
        responsiveHeight(20),
        responsiveWidth(20),
        responsiveHeight(24),
      ),
      decoration: BoxDecoration(
        color: ThemeManager.whiteColor,
        borderRadius: BorderRadius.circular(responsiveRadius(24)),
        boxShadow: [
          BoxShadow(
            color: ThemeManager.secondaryColor.withValues(alpha: 0.06),
            blurRadius: 28,
            offset: Offset(0, 14),
          ),
        ],
      ),
      child: Form(
        key: controller.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'EMAIL ADDRESS',
              style: TextStyle(
                color: ThemeManager.authLabelColor,
                fontSize: responsiveFontSize(11),
                fontWeight: FontWeight.w800,
              ),
            ),
            SizedBox(height: responsiveHeight(8)),
            SizedBox(
              height: responsiveHeight(74),
              child: CustomTextField(
                hint: 'hello@pawsitive.com',
                controller: controller.emailController,
                textInputType: TextInputType.emailAddress,
                prefixIcon: Icons.mail_outline_rounded,
                contentPadding: EdgeInsets.symmetric(
                  vertical: responsiveHeight(14),
                ),
                validator: emailValidator,
                onFieldSubmitted: (_) => controller.getStarted(),
              ),
            ),
            Obx(
              () => CustomTextButton(
                btnText: 'Continue',
                suffixIconData: Icons.arrow_forward_rounded,
                btnOnTap: controller.getStarted,
                loading: controller.isSubmitting.value,
              ),
            ),
            // SizedBox(height: responsiveHeight(26)),
            // Divider(
            //   color: ThemeManager.authDividerColor,
            //   height: responsiveHeight(1),
            // ),
            //   SizedBox(height: responsiveHeight(26)),
            //   Center(
            //     child: RichText(
            //       textAlign: TextAlign.center,
            //       text: TextSpan(
            //         style: TextStyle(
            //           color: ThemeManager.authCaptionColor,
            //           fontSize: responsiveFontSize(12),
            //           fontWeight: FontWeight.w700,
            //           fontFamily: ThemeManager.fontFamily,
            //         ),
            //         children: const [
            //           TextSpan(text: "Don't have an account? "),
            //           TextSpan(
            //             text: 'Join the pack',
            //             style: TextStyle(color: ThemeManager.authAccentTextColor),
            //           ),
            //         ],
            //       ),
            //     ),
            //   ),
          ],
        ),
      ),
    );
  }
}

class _TrustedByPill extends StatelessWidget {
  const _TrustedByPill();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: responsiveHeight(43),
      padding: EdgeInsets.symmetric(horizontal: responsiveWidth(22)),
      decoration: BoxDecoration(
        color: ThemeManager.authTrustedBackground,
        borderRadius: BorderRadius.circular(responsiveRadius(24)),
        border: Border.all(color: ThemeManager.authTrustedBorderColor),
      ),
      child: Row(
        children: [
          SizedBox(
            width: responsiveWidth(68),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                _Avatar(
                  left: 0,
                  image: Assets.images.pngIcons.demoAvatar.provider(),
                ),
                _Avatar(
                  left: 22,
                  image: Assets.images.pngIcons.teacherAvatar.provider(),
                ),
                Positioned(
                  left: responsiveWidth(44),
                  top: responsiveHeight(8),
                  child: Container(
                    width: responsiveWidth(28),
                    height: responsiveWidth(28),
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: ThemeManager.authSuccessColor,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '+2k',
                      style: TextStyle(
                        color: ThemeManager.authSuccessTextColor,
                        fontSize: responsiveFontSize(9),
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: responsiveWidth(22)),
          Expanded(
            child: Text(
              'Trusted by 2,000+ dog\nowners',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: ThemeManager.authBodyColor,
                fontSize: responsiveFontSize(12),
                fontWeight: FontWeight.w800,
                height: 1.15,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.left, required this.image});

  final double left;
  final ImageProvider image;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: responsiveWidth(left),
      top: responsiveHeight(8),
      child: Container(
        width: responsiveWidth(28),
        height: responsiveWidth(28),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: ThemeManager.whiteColor,
            width: responsiveWidth(2),
          ),
          image: DecorationImage(image: image, fit: BoxFit.cover),
        ),
      ),
    );
  }
}

class _BottomMark extends StatelessWidget {
  const _BottomMark();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.local_florist_outlined,
          color: ThemeManager.authDecorationColor,
          size: responsiveFontSize(18),
        ),
        SizedBox(width: responsiveWidth(8)),
        Container(
          width: responsiveWidth(42),
          height: responsiveHeight(4),
          decoration: BoxDecoration(
            color: ThemeManager.authDecorationColor,
            borderRadius: BorderRadius.circular(responsiveRadius(999)),
          ),
        ),
      ],
    );
  }
}
