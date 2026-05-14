import 'package:pawplan/core/configs/app_config.dart';

abstract class ApiEndpoints {
  // static String get baseUrl => dotenv.env['DEV_BASE_URL'] ??'';
  // static String get baseUrl => 'https://devapi.pawplan.ai/api/v1'; // DEV
  // static String get baseUrl => 'https://api.pawplan.ai/api/v1'; // Production
  // static String get baseUrl => 'https://devapi.pawplan.ai/api/v1'; // DEV
  static String get baseUrl => AppConfig.baseUrl; // Production

  static final auth = AuthEndpoints();
  static final invite = InviteEndpoints();
  static final file = FileEndpoints();
  static final studentDashboard = StudentDashboardEndpoints();
  static final studentAttendance = StudentAttendanceEndpoints();
  static final studentResources = StudentResourcesEndpoints();
  static final studentAssignments = StudentAssignmentsEndpoints();
  static final teacherDashboard = TeacherDashboardEndpoints();
  static final teacherClassAttendance = TeacherClassAttendanceEndpoints();
  static final teacherResources = TeacherResourcesEndpoints();
  static final teacherAssignment = TeacherAssignmentEndpoints();

  //
  static final user = UserEndpoints();
  static final notification = NotificationsEndpoints();
  static final notificationPreferences = NotificationsPreferencesEndpoints();

  static String buildUrl(String path, [Map<String, dynamic>? queryParams]) {
    final uri = Uri.parse(path);

    if (queryParams == null || queryParams.isEmpty) {
      return uri.toString();
    }

    final queryParametersMulti = <String, List<String>>{};

    queryParams.forEach((key, value) {
      if (value == null) return;
      if (value is List && value.isEmpty) return;

      if (value is List) {
        queryParametersMulti[key] = value.map((e) => e.toString()).toList();
      } else {
        queryParametersMulti[key] = [value.toString()];
      }
    });
    if (queryParametersMulti.isEmpty) {
      return uri.toString();
    }

    final finalUri = uri.replace(queryParameters: queryParametersMulti);
    return finalUri.toString();
  }
}

class AuthEndpoints {
  static String get _base => '${ApiEndpoints.baseUrl}/auth';

  String get login => '$_base/login';

  static String get refreshToken => '$_base/refresh';

  String get forgotPassword => '$_base/forgot-password';

  String get resetPassword => '$_base/reset-password';

  String resetPasswordToken({required String token}) =>
      ApiEndpoints.buildUrl('$_base/reset-password/token', {'token': token});

  String get twoFactorLoginVerify => '$_base/2fa/login/verify';

  String get twoFactorSetupStart => '$_base/2fa/setup/start';

  String get twoFactorSetupSms => '$_base/2fa/setup/sms';

  String get twoFactorSetupVerify => '$_base/2fa/setup/verify';

  String get twoFactorDisable => '$_base/2fa/disable';

  String get sendOtp => '$_base/send-otp';
 
  String get requestOtp => '$_base/request-otp';

  String get resendOtp => '$_base/resend-otp';

  String get verifyOtp => '$_base/verify-otp';

  String get joinWithInviteLink => '$_base/join-with-invite';

  String getInviterDetails({required String token}) =>
      ApiEndpoints.buildUrl('$_base/invite-details', {'token': token});
}

class InviteEndpoints {
  String get _base => ApiEndpoints.baseUrl;

  // Faculty invitation
  String get facultyValidate => '$_base/faculty/invitations/validate';

  String get facultyAccept => '$_base/faculty/invitations/accept';

  // Guardian invitation
  String get familyValidate => '$_base/guardians/invitations/validate';

  String get familyAccept => '$_base/guardians/invitations/accept';

  // Student invitation
  String get studentValidate => '$_base/students/invitations/validate';

  String get studentAccept => '$_base/students/invitations/accept';
}

class FileEndpoints {
  static String get _base => ApiEndpoints.baseUrl;

  /// Returns a presigned upload URL for direct file upload.
  static String presignedUrl() => '$_base/uploads/presigned-url';

  static String getUploadUrl(String filename) =>
      '$_base/presign?file=$filename';

  static String deleteUploadedFile(String fileName) =>
      ApiEndpoints.buildUrl('$_base/delete', {'fileName': fileName});
}

class StudentDashboardEndpoints {
  static String get _base => ApiEndpoints.baseUrl;

  // Today's schedule for the authenticated student.
  String get getStudentTodaySchedule => '$_base/classes/student/schedule/today';

  // Student's pending homework assignments.
  String get getStudentPendingHomework => '$_base/assignments/student/pending';

  // Authenticated student's profile details.
  String get getStudentProfile => '$_base/users/me/student-details';

