import 'package:pawplan/core/app_assets/assets.gen.dart';
import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:flutter/material.dart';

/// Supported invite target types for onboarding flows.
enum InviteType {
  faculty,
  guardian,
  student;

  String get displayName {
    switch (this) {
      case InviteType.faculty:
        return 'Faculty';
      case InviteType.guardian:
        return 'Parent/Guardian';
      case InviteType.student:
        return 'Student';
    }
  }

  static InviteType? fromString(String? value) {
    if (value == null) return null;
    switch (value.toLowerCase()) {
      case 'faculty':
        return InviteType.faculty;
      case 'guardian':
      case 'parent':
        return InviteType.guardian;
      case 'student':
        return InviteType.student;
      default:
        return null;
    }
  }
}

enum UserRole {
  student,
  teacher;

  String get displayName {
    switch (this) {
      case UserRole.student:
        return 'Student';
      case UserRole.teacher:
        return 'Teacher';
    }
  }

  static UserRole? fromString(String? value) {
    if (value == null) return null;
    switch (value.toLowerCase()) {
      case 'student':
        return UserRole.student;
      case 'teacher':
        return UserRole.teacher;
      default:
        return null;
    }
  }
}

/// Main bottom-tab routes used by student dashboard.
enum TabScreens { home, academics, progress, chat, alBuzzy }

/// Main bottom-tab routes used by teacher dashboard.
enum TeacherTabScreens { home, classes, attendance, resources, assignments }

/// Content types that can be liked.
enum ToggleLikeType { post, comment }

/// Content types that can be saved.
enum ToggleSaveType { listing, service }

/// Lifecycle states for homework tasks.
enum HomeworkTaskStatus { pending, submitted, graded, late }

extension HomeworkTaskStatusX on HomeworkTaskStatus {
  String get label {
    switch (this) {
      case HomeworkTaskStatus.pending:
        return 'Pending';
      case HomeworkTaskStatus.submitted:
        return 'Submitted';
      case HomeworkTaskStatus.graded:
        return 'Graded';
      case HomeworkTaskStatus.late:
        return 'Late';
    }
  }

  String get iconPath {
    switch (this) {
      case HomeworkTaskStatus.pending:
        return Assets.images.svgIcons.clockIcon;
      case HomeworkTaskStatus.submitted:
        return Assets.images.svgIcons.tickCircleIcon;
      case HomeworkTaskStatus.graded:
        return Assets.images.svgIcons.starIcon;
      case HomeworkTaskStatus.late:
        return Assets.images.svgIcons.clockIcon;
    }
  }

  Color get iconColor {
    switch (this) {
      case HomeworkTaskStatus.pending:
        return ThemeManager.blackColor;
      case HomeworkTaskStatus.submitted:
        return ThemeManager.blackColor;
      case HomeworkTaskStatus.graded:
        return ThemeManager.whiteColor;
      case HomeworkTaskStatus.late:
        return ThemeManager.whiteColor;
    }
  }

  Color get backgroundColor {
    switch (this) {
      case HomeworkTaskStatus.pending:
        return ThemeManager.primaryColor;
      case HomeworkTaskStatus.submitted:
        return ThemeManager.lightBlueShade3;
      case HomeworkTaskStatus.graded:
        // return ThemeManager.green400;
        return ThemeManager.royalPurple.withValues(alpha: 0.8);
      case HomeworkTaskStatus.late:
        return ThemeManager.errorColor;
    }
  }

  Color get borderColor {
    switch (this) {
      case HomeworkTaskStatus.pending:
        return const Color(0xFFF9DC5C);
      case HomeworkTaskStatus.submitted:
        return const Color(0xFF9BE6CC);
      case HomeworkTaskStatus.graded:
        return ThemeManager.royalPurple.withValues(alpha: 0.8);
      case HomeworkTaskStatus.late:
        return const Color(0xFFF6B4B2);
    }
  }

