import 'package:pawplan/core/base/base_controller.dart';
import 'package:pawplan/core/navigation/navigation_helper.dart';
import 'package:pawplan/core/navigation/routes.dart';

class WelcomeController extends BaseController {
  void startTraining() {
    NavigationHelper.removeAllAndNavigateTo(Routes.home);
  }
}