  // Student AI insights for the home quick insights card.
  String get getStudentInsights => '$_base/dashboard/student/insights';

  // static String getStudentTodaySchedule() => '$_base/classes/student/schedule/today';
}

// Student Attendance Endpoints
class StudentAttendanceEndpoints {
  String get _base => '${ApiEndpoints.baseUrl}/students';

  String studentSubjects(String studentId) => '$_base/$studentId/subjects';

  String overallAttendanceCounts(String studentId) =>
      '$_base/$studentId/attendance/overall';

  String getAttendanceMonthly({
    required String studentId,
    required String month,
    required String year,
  }) => ApiEndpoints.buildUrl('$_base/$studentId/attendance/monthly', {
    'month': month,
    'year': year,
  });
}

// Student Resources Endpoints
class StudentResourcesEndpoints {
  String get _base => '${ApiEndpoints.baseUrl}/resources';

  // Resources counts for a student across subjects and categories.
  String resourcesCounts({required String studentId}) =>
      ApiEndpoints.buildUrl('$_base/student/counts', {'studentId': studentId});

  // Student resources for a subject with optional category and search query, paginated.
  String subjectResources({
    required String studentId,
    required String subjectId,
    String? category,
    String? search,
    List<String>? subjectTopicIds,
    required int page,
    required int limit,
  }) => ApiEndpoints.buildUrl('$_base/student', {
    'studentId': studentId,
    'subjectId': subjectId,
    'search': search,
    'category': category,
    'subjectTopicIds': subjectTopicIds,
    'page': page,
    'limit': limit,
  });
}

// Student Assignments Endpoints
class StudentAssignmentsEndpoints {
  static String get _base => ApiEndpoints.baseUrl;

  // Student's pending homework assignments.
  String get getStudentHomework => '$_base/assignments/student';

  /// Student submit homework assignment payload endpoint.
  String submitStudentAssignment({required String assignmentId}) =>
      '$_base/assignments/$assignmentId/submissions';

  // get assignments counts
  String get getAssignmentsHomeworkCounts =>
      '$_base/assignments/summary/student';
}

// Teacher Dashboard Endpoints
class TeacherDashboardEndpoints {
  static String get _base => ApiEndpoints.baseUrl;

  static String getTeacherClassesSummary() => '$_base/classes/teacher/summary';

  /// Returns teacher AI insights used by the home quick insights card.
  static String getTeacherInsights() => '$_base/dashboard/teacher/insights';

  /// Returns the teacher schedule endpoint for a specific calendar day.
  static String getTodayTeacherSchedule({String? date}) =>
      ApiEndpoints.buildUrl('$_base/classes/teacher/schedule/today', {
        if (date != null && date.isNotEmpty) 'date': date,
      });

  /// Returns the authenticated teacher weekly schedule summary (Sunday to Saturday).
  static String getWeeklyTeacherSchedule() =>
      '$_base/classes/teacher/schedule/weekly';

  static String getTeacherProfile() => '$_base/users/me/teacher-details';

  static String getTeacherClasses({
    required String facultyId,
    int? page,
    int? limit,
  }) => ApiEndpoints.buildUrl('$_base/faculty/$facultyId/classes', {
    'page': page,
    'limit': limit,
  });
}

// Teacher Classes Endpoints
class TeacherClassAttendanceEndpoints {
  static String get _base => ApiEndpoints.baseUrl;

  static String getStudentsByClass({
    required String classId,
    required int page,
    int? limit,
    String? keyword,
  }) => ApiEndpoints.buildUrl('$_base/classes/$classId/students', {
    'page': page,
    'limit': limit,
    if (keyword?.isNotEmpty ?? false) 'search': keyword,
  });

  static String submitStudentAttendance() => '$_base/classes/attendance';

  static String getAttendanceSlot({
    required String classId,
    String? attendanceDate,
  }) => ApiEndpoints.buildUrl('$_base/classes/attendance/class/$classId', {
    'date': attendanceDate,
  });
}

// Teacher Resources Endpoints
class TeacherResourcesEndpoints {
  static String get _base => '${ApiEndpoints.baseUrl}/resources';

  // Teacher resources counts
  String get resourcesCounts => '$_base/category-counts';

  // Teacher resources counts for a specific class, grade, and subject scope.
  String scopedResourcesCounts({
    required String classId,
    required String gradeId,
    required String subjectId,
  }) => ApiEndpoints.buildUrl('$_base/category-counts/scope', {
    'classId': classId,
    'gradeId': gradeId,
    'subjectId': subjectId,
  });