  Color get textColor {
    switch (this) {
      case HomeworkTaskStatus.pending:
        return ThemeManager.blackColor;
      case HomeworkTaskStatus.submitted:
        return ThemeManager.blackColor;
      case HomeworkTaskStatus.graded:
        return ThemeManager.whiteColor;
      case HomeworkTaskStatus.late:
        return ThemeManager.whiteColor;
    }
  }
}

extension HomeworkTaskStatusApiX on String? {
  /// Converts backend assignment status text into UI status enum.
  HomeworkTaskStatus toHomeworkTaskStatus({
    HomeworkTaskStatus fallback = HomeworkTaskStatus.pending,
  }) {
    final normalized = this?.trim().toLowerCase() ?? '';
    switch (normalized) {
      case 'pending':
        return HomeworkTaskStatus.pending;
      case 'submitted':
        return HomeworkTaskStatus.submitted;
      case 'graded':
      case 'reviewed':
        return HomeworkTaskStatus.graded;
      case 'late':
        return HomeworkTaskStatus.late;
      default:
        return fallback;
    }
  }
}

/// Filter tabs for teacher assignment details page.
enum AssignmentTab { all, pending, reviewed, draft }

/// Create-assignment bottom sheet steps for teacher flows.
enum AssignmentCreateSheetStep {
  selection,
  manual,
  AIAssistantStep1,
  AIAssistantStep2,
  AIAssistantStep3,
  AIAssistantStep4,
}

/// Filter tabs for assignment review page.
enum ReviewAssignmentTab { all, pending, reviewed }

/// Visual status variants for assignment cards.
enum AssignmentStatus { pending, reviewed, draft, unknown }

/// Attendance status values for students by subject.
enum SubjectAttendanceStatus { present, late, absent }

/// Assignment delivery types returned by homework APIs.
enum AssignmentType { manual, ai, quiz, question }

extension AssignmentTypeX on AssignmentType {
  String get label {
    switch (this) {
      case AssignmentType.ai:
        return 'AI';
      case AssignmentType.manual:
        return 'Manual';
      case AssignmentType.quiz:
        return 'Quiz';
      case AssignmentType.question:
        return 'Question';
    }
  }
}

extension AssignmentTypeApiX on AssignmentType {
  String get apiValue {
    switch (this) {
      case AssignmentType.ai:
        return 'ai';
      case AssignmentType.manual:
        return 'manual';
      case AssignmentType.quiz:
        return 'quiz';
      case AssignmentType.question:
        return 'question';
    }
  }
}

extension AssignmentTypeParsingX on AssignmentType {
  /// Parses a backend assignment type into a typed enum.
  static AssignmentType? fromApiValue(String? value) {
    final String normalized = value?.trim().toLowerCase() ?? '';
    for (final AssignmentType type in AssignmentType.values) {
      if (type.apiValue == normalized) {
        return type;
      }
    }
    return null;
  }
}

/// Question types supported inside AI assignment content.
enum StudentQuestionType { openEnded, mcq }

extension StudentQuestionTypeX on StudentQuestionType {
  String get apiValue {
    switch (this) {
      case StudentQuestionType.openEnded:
        return 'open_ended';
      case StudentQuestionType.mcq:
        return 'mcq';
    }
  }
}

extension StudentQuestionTypeParsingX on StudentQuestionType {
  /// Parses a backend question type into a typed enum.
  static StudentQuestionType? fromApiValue(String? value) {
    final String normalized = value?.trim().toLowerCase() ?? '';
    for (final StudentQuestionType type in StudentQuestionType.values) {
      if (type.apiValue == normalized) {
        return type;
      }
    }
    return null;
  }
}

/// Tabs for resources details segmentation.
enum ResourceDetailsTab { notes, books, worksheets }

/// Label type attached to a resource item in teacher/student lists.
enum ResourceLabelType { resource, course }

