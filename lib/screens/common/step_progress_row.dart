import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pawplan/core/theme/theme_manager.dart';

class StepProgressRow extends StatelessWidget {
  final int totalSteps;
  final int currentStep;

  const StepProgressRow({
    super.key,
    required this.totalSteps,
    required this.currentStep,
  });

  @override
  Widget build(BuildContext context) {
    final int safeTotalSteps = totalSteps < 1 ? 1 : totalSteps;
    final int safeCurrentStep = currentStep.clamp(1, safeTotalSteps);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(safeTotalSteps, (index) {
        final int step = index + 1;
        final bool isCompleted = step < safeCurrentStep;
        final bool isCurrent = step == safeCurrentStep;

        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _ProgressStep(
              color: isCompleted
                  ? ThemeManager.authSuccessColor
                  : isCurrent
                  ? ThemeManager.primaryColor
                  : ThemeManager.authProgressMutedColor,
              isCurrent: isCurrent,
              child: isCompleted
                  ? const Icon(
                      Icons.check_rounded,
                      color: ThemeManager.authTitleColor,
                    )
                  : isCurrent
                  ? Icon(
                      Icons.pets_rounded,
                      color: ThemeManager.authTitleColor,
                      size: 18.sp,
                    )
                  : Text('$step'),
            ),
            if (step != safeTotalSteps)
              _ProgressLine(
                color: step < safeCurrentStep
                    ? ThemeManager.authSuccessColor
                    : ThemeManager.authProgressMutedColor,
              ),
          ],
        );
      }),
    );
  }
}

class _ProgressStep extends StatelessWidget {
  final Color color;
  final Widget child;
  final bool isCurrent;

  const _ProgressStep({
    required this.color,
    required this.child,
    required this.isCurrent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 35.w,
      height: 35.w,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: isCurrent
            ? const [
                BoxShadow(
                  color: Color(0x33FFB300),
                  blurRadius: 14,
                  offset: Offset(0, 5),
                ),
              ]
            : null,
      ),
      child: DefaultTextStyle(
        style: TextStyle(
          color: ThemeManager.authMutedTextColor,
          fontSize: 14.sp,
          fontWeight: FontWeight.w700,
        ),
        child: IconTheme(
          data: IconThemeData(size: 16.sp),
          child: child,
        ),
      ),
    );
  }
}

class _ProgressLine extends StatelessWidget {
  final Color color;

  const _ProgressLine({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 25.w,
      height: 2.h,
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      color: color,
    );
  }
}
