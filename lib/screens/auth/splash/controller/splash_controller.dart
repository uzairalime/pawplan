import 'package:get/get.dart';
import 'package:pawplan/core/navigation/navigation_helper.dart';
import 'package:pawplan/core/navigation/routes.dart';

class SplashController extends GetxController {
  static const Duration splashDuration = Duration(seconds: 3);

  @override
  void onReady() {
    super.onReady();
    _navigateToNextScreen();
  }

  Future<void> _navigateToNextScreen() async {
    await Future<void>.delayed(splashDuration);

    // if (isClosed) return;

    NavigationHelper.removeAllAndNavigateTo(Routes.onboardingScreen);
  }
}