extension ResourceLabelTypeX on ResourceLabelType {
  /// Human-readable label shown in resource file cards.
  String get label {
    switch (this) {
      case ResourceLabelType.resource:
        return 'Resource';
      case ResourceLabelType.course:
        return 'Course';
    }
  }
}

extension ResourceLabelTypeParsingX on ResourceLabelType {
  /// Parses backend label values into a typed resource label.
  static ResourceLabelType fromRawValue(String? value) {
    final normalized = value?.trim().toLowerCase() ?? '';
    switch (normalized) {
      case 'course':
        return ResourceLabelType.course;
      case 'resource':
      default:
        return ResourceLabelType.resource;
    }
  }
}

extension AssignmentStatusX on AssignmentStatus {
  static AssignmentStatus fromString(String value) {
    switch (value.toLowerCase()) {
      case 'draft':
        return AssignmentStatus.draft;
      case 'pending':
        return AssignmentStatus.pending;
      case 'reviewed':
        return AssignmentStatus.reviewed;
      default:
        return AssignmentStatus.unknown;
    }
  }
}

extension ResourceDetailsTabApiX on ResourceDetailsTab {
  /// Returns API category parameter matching the selected UI tab.
  String get category {
    switch (this) {
      case ResourceDetailsTab.notes:
        return 'note';
      case ResourceDetailsTab.books:
        return 'book';
      case ResourceDetailsTab.worksheets:
        return 'worksheets';
    }
  }
}

extension ResourceDetailsTabUiX on ResourceDetailsTab {
  // Returns user-friendly label for each resource tab.
  String get label {
    switch (this) {
      case ResourceDetailsTab.notes:
        return 'Notes';
      case ResourceDetailsTab.books:
        return 'Books';
      case ResourceDetailsTab.worksheets:
        return 'Worksheets';
    }
  }
}

enum PickedMediaType { image, video, audio, docs, pdf }

String getMediaContentType(String path, PickedMediaType type) {
  switch (type) {
    case PickedMediaType.image:
      return 'image/jpeg';
    case PickedMediaType.video:
      return 'video/mp4';
    case PickedMediaType.audio:
      return 'audio/mpeg';
    case PickedMediaType.pdf:
      return 'application/pdf';
    case PickedMediaType.docs:
      if (path.toLowerCase().endsWith('.docx')) {
        return 'application/vnd.openxmlformats-officedocument.wordprocessingml.document';
      }
      return 'application/msword';
  }
}

extension PickedMediaTypeUiX on PickedMediaType {
  /// Returns the icon asset used to represent the picked file type.
  String get iconPath {
    switch (this) {
      case PickedMediaType.image:
        return Assets.images.svgIcons.galleryIcon;
      case PickedMediaType.video:
        return Assets.images.svgIcons.videocameraIcon;
      case PickedMediaType.audio:
        return Assets.images.svgIcons.soundwaveIcon;
      case PickedMediaType.docs:
      case PickedMediaType.pdf:
        return Assets.images.svgIcons.fileIcon;
    }
  }

  /// Returns the header illustration used for the selected upload media type.
  String get backgroundImagePath {
    switch (this) {
      case PickedMediaType.image:
        return Assets.images.pngIcons.resourcesImg.path;
      case PickedMediaType.video:
        return Assets.images.pngIcons.laptopImg.path;
      case PickedMediaType.audio:
        return Assets.images.pngIcons.booksImg.path;
      case PickedMediaType.docs:
      case PickedMediaType.pdf:
        return Assets.images.pngIcons.filesImg.path;
    }
  }

  /// Returns the icon background color for file-type chips and tiles.
  Color get iconBackgroundColor {
    switch (this) {
      case PickedMediaType.image:
        return ThemeManager.successSoftGreen;
      case PickedMediaType.video:
        return ThemeManager.lightBlueShade2;
      case PickedMediaType.audio:
        return ThemeManager.lightPurple;
      case PickedMediaType.docs:
      case PickedMediaType.pdf:
        return ThemeManager.lightOrange;
    }
  }

