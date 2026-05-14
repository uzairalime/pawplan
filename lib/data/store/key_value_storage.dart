import 'dart:convert';

import 'package:get/get.dart' hide Trans;
import 'package:hive_ce/hive.dart';
import 'package:pawplan/utils/app_path.dart';
import 'package:pawplan/utils/log.dart';

class StorageKeys {
  static const String userId = 'userId';
  static const String inviteToken = 'inviteToken';
  static const String resetPasswordToken = 'resetPasswordToken';
  static const String inviteType = 'inviteType';
  static const String currentUserRole = 'currentUserRole';
  //
  static const String userRole = 'userRole';
  static const String userRoles = 'userRoles';
  static const String accessToken = 'accessToken';
  static const String commmunityId = 'commmunityId';
  static const String refreshToken = 'refreshToken';
  static const String isProfileSet = 'isProfileSet';
  static const String isDocumentUploaded = 'isDocumentUploaded';
  static const String isVerified = 'isVerified';
  // static const String isUserCompletelyVerified = 'isUserCompletelyVerified';
  static const String userCreatedAt = 'userCreatedAt';
  static const String isViewOnBoarding = 'isViewOnBoarding';
  static const String inviteCode = 'inviteCode';
  static const String isPrimaryUser = 'isPrimaryUser';
  static const String isAdmin = 'isAdmin';
  static const String adminInviteCode = 'adminInviteCode';
  static const String isFreeTrialActive = 'isFreeTrialActive';
  static const String isNummberVerified = 'isNumberVerified';
  static const String userVerificationStatus = 'userVerificationStatus';
  static const String userRejectionReason = 'userRejectionReason';
  static const String rememberedEmail = 'rememberedEmail';
  static const String rememberedPassword = 'rememberedPassword';
  static const String rememberCredentials = 'rememberCredentials';
  static const String rememberedTeacherEmail = 'rememberedTeacherEmail';
  static const String rememberedTeacherPassword = 'rememberedTeacherPassword';
  static const String rememberTeacherCredentials = 'rememberTeacherCredentials';
  static const String rememberedStudentEmail = 'rememberedStudentEmail';
  static const String rememberedStudentPassword = 'rememberedStudentPassword';
  static const String rememberStudentCredentials = 'rememberStudentCredentials';
  static const String rememberedParentEmail = 'rememberedParentEmail';
  static const String rememberedParentPassword = 'rememberedParentPassword';
  static const String rememberParentCredentials = 'rememberParentCredentials';
  static const String pendingAuthEmail = 'pendingAuthEmail';
}

class UserRoles {
  static const String communityAdmin = 'community_admin';
  static const String communityMember = 'community_member';
}

class KeyValueStorage {
  static final KeyValueStorage _instance = KeyValueStorage._internal();

  KeyValueStorage._internal();

  factory KeyValueStorage() {
    return _instance;
  }

  late Box<dynamic> _box;

  Future<void> initializeBox(String name, {bool useMemory = false}) async {
    if (!useMemory) {
      _box = await Hive.openBox<dynamic>(
        name,
        path: useMemory ? null : (await AppPath.getDatabaseDirectory()).path,
      );
    }
    Log.info('Finished initializing "["$name"]" storage');
  }

  //Resets on logout
  Future<void> reset() async {
    if (_box.isOpen) _box.clear();
  }

