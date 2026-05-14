import 'package:pawplan/hive_registrar.g.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:pawplan/utils/app_path.dart';
import 'package:pawplan/utils/log.dart';

class HiveHelper {
  /// You can only register adapters once, so keep track
  bool hiveInitialized = false;
  static final HiveHelper _instance = HiveHelper._internal();

  HiveHelper._internal();
  factory HiveHelper() => _instance;

  /// Creates folders -- can this crash?
  Future<void> initFlutter() async {
    // I think this is retryable
    await AppPath.createStorageDirectory();
    await Hive.initFlutter(AppPath.getStorageRelativePath());
    // Subdirectory for database-specific
    await AppPath.createDatabaseDirectory();
  }

  /// Initialises adapters
  /// If adapters conflict that's not a db issue but a code issue
  Future<void> registerAdapters() async {
    if (hiveInitialized) {
      Log.warning("Hive already initialized -- aborting");
      return;
    }
    Hive.registerAdapters();
    hiveInitialized = true;
  }

  static Future<void> onHiveError(HiveError error) async {
    Log.info("Trying to delete the whole database because of HiveError");
    await HiveHelper.deleteWholeDatabase();
    Log.info("Finished deleting the whole database");
  }

  static Future<void> deleteWholeDatabase() async {
    final dir = await AppPath.getDatabaseDirectory();
    if (dir.existsSync()) {
      try {
        await dir.delete(recursive: true);
      } catch (err, stack) {
        Log.error("Error while clearing database - I give up", stack);
      }
    } else {
      Log.info("Database path didn't exist, nothing to do");
    }
  }
}
