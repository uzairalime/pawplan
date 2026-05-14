import 'package:pawplan/core/app_endpoints/app_endpoints.dart';
import 'package:pawplan/data/models/data_models/api_response/api_response.dart';
import 'package:pawplan/data/models/data_models/auth_tokens/auth_tokens.dart';
import 'package:pawplan/data/providers/api/base/base_api_provider.dart';
import 'package:pawplan/data/store/key_value_storage.dart';
import 'package:pawplan/utils/log.dart';

class TokenApiProvider extends BaseApiProvider {
  TokenApiProvider._internal();

  static final TokenApiProvider _instance = TokenApiProvider._internal();

  factory TokenApiProvider() => _instance;

  final KeyValueStorage keyValueStorage = KeyValueStorage();

  /// Simple access token refresh - no complex error handling
  /// RefreshTokenInterceptor handles 401/498 HTTP status codes
  /// LogoutInterceptor handles 440 response body codes

  Future<ApiResponse<RefreshToken>> refreshAccessToken() async {
    final refreshToken = keyValueStorage.retrieveString(
      StorageKeys.refreshToken,
    );

    if (refreshToken == null || refreshToken.isEmpty) {
      Log.error("No refresh token found in storage");
      throw Exception("No refresh token found in storage");
    }

    try {
      final ApiResponse<RefreshToken> response =
          await postRequest<RefreshToken>(
        AuthEndpoints.refreshToken,
        data: {"refreshToken": refreshToken},
      );

      if (!response.success || response.data == null) {
        Log.error("Invalid refresh token response");
        throw Exception("Invalid refresh token response");
      }

      final refreshData = response.data!;

      /// Save tokens in storage
      await keyValueStorage.saveString(
        StorageKeys.accessToken,
        refreshData.tokens.accessToken,
      );

      await keyValueStorage.saveString(
        StorageKeys.refreshToken,
        refreshData.tokens.refreshToken,
      );

      Log.info("Access token successfully refreshed");

      return ApiResponse<RefreshToken>(
        success: response.success,
        data: refreshData,
        message: response.message,
        code: response.code,
      );
    } catch (e, st) {
      Log.error("Access token refresh API call failed", e, st);
      rethrow;
    }
  }
}