  // Teacher resources for a class, subject, and category with optional search query, paginated.
  String teacherResources({
    required String classId,
    required String subjectId,
    required String gradeId,
    String? category,
    String? search,
    List<String>? subjectTopicIds,
    required int page,
    required int limit,
  }) => ApiEndpoints.buildUrl(_base, {
    'classId': classId,
    'subjectId': subjectId,
    'gradeId': gradeId,
    'search': search,
    'category': category,
    'subjectTopicIds': subjectTopicIds,
    'page': page,
    'limit': limit,
  });

  // Teacher delete resource by id
  String deleteResource({required String resourceId}) =>
      ApiEndpoints.buildUrl('$_base/$resourceId');

  /// Updates editable teacher resource fields by id.
  String editResource({required String resourceId}) =>
      ApiEndpoints.buildUrl('$_base/$resourceId');

  /// Creates a new teacher resource.
  String get createResource => _base;
}

// Teacher Assignment Endpoints
class TeacherAssignmentEndpoints {
  static String get _base => ApiEndpoints.baseUrl;

  static String getAssignmentSummary() => '$_base/assignments/summary';

  static String createAssignment() => '$_base/assignments';

  static String updateAssignment(String assignmentId) =>
      '$_base/assignments/$assignmentId';

  static String generateAIQuestion() => '$_base/assignments/ai/generate';

  static String generateAIQuestionStream() =>
      '$_base/assignments/ai/generate/stream';

  static String reGenerateAIQuestion() => '$_base/assignments/ai/regenerate';

  static String getSubjectTopics({
    required String subjectId,
    String? search,
    required int page,
    required int limit,
  }) => ApiEndpoints.buildUrl('$_base/subjects/$subjectId/topics', {
    if (search?.isNotEmpty ?? false) 'search': search,
    'page': page,
    'limit': limit,
  });

  static String getAssignmentsList({
    required String gradeId,
    required String classId,
    required String subjectId,
    String? status,
    String? search,
    required int page,
    int? limit,
  }) => ApiEndpoints.buildUrl('$_base/classes/$gradeId/$classId/assignments', {
    'subjectId': subjectId,
    if (search?.isNotEmpty ?? false) 'search': search,
    'status': status,
    'page': page,
    'limit': limit,
  });

  static String deleteAssignment(String assignmentId) =>
      ApiEndpoints.buildUrl('$_base/assignments/$assignmentId');

  /// Review Endpoints
  static String getReviewAssignmentSummary(String assignmentId) =>
      '$_base/assignments/$assignmentId/summary';

  static String getAssignmentSubmissionsList({
    required String assignmentId,
    String? status,
    String? search,
    required int page,
    int? limit,
  }) => ApiEndpoints.buildUrl('$_base/assignments/$assignmentId/submissions', {
    if (search?.isNotEmpty ?? false) 'search': search,
    'status': status,
    'page': page,
    'limit': limit,
  });

  static String reviewAssignment(String assignmentId) =>
      '$_base/assignments/$assignmentId/submissions/review';
}

class UserEndpoints {
  String get _base => '${ApiEndpoints.baseUrl}/user';

  String get myTwoFactorSettings => '${ApiEndpoints.baseUrl}/users/me/2fa';

  String checkUserName(String userName) =>
      '$_base/check-username?username=$userName';

  // String checkUserEmail(String email) => '$_base/check-email?email=$email';
  String checkUserEmail({required String email}) =>
      ApiEndpoints.buildUrl('$_base/check-email', {'email': email});

  String get logout => '$_base/logout';

  String get startUp => '$_base/startup';

  String get setProfile => '$_base/profile';

  String get fetchProfile => '$_base/profile';

  String get deleteAccount => '$_base/delete';

  String get totalPosts => '$_base/total-posts';

  String get uploadDocument => '$_base/upload-document';

  String get uploadProfilePicture => '$_base/upload-profile-picture';

  String get updateResidencyType => '$_base/update-residency-type';

  String otherUserProfile({required String id}) => '$_base/other-profile/$id';
}

class NotificationsEndpoints {
  String get _base => '${ApiEndpoints.baseUrl}/notification';

  String get markAllAsRead => '$_base/mark-all-as-read';

  String deleteNotification(String notificationId) =>
      '$_base/delete-notification/$notificationId';

  String markAsRead(String notificationId) =>
      '$_base/mark-as-read/$notificationId';

  String get notificationTotalCount => '$_base/unread-count';

  String fetchNotifications({String? cursor, int? limit}) =>
      ApiEndpoints.buildUrl('$_base/fetch-notifications', {
        'cursor': cursor,
        'limit': limit,
      });
}

class NotificationsPreferencesEndpoints {
  String get _base => '${ApiEndpoints.baseUrl}/notification-preference';

  String get fetch => '$_base/get';

  String get update => '$_base/update';
}
