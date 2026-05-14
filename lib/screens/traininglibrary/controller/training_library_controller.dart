import 'package:get/get.dart';
import 'package:pawplan/core/base/base_controller.dart';
import 'package:pawplan/core/navigation/navigation_helper.dart';
import 'package:pawplan/core/navigation/routes.dart';
import 'package:pawplan/screens/home/controller/home_controller.dart';

class TrainingLibraryController extends BaseController {
  final RxInt selectedCategoryIndex = 0.obs;

  final List<String> categories = HomeController.defaultLectureCategories;

  final List<TrainingLecture> lectures = HomeController.defaultLectures;

  List<TrainingLecture> get filteredLectures {
    final String selectedCategory = categories[selectedCategoryIndex.value];

    if (selectedCategory == 'All') {
      return lectures;
    }

    return lectures
        .where((lecture) => lecture.category == selectedCategory)
        .toList();
  }

  void selectCategory(int index) {
    selectedCategoryIndex.value = index;
  }

  void startLecture(TrainingLecture lecture) {
    NavigationHelper.navigateTo(
      Routes.trainingDetailsScreen,
      arguments: lecture,
    );
  }

  void goBack() {
    NavigationHelper.goBack();
  }
}
