import 'dart:io';

import 'package:path_provider/path_provider.dart';

/// For Android Auto Backup dirs see https://developer.android.com/guide/topics/data/autobackup#Files
/// Different Flutter directories https://pub.dev/documentation/path_provider/latest/path_provider/getApplicationDocumentsDirectory.html
/// Android Path Cheat sheet https://gist.github.com/granoeste/5574148
/// Android (some paths seem to differ from docs):
/// getApplicationDocumentsDirectory() -> /data/user/0/app/app_flutter
/// Use only for android and IOS
class AppPath {
  /// Does not create file
  static Future<String> getLogFilePath() async {
    final directory = await getApplicationDocumentsDirectory();
    return '${directory.path}/log.txt';
  }

  /// Android seems to have getDatabasePath but that's not used here
  static Future<Directory> getDatabaseDirectory() async {
    final base = await getApplicationDocumentsDirectory();
    final dbDirectory = Directory(
      '${base.path}/$_storageRelativePath/$_databaseDirectoryName',
    );
    return dbDirectory;
  }

  /// Home for all hive boxes
  static String get _storageRelativePath => 'storage';

  /// /hive/db is where all database-specific boxes are stored
  static String get _databaseDirectoryName => 'db';

  static Future<Directory> createDatabaseDirectory() async {
    final base = await getApplicationDocumentsDirectory();
    final dbDirectory = Directory(
      '${base.path}/$_storageRelativePath/$_databaseDirectoryName',
    );
    await dbDirectory.create(recursive: true);
    return dbDirectory;
  }

  /// Relative to AppDocumentsDirectory
  static String getStorageRelativePath() => _storageRelativePath;

  /// Relative to AppDocumentsDirectory
  static String getDatabaseRelativePath() =>
      '$_storageRelativePath/$_databaseDirectoryName';

  static Future<Directory> createStorageDirectory() async {
    final base = await getApplicationDocumentsDirectory();
    final dbDirectory = Directory('${base.path}/$_storageRelativePath');
    await dbDirectory.create(recursive: true);
    return dbDirectory;
  }

  /// Returns public downloads path when available on platform.
  static Future<String?> getDownloadsPath() async {
    if (Platform.isAndroid) {
      final directory = Directory('/storage/emulated/0/Download');
      if (await directory.exists()) {
        return directory.path;
      }
      try {
        await directory.create(recursive: true);
        return directory.path;
      } catch (_) {
        return null;
      }
    } else if (Platform.isIOS) {
      final appDocumentsDirectory = await getApplicationDocumentsDirectory();
      final directory = Directory('${appDocumentsDirectory.path}/downloads');
      await directory.create(recursive: true);
      return directory.path;
    } else {
      final directory = await getDownloadsDirectory();
      if (directory == null) return null;
      await directory.create(recursive: true);
      return directory.path;
    }
  }

  /// Returns a best-effort user-visible downloads directory with safe fallbacks.
  static Future<Directory> createPreferredDownloadsDirectory() async {
    if (Platform.isAndroid) {
      final Directory? standardDownloads = await getDownloadsDirectory();
      if (standardDownloads != null) {
        await standardDownloads.create(recursive: true);
        return standardDownloads;
      }

      final Directory publicDownloads = Directory(
        '/storage/emulated/0/Download',
      );
      if (await publicDownloads.exists()) {
        return publicDownloads;
      }
      try {
        await publicDownloads.create(recursive: true);
        return publicDownloads;
      } catch (_) {
        // Fall through to app-specific directory.
      }

      final Directory? externalDirectory = await getExternalStorageDirectory();
      if (externalDirectory != null) {
        final Directory appExternalDownloads = Directory(
          '${externalDirectory.path}/downloads',
        );
        await appExternalDownloads.create(recursive: true);
        return appExternalDownloads;
      }
    }

    final Directory? standardDownloads = await getDownloadsDirectory();
    if (standardDownloads != null) {
      await standardDownloads.create(recursive: true);
      return standardDownloads;
    }

    final Directory storageDirectory = await createStorageDirectory();
    final Directory fallbackDownloads = Directory(
      '${storageDirectory.path}/downloads',
    );
    await fallbackDownloads.create(recursive: true);
    return fallbackDownloads;
  }

  static Future<Directory> getAppTemporaryDirectory() async {
    return getTemporaryDirectory();
  }
}