  /// Returns the foreground icon color for file-type chips and tiles.
  Color get iconColor {
    switch (this) {
      case PickedMediaType.image:
      return ThemeManager.caribbeanGreen800;
      case PickedMediaType.video:
        return ThemeManager.blueInfoBase;
      case PickedMediaType.audio:
        return ThemeManager.royalPurple;
      case PickedMediaType.docs:
      case PickedMediaType.pdf:
        return ThemeManager.green950;
    }
  }
}

/// Upload buckets used by file upload flows.
enum UploadFileType { primary, audio, video, document }

/// Categories available when uploading teacher resources.
enum TeacherResourceUploadCategory { note, book, worksheets }

extension TeacherResourceUploadCategoryX on TeacherResourceUploadCategory {
  /// Returns the display label for each teacher resource upload category.
  String get label {
    switch (this) {
      case TeacherResourceUploadCategory.note:
        return 'Note';
      case TeacherResourceUploadCategory.book:
        return 'Book';
      case TeacherResourceUploadCategory.worksheets:
        return 'Worksheets';
    }
  }
}

extension TeacherResourceUploadCategoryApiX on TeacherResourceUploadCategory {
  String get apiValue {
    switch (this) {
      case TeacherResourceUploadCategory.note:
        return 'note';
      case TeacherResourceUploadCategory.book:
        return 'book';
      case TeacherResourceUploadCategory.worksheets:
        return 'worksheets';
    }
  }
}

enum TeacherResourceDetailsTab { notes, books, worksheets }

extension TeacherResourceDetailsTabApiX on TeacherResourceDetailsTab {
  /// Returns the API category parameter matching the selected teacher tab.
  String get category {
    switch (this) {
      case TeacherResourceDetailsTab.notes:
        return 'note';
      case TeacherResourceDetailsTab.books:
        return 'book';
      case TeacherResourceDetailsTab.worksheets:
        return 'worksheets';
    }
  }

  /// Returns the matching upload category for the selected details tab.
  TeacherResourceUploadCategory get uploadCategory {
    switch (this) {
      case TeacherResourceDetailsTab.notes:
        return TeacherResourceUploadCategory.note;
      case TeacherResourceDetailsTab.books:
        return TeacherResourceUploadCategory.book;
      case TeacherResourceDetailsTab.worksheets:
        return TeacherResourceUploadCategory.worksheets;
    }
  }

  /// Returns the visible label for each teacher resource details tab.
  String get label {
    switch (this) {
      case TeacherResourceDetailsTab.notes:
        return 'Notes';
      case TeacherResourceDetailsTab.books:
        return 'Books';
      case TeacherResourceDetailsTab.worksheets:
        return 'Worksheets';
    }
  }
}

enum ListingType { sell, donate, rent }

extension ListingTypeTypeExtension on ListingType {
  String get label {
    switch (this) {
      case ListingType.sell:
        return "Sell";
      case ListingType.donate:
        return "Donate";
      case ListingType.rent:
        return "Rent";
    }
  }

  String get apiValue {
    switch (this) {
      case ListingType.sell:
        return "SELL";
      case ListingType.donate:
        return "DONATE";
      case ListingType.rent:
        return "RENT";
    }
  }
}

enum FamilyRelationType { spouse, child, sibling, parent, grandParent }

extension FamilyRelationTypeExtension on FamilyRelationType {
  String get label {
    switch (this) {
      case FamilyRelationType.spouse:
        return 'Spouse';
      case FamilyRelationType.child:
        return 'Child';
      case FamilyRelationType.sibling:
        return 'Sibling';
      case FamilyRelationType.parent:
        return 'Parent';
      case FamilyRelationType.grandParent:
        return 'Grand Parent';
    }
  }

