import 'package:get/get.dart';
import 'package:pawplan/screens/auth/breedselectionscreen/controller/breed_selection_controller.dart';
import 'package:pawplan/screens/auth/doginfoscreen/controller/dog_info_controller.dart';
import 'package:pawplan/screens/auth/onboardingscreen/controller/onboarding_controller.dart';
import 'package:pawplan/screens/auth/otpscreen/controller/otp_controller.dart';
import 'package:pawplan/screens/auth/splash/controller/splash_controller.dart';
import 'package:pawplan/screens/auth/traininggoalsscreen/controller/training_goals_controller.dart';
import 'package:pawplan/screens/auth/welcomescreen/controller/welcome_controller.dart';
import 'package:pawplan/screens/dashboard/controller/dashboard_controller.dart';
import 'package:pawplan/screens/feeds/controller/feeds_controller.dart';
import 'package:pawplan/screens/home/controller/home_controller.dart';
import 'package:pawplan/screens/trainingdetails/controller/training_details_controller.dart';
import 'package:pawplan/screens/traininglibrary/controller/training_library_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SplashController>(() => SplashController());
  }
}

class OnboardingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OnboardingController>(() => OnboardingController());
  }
}

class OtpBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OtpController>(() => OtpController());
  }
}

class DogInfoBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DogInfoController>(() => DogInfoController());
  }
}

class BreedSelectionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BreedSelectionController>(() => BreedSelectionController());
  }
}

class TrainingGoalsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TrainingGoalsController>(() => TrainingGoalsController());
  }
}

class WelcomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<WelcomeController>(() => WelcomeController());
  }
}

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
  }
}

class TrainingLibraryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TrainingLibraryController>(() => TrainingLibraryController());
  }
}

class TrainingDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TrainingDetailsController>(() => TrainingDetailsController());
  }
}

class FeedsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FeedsController>(() => FeedsController());
  }
}

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardController>(() => DashboardController());
  }
}