  /// Clears session data while preserving selected non-session preferences.
  ///
  /// When remember-credentials is enabled, saved login credentials are kept
  /// across logout so the login form can be prefilled.
  Future<void> clear() async {
    if (!_box.isOpen) return;

    // Always keep onboarding completion state across logout.
    final preserved = <String, dynamic>{
      StorageKeys.isViewOnBoarding: _box.get(StorageKeys.isViewOnBoarding),
    };

    _preserveRememberedCredentials(
      preserved: preserved,
      rememberKey: StorageKeys.rememberCredentials,
      emailKey: StorageKeys.rememberedEmail,
      passwordKey: StorageKeys.rememberedPassword,
    );
    _preserveRememberedCredentials(
      preserved: preserved,
      rememberKey: StorageKeys.rememberTeacherCredentials,
      emailKey: StorageKeys.rememberedTeacherEmail,
      passwordKey: StorageKeys.rememberedTeacherPassword,
    );
    _preserveRememberedCredentials(
      preserved: preserved,
      rememberKey: StorageKeys.rememberStudentCredentials,
      emailKey: StorageKeys.rememberedStudentEmail,
      passwordKey: StorageKeys.rememberedStudentPassword,
    );
    _preserveRememberedCredentials(
      preserved: preserved,
      rememberKey: StorageKeys.rememberParentCredentials,
      emailKey: StorageKeys.rememberedParentEmail,
      passwordKey: StorageKeys.rememberedParentPassword,
    );

    await _box.clear();

    // Restore only approved non-session keys.
    for (final entry in preserved.entries) {
      if (entry.value != null) {
        await _box.put(entry.key, entry.value);
      }
    }
  }

  /// Preserves one role-specific remembered-credential set during logout.
  void _preserveRememberedCredentials({
    required Map<String, dynamic> preserved,
    required String rememberKey,
    required String emailKey,
    required String passwordKey,
  }) {
    final shouldRemember = _box.get(rememberKey, defaultValue: false) as bool;
    if (!shouldRemember) {
      return;
    }

    preserved[rememberKey] = true;
    preserved[emailKey] = _box.get(emailKey);
    preserved[passwordKey] = _box.get(passwordKey);
  }

  void clearKeyValue(String key) {
    if (!containsKey(key)) return;
    _box.delete(key);
  }

  void saveStringSync(String key, String? value) {
    saveString(key, value)
        .catchError((err) {
          Log.error(
            "Failed to save string to local storage ($key=$value)",
            err,
          );
          return false;
        })
        .then((value) {
          //
        });
  }

  Future<bool> saveString(String key, String? value) async {
    try {
      await _box.put(key, value);
      return true;
    } catch (e) {
      Get.snackbar(
        'Error',
        "Failed To Save In Storage",
        duration: const Duration(milliseconds: 500),
      );
      return false;
    }
  }

  /// Doesn't have to be awaited -- Hive will store value straight away synchronously
  Future<bool> saveBool(String key, bool value, {Box? customBox}) async {
    try {
      final box = customBox ?? _box;
      await box.put(key, value);
      return true;
    } catch (e) {
      Get.snackbar(
        'Error',
        "Failed To Save In Storage",
        duration: const Duration(milliseconds: 500),
      );
      return false;
    }
  }

  /// Doesn't have to be awaited -- Hive will store value straight away synchronously
  Future<bool> saveMap(String key, Map<String, dynamic> value) async {
    String jsonString;
    try {
      jsonString = jsonEncode(value);
      await _box.put(key, jsonString);
      return true;
    } catch (e) {
      Get.snackbar(
        'Error',
        "Failed To Save In Storage",
        duration: const Duration(milliseconds: 500),
      );
      return false;
    }
  }

  Future<bool> saveStringList(String key, List<String> values) async {
    try {
      await _box.put(key, values);
      return true;
    } catch (e) {
      Get.snackbar(
        'Error',
        "Failed To Save In Storage",
        duration: const Duration(milliseconds: 500),
      );
      return false;
    }
  }

  bool retrieveBool(String key, [bool defaultValue = false]) {
    bool value = _box.get(key, defaultValue: defaultValue) as bool;
    return value;
  }

  String? retrieveString(String key) {
    String? value = _box.get(key) as String?;
    return value;
  }

  Map<String, dynamic>? retrieveMap(String key) {
    String? json = _box.get(key) as String?;
    if (json == null) return null;
    Map<String, dynamic> jsonMap = jsonDecode(json);
    return jsonMap;
  }

  List<String> retrieveStringList(String key) {
    final dynamic value = _box.get(key);
    if (value is List) {
      return value.whereType<String>().toList();
    }
    return const <String>[];
  }

  bool containsKey(String key) => _box.containsKey(key);
}
