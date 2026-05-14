import 'package:pawplan/data/repositories/base/repository_barrel.dart';
import 'package:pawplan/data/store/key_value_storage.dart';
import 'package:dio/dio.dart';

class LogoutInterceptor extends Interceptor {
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) async {
    if (response.statusCode == 498) {
      await _handleLogout();
    }

    handler.next(response);
  }

  Future<void> _handleLogout() async {
    final token = KeyValueStorage().retrieveString(StorageKeys.accessToken);
    if (token != null && token.isNotEmpty) {
      await KeyValueStorage().clear();
      await AppRepositoryBarrel().resetAll();
      // NavigationHelper.removeAllAndNavigateTo(Routes.onboardingScreen);
    }
  }
}
