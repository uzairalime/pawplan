
class RoleNavigationHelper {
  static bool isAdminRole(String role) {
    final lower = role.toLowerCase();
    return lower == 'super admin' || lower == 'school admin';
  }

  // static void navigateAfterLogin(String role) {
  //   if (isAdminRole(role)) {
  //     NavigationHelper.removeAllAndNavigateTo(Routes.adminWebRedirectScreen);
  //   } else {
  //     NavigationHelper.removeAllAndNavigateTo(Routes.studentDashboardScreen);
  //   }
  // }

  /// Navigate after login using the role decoded from the stored JWT token.
  // static void navigateAfterLoginFromToken() {
  //   final tokenStorage = Get.find<TokenStorage>();
  //   final token = tokenStorage.getAccessToken();
  //   if (token == null) {
  //     NavigationHelper.removeAllAndNavigateTo(Routes.dashboardScreen);
  //     return;
  //   }

  //   final role = JwtParser.getRole(token);
  //   navigateAfterLogin(role);
  // }
}