  String get apiValue {
    switch (this) {
      case FamilyRelationType.spouse:
        return 'SPOUSE';
      case FamilyRelationType.child:
        return 'CHILD';
      case FamilyRelationType.sibling:
        return 'SIBLING';
      case FamilyRelationType.parent:
        return 'PARENT';
      case FamilyRelationType.grandParent:
        return 'GRAND_PARENT';
    }
  }
}

enum ListingCategory {
  // all,
  furniture,
  electronics,
  vehicles,
  clothing,
  homeDecor,
  others,
}

enum ListingSortBy { latest, popular, priceMinMax, priceMaxMin }

enum ListingPriceFilter { freeOnly }

enum ListingCondition { newCondition, usedFair, usedGood }

enum ListingRentUnit { perDay, perHour, perWeek, perMonth }

enum UserIdentifierType { whatsapp, email }

enum VerificationStatus { pending, rejected, verified, unknown }

extension VerificationStatusExtension on VerificationStatus {
  static VerificationStatus fromApi(dynamic raw) {
    if (raw is! String) return VerificationStatus.unknown;
    switch (raw.trim().toUpperCase()) {
      case 'PENDING':
        return VerificationStatus.pending;
      case 'REJECTED':
        return VerificationStatus.rejected;
      case 'VERIFIED':
        return VerificationStatus.verified;
      default:
        return VerificationStatus.unknown;
    }
  }

  String get apiValue {
    switch (this) {
      case VerificationStatus.pending:
        return 'PENDING';
      case VerificationStatus.rejected:
        return 'REJECTED';
      case VerificationStatus.verified:
        return 'VERIFIED';
      case VerificationStatus.unknown:
        return 'UNKNOWN';
    }
  }

  bool get isVerified => this == VerificationStatus.verified;
}

String unverifiedInteractionMessage({
  required String? userVerificationStatus,
  required bool isDocumentUploaded,
}) {
  if (userVerificationStatus == VerificationStatus.rejected.apiValue) {
    return 'Please again upload your documents to interact with App.';
  }
  if (userVerificationStatus == VerificationStatus.pending.apiValue &&
      isDocumentUploaded) {
    return 'Please wait verification in Process.';
  }
  return 'Please verify your account to interact with App.';
}

extension ListingCategoryExtension on ListingCategory {
  String get label {
    switch (this) {
      // case ListingCategory.all:
      //   return "All";
      case ListingCategory.furniture:
        return "Furniture";
      case ListingCategory.electronics:
        return "Electronics";
      case ListingCategory.vehicles:
        return "Vehicles";
      case ListingCategory.clothing:
        return "Clothing";
      case ListingCategory.homeDecor:
        return "Home Decor";
      case ListingCategory.others:
        return "Others";
    }
  }

  String get apiValue {
    switch (this) {
      // case ListingCategory.all:
      //   return "All";
      case ListingCategory.furniture:
        return "FURNITURE";
      case ListingCategory.electronics:
        return "ELECTRONICS";
      case ListingCategory.vehicles:
        return "VEHICLES";
      case ListingCategory.clothing:
        return "CLOTHING";
      case ListingCategory.homeDecor:
        return "HOME_DECOR";
      case ListingCategory.others:
        return "OTHERS";
    }
  }
}

extension ListingSortByExtension on ListingSortBy {
  String get label {
    switch (this) {
      case ListingSortBy.latest:
        return "Latest";
      case ListingSortBy.popular:
        return "Popular";
      case ListingSortBy.priceMinMax:
        return "Price min to max";
      case ListingSortBy.priceMaxMin:
        return "Price max to min";
    }
  }

  String get apiValue {
    switch (this) {
      case ListingSortBy.latest:
        return "latest";
      case ListingSortBy.popular:
        return "popular";
      case ListingSortBy.priceMinMax:
        return "price_min_max";
      case ListingSortBy.priceMaxMin:
        return "price_max_min";
    }
  }
}

