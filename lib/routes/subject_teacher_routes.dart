import 'package:flutter/material.dart';

// Core Home & Profile
import '../screens/subject_teacher/home_subject_teacher.dart';
import '../screens/subject_teacher/subject_teacher_profile_page.dart';

// Tasks Section
import '../screens/subject_teacher/tasks_list_page.dart';
import '../screens/subject_teacher/task_details_page.dart';

// Homework Section
import '../screens/subject_teacher/homework_list_page.dart';
import '../screens/subject_teacher/homework_details_page.dart';
import '../screens/subject_teacher/add_homework_page.dart';

// Attendance Section
import '../screens/subject_teacher/take_attendance_page.dart';
import '../screens/subject_teacher/attendance_summary_page.dart';

// Schedule & Activity
import '../screens/subject_teacher/weekly_schedule_page.dart';  // Updated import
import '../screens/subject_teacher/activity_page.dart';

// Search & Navigation
import '../screens/subject_teacher/search_page.dart';

// Include class attendance detail page if exists
import '../screens/subject_teacher/class_attendance_detail_page.dart';

class SubjectTeacherRoutes {
  // Core Routes
  static const String home = '/subject-teacher/home';
  static const String profile = '/subject-teacher/profile';

  // Tasks Routes
  static const String tasks = '/subject-teacher/tasks';
  static const String taskDetails = '/subject-teacher/task-details';

  // Homework Routes
  static const String homework = '/subject-teacher/homework';
  static const String homeworkDetails = '/subject-teacher/homework-details';
  static const String addHomework = '/subject-teacher/add-homework';

  // Attendance Routes
  static const String takeAttendance = '/subject-teacher/take-attendance';
  static const String attendanceSummary = '/subject-teacher/attendance-summary';
  static const String classAttendance = '/subject-teacher/class-attendance';

  // Schedule & Activity Routes
  static const String schedule = '/subject-teacher/schedule';  // This should map to WeeklySchedulePage
  static const String activity = '/subject-teacher/activity';

  // Search Route
  static const String search = '/subject-teacher/search';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      // Home Screen - Main dashboard
      home: (context) => const HomeSubjectTeacher(),

      // Profile Screen - Teacher profile details
      profile: (context) => SubjectTeacherProfilePage(
        teacherData: ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>,
      ),

      // Tasks Management
      tasks: (context) => const TasksListPage(),
      taskDetails: (context) => TaskDetailsPage(
        taskData: (ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>)['taskData'],
      ),

      // Homework Management
      homework: (context) => const HomeworkListPage(),
      homeworkDetails: (context) => HomeworkDetailsPage(
        homeworkData: (ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>)['homeworkData'],
      ),
      addHomework: (context) => const AddHomeworkPage(),

      // Attendance Management
      takeAttendance: (context) => const TakeAttendancePage(),
      attendanceSummary: (context) => const AttendanceSummaryPage(),
      classAttendance: (context) => ClassAttendanceDetailPage(
        classData: ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>? ?? {},
      ),

      // Schedule & Activity - FIXED: Using WeeklySchedulePage for schedule route
      schedule: (context) => const WeeklySchedulePage(),
      activity: (context) => const ActivityPage(),

      // Search
      search: (context) => const SearchPage(),
    };
  }

  // Add this method for compatibility with main routes
  static Route<dynamic>? generateRoute(RouteSettings settings) {
    final routes = getRoutes();
    final builder = routes[settings.name];

    if (builder != null) {
      return MaterialPageRoute(
        builder: builder,
        settings: settings,
      );
    }

    return null;
  }
}