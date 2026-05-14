import 'package:pawplan/data/repositories/auth/auth_repository.dart';
import 'package:pawplan/data/repositories/file/file_repository.dart';
import 'package:pawplan/utils/extensions.dart';
import 'package:pawplan/utils/log.dart';

class AppRepositoryBarrel {
  static final AppRepositoryBarrel _instance = AppRepositoryBarrel._internal();

  AppRepositoryBarrel._internal();

  factory AppRepositoryBarrel() => _instance;

  /// You can only register adapters once, so keep track
  bool reposInitialized = false;

  //Define all the repos here and then call the init of that repo in Future.wait (Repo init inits all the stores).

  static final AuthRepository authRepository = AuthRepository();
  static final FileRepository fileRepo = FileRepository();
  // static final StudentDashboardRepository studentDashboardRepository =
  //     StudentDashboardRepository();
  

  Future<void> initializeAll() async {
    if (reposInitialized) {
      Log.warning("Repos already initialized -- aborting");
      return;
    }
    await Future.wait([
      authRepository.initialize(),
      
    ]);

    reposInitialized = true;
  }

  Future<void> resetAll() async {
    Log.info("Resetting all repositories");
    try {
      reposInitialized = false;
      await FutureExt.allSettled(
        [
          authRepository.reset(),
          
        ],
        onError: (error, stackTrace) => Log.error(
          "Something failed while resetting a particular repository",
          error,
          stackTrace,
        ),
      );
      AppRepositoryBarrel().reposInitialized = false;
      Log.info("✅ Successfully reset all repositories");
    } catch (e, s) {
      Log.error("❌ Error resetting all repositories", e, s);
    }
  }
}

// ignore: camel_case_types
typedef repos = AppRepositoryBarrel;
