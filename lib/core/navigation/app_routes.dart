import 'package:get/get.dart' hide Trans;
import 'package:pawplan/core/bindings/bindings.dart';
import 'package:pawplan/core/navigation/routes.dart';
import 'package:pawplan/screens/auth/breedselectionscreen/breed_selection_screen.dart';
import 'package:pawplan/screens/auth/doginfoscreen/dog_info_screen.dart';
import 'package:pawplan/screens/auth/onboardingscreen/onboarding_screen.dart';
import 'package:pawplan/screens/auth/otpscreen/otp_screen.dart';
import 'package:pawplan/screens/auth/splash/splash_screen.dart';
import 'package:pawplan/screens/auth/traininggoalsscreen/training_goals_screen.dart';
import 'package:pawplan/screens/auth/welcomescreen/welcome_screen.dart';
import 'package:pawplan/screens/dashboard/dashboard_screen.dart';
import 'package:pawplan/screens/feeds/feeds_screen.dart';
import 'package:pawplan/screens/home/home_screen.dart';
import 'package:pawplan/screens/trainingdetails/training_details_screen.dart';
import 'package:pawplan/screens/traininglibrary/training_library_screen.dart';

class AppRoutes {
  static const String initialRoute = Routes.splash;

  static final List<GetPage> pages = [
    GetPage(
      name: Routes.splash,
      binding: SplashBinding(),
      page: () => const SplashScreen(),
    ),
    GetPage(
      name: Routes.onboardingScreen,
      binding: OnboardingBinding(),
      page: () => const OnboardingScreen(),
    ),
    GetPage(
      name: Routes.otpScreen,
      binding: OtpBinding(),
      page: () => const OtpScreen(),
    ),
    GetPage(
      name: Routes.dogInfoScreen,
      binding: DogInfoBinding(),
      page: () => const DogInfoScreen(),
    ),
    GetPage(
      name: Routes.breedSelectionScreen,
      binding: BreedSelectionBinding(),
      page: () => const BreedSelectionScreen(),
    ),
    GetPage(
      name: Routes.trainingGoalsScreen,
      binding: TrainingGoalsBinding(),
      page: () => const TrainingGoalsScreen(),
    ),
    GetPage(
      name: Routes.welcomeScreen,
      binding: WelcomeBinding(),
      page: () => const WelcomeScreen(),
    ),
    GetPage(
      name: Routes.home,
      binding: HomeBinding(),
      page: () => const HomeScreen(),
    ),
    GetPage(
      name: Routes.trainingLibraryScreen,
      binding: TrainingLibraryBinding(),
      page: () => const TrainingLibraryScreen(),
    ),
    GetPage(
      name: Routes.trainingDetailsScreen,
      binding: TrainingDetailsBinding(),
      page: () => const TrainingDetailsScreen(),
    ),
    GetPage(
      name: Routes.feedsScreen,
      binding: FeedsBinding(),
      page: () => const FeedsScreen(),
    ),
    GetPage(
      name: Routes.dashboardScreen,
      binding: DashboardBinding(),
      page: () => const DashboardScreen(),
    ),
  ];
}