extension ListingPriceFilterExtension on ListingPriceFilter {
  String get label {
    switch (this) {
      case ListingPriceFilter.freeOnly:
        return "Free";
    }
  }

  String get apiValue {
    switch (this) {
      case ListingPriceFilter.freeOnly:
        return "FREE_ONLY";
    }
  }
}

extension ListingConditionExtension on ListingCondition {
  String get label {
    switch (this) {
      case ListingCondition.newCondition:
        return "New";
      case ListingCondition.usedFair:
        return "Used – Fair";
      case ListingCondition.usedGood:
        return "Used – Good";
    }
  }

  String get apiValue {
    switch (this) {
      case ListingCondition.newCondition:
        return "NEW";
      case ListingCondition.usedFair:
        return "USED_FAIR";
      case ListingCondition.usedGood:
        return "USED_GOOD";
    }
  }
}

extension ListingRentUnitExtension on ListingRentUnit {
  String get label {
    switch (this) {
      case ListingRentUnit.perDay:
        return "Per Day";
      case ListingRentUnit.perHour:
        return "Per Hour";
      case ListingRentUnit.perWeek:
        return "Per Week";
      case ListingRentUnit.perMonth:
        return "Per Month";
    }
  }

  String get apiValue {
    switch (this) {
      case ListingRentUnit.perDay:
        return "PER_DAY";
      case ListingRentUnit.perHour:
        return "PER_HOUR";
      case ListingRentUnit.perWeek:
        return "PER_WEEK";
      case ListingRentUnit.perMonth:
        return "PER_MONTH";
    }
  }
}

enum DocumentType {
  utilityBill,
  cnic,
  drivingLicense,
  residentialPermit;

  String get value {
    switch (this) {
      case DocumentType.utilityBill:
        return 'UTILITY_BILL';
      case DocumentType.cnic:
        return 'CNIC';
      case DocumentType.drivingLicense:
        return 'DRIVING_LICENSE';
      case DocumentType.residentialPermit:
        return 'RESIDENTIAL_PERMIT';
    }
  }

  String get displayText {
    switch (this) {
      case DocumentType.utilityBill:
        return 'Utility Bill';
      case DocumentType.cnic:
        return 'CNIC';
      case DocumentType.drivingLicense:
        return 'Driving License';
      case DocumentType.residentialPermit:
        return 'Residential Permit';
    }
  }
}

/// Expected work duration for homework assignments.
enum ExpectedWorkDuration {
  fifteenMinutes,
  thirtyMinutes,
  fortyFiveMinutes,
  onePlusHours;

  String get displayName {
    switch (this) {
      case ExpectedWorkDuration.fifteenMinutes:
        return '15 Minutes';
      case ExpectedWorkDuration.thirtyMinutes:
        return '30 Minutes';
      case ExpectedWorkDuration.fortyFiveMinutes:
        return '45 Minutes';
      case ExpectedWorkDuration.onePlusHours:
        return '1+ Hours';
    }
  }

  String get apiValue {
    switch (this) {
      case ExpectedWorkDuration.fifteenMinutes:
        return '15_minutes';
      case ExpectedWorkDuration.thirtyMinutes:
        return '30_minutes';
      case ExpectedWorkDuration.fortyFiveMinutes:
        return '45_minutes';
      case ExpectedWorkDuration.onePlusHours:
        return '1_hour_plus';
    }
  }

  static ExpectedWorkDuration? fromString(String? value) {
    if (value == null) return null;
    switch (value.toLowerCase()) {
      case '15_minutes':
        return ExpectedWorkDuration.fifteenMinutes;
      case '30_minutes':
        return ExpectedWorkDuration.thirtyMinutes;
      case '45_minutes':
        return ExpectedWorkDuration.fortyFiveMinutes;
      case '1_hour_plus':
        return ExpectedWorkDuration.onePlusHours;
      default:
        return null;
    }
  }
}
