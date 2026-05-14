import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:flutter/services.dart';
import 'package:pawplan/data/store/key_value_storage.dart';
import 'package:pawplan/utils/log.dart';

class AppLinksDeepLink {
  AppLinksDeepLink._privateConstructor();

  static final AppLinksDeepLink _instance =
      AppLinksDeepLink._privateConstructor();

  static AppLinksDeepLink get instance => _instance;

  final AppLinks _appLinks = AppLinks();
  StreamSubscription<Uri>? _linkSubscription;
  final KeyValueStorage keyValueStorage = KeyValueStorage();

  Future<void> initDeepLinks() async {
    try {
      // Check initial link if app was in cold state (terminated)
      final appLink = await _appLinks.getInitialLink();
      if (appLink != null) {
        await _extractTokenFromUrl(appLink);
      }

      // Handle link when app is in warm state (front or background)
      _linkSubscription = _appLinks.uriLinkStream.listen(
        (uri) async {
          await _extractTokenFromUrl(uri);
        },
        onError: (err) {},
        onDone: () {
          _linkSubscription?.cancel();
        },
      );
    } on MissingPluginException catch (e, s) {
      Log.error('Deep link plugin not initialized', e, s);
    }
  }
  // final invitePaths = {
  //     '/faculty/invite': 'faculty',
  //     '/faculty/invite/accept': 'faculty',
  //     '/student/invite': 'student',
  //     '/student/invite/accept': 'student',
  //     '/parent/invite': 'guardian',
  //     '/parent/invite/accept': 'guardian',
  //   };
  //   if (invitePaths.containsKey(uri.path)) {
  //     final token = uri.queryParameters['token'];
  //     final inviteType = invitePaths[uri.path];

  //     if (token != null && token.isNotEmpty) {
  //       _deepLinkHandled = true;
  //       Future.delayed(const Duration(milliseconds: 100), () {
  //         Get.offAllNamed(
  //           Routes.inviteAcceptanceScreen,
  //           arguments: {'token': token, 'type': inviteType},
  //         );
  //       });
  //     }
  //   }

  Future<void> _extractTokenFromUrl(Uri uri) async {
    try {
      final segments = uri.pathSegments;
      final token = uri.queryParameters['token'];
      final invitePaths = {
        '/faculty/invite': 'faculty',
        '/faculty/invite/accept': 'faculty',
        '/student/invite': 'student',
        '/student/invite/accept': 'student',
        '/parent/invite': 'guardian',
        '/parent/invite/accept': 'guardian',
      };

      if (segments.contains('invite')) {
        final inviteType = _extractInviteTypeFromPath(segments, invitePaths);

        if (token != null && token.isNotEmpty) {
          await keyValueStorage.saveString(StorageKeys.inviteToken, token);
          await keyValueStorage.saveString(StorageKeys.inviteType, inviteType);

          final accessToken = keyValueStorage.retrieveString(
            StorageKeys.accessToken,
          );
          print('Access token on deep link: $accessToken');
          if (accessToken == null || accessToken.isEmpty) {
            keyValueStorage.clearKeyValue(StorageKeys.resetPasswordToken);
            // NavigationHelper.removeAllAndNavigateTo(
            //   Routes.inviteAcceptanceScreen,
            //   arguments: {'token': token, 'type': inviteType},
            // );
          }
          return;
        }
        return;
      }
      if (segments.contains('reset-password')) {
        if (token != null && token.isNotEmpty) {
          keyValueStorage.clearKeyValue(StorageKeys.inviteToken);
          keyValueStorage.clearKeyValue(StorageKeys.inviteType);
          await keyValueStorage.saveString(
            StorageKeys.resetPasswordToken,
            token,
          );
          print('Reset password token saved: $token');
          return;
        }
        return;
      }

      if (segments.contains('admin')) {
        if (segments.last.isNotEmpty) {
          await keyValueStorage.saveString(
            StorageKeys.adminInviteCode,
            segments.last,
          );
          return;
        }
        return;
      }
      print('URI QUERY PARAMETERS: ${uri.queryParameters}');

      final refCode = uri.queryParameters['ref'];
      final type = uri.queryParameters['type'];
      final id = uri.queryParameters['id'];

      if (refCode != null && refCode.isNotEmpty) {
        // await keyValueStorage.saveString(StorageKeys.referralCode, refCode);
      }

      if (type == 'art' && id != null && id.isNotEmpty) {
        // await keyValueStorage.saveString(StorageKeys.pendingArtId, id);
        // await keyValueStorage.saveString(StorageKeys.shareLinkType, type);
      }
    } catch (e, s) {
      Log.error('Deep link parse error', e, s);
    }
  }

  String? _extractInviteTypeFromPath(
    List<String> segments,
    Map<String, String> invitePaths,
  ) {
    // Keep compatibility with current fixed-path mappings.
    final normalizedPath = '/${segments.join('/')}';
    final mappedType = invitePaths[normalizedPath];
    if (mappedType != null) return mappedType;

    final inviteIndex = segments.indexOf('invite');
    if (inviteIndex > 0) {
      final rawType = segments[inviteIndex - 1].toLowerCase();
      if (rawType == 'parent') return 'guardian';
      return rawType;
    }

    return null;
  }
}
