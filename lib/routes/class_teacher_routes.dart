import 'package:flutter/material.dart';
import '../screens/class_teacher/home_class_teacher.dart';
import '../screens/class_teacher/attendance_analytics.dart';
import '../screens/class_teacher/parent_tickets_list.dart';
import '../screens/class_teacher/ticket_details.dart';
import '../screens/class_teacher/timetable_screen.dart';
import '../screens/class_teacher/approvals_list_screen.dart';
import '../screens/class_teacher/grade_approval_details_screen.dart';
import '../screens/class_teacher/task_assignment_screen.dart';
import '../screens/class_teacher/create_new_task_screen.dart';
import '../screens/class_teacher/search_screen.dart';
import '../screens/class_teacher/settings_screen.dart';
import '../screens/principal/take_attendance_page.dart';
import '../screens/class_teacher/activity_screen.dart';

class ClassTeacherRoutes {
  static const String home = '/class-teacher/home';
  static const String attendanceAnalytics = '/class-teacher/attendance-analytics';
  static const String parentTickets = '/class-teacher/parent-tickets';
  static const String ticketDetails = '/class-teacher/ticket-details';
  static const String takeAttendance = '/principal/take-attendance';
  static const String timetable = '/class-teacher/timetable';
  static const String approvalsList = '/class-teacher/approvals-list';
  static const String gradeApprovalDetails = '/class-teacher/grade-approval-details';
  static const String taskAssignment = '/class-teacher/task-assignment';
  static const String createNewTask = '/class-teacher/create-new-task';
  static const String search = '/class-teacher/search';
  static const String settings = '/class-teacher/settings';
  static const String activity = '/class-teacher/activity'; // Add this route

  static Route<dynamic> generateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const HomeClassTeacher());

      case attendanceAnalytics:
        return MaterialPageRoute(builder: (_) => const AttendanceAnalyticsPage());

      case parentTickets:
        return MaterialPageRoute(builder: (_) => const ParentTicketsListPage());

      case ticketDetails:
        final Map<String, dynamic> args =
        routeSettings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
            builder: (_) => TicketDetailsPage(ticket: args['ticket']));

      case timetable:
        return MaterialPageRoute(builder: (_) => const TimetableScreen());

      case approvalsList:
        return MaterialPageRoute(builder: (_) => const ApprovalsListScreen());

      case gradeApprovalDetails:
        final Map<String, dynamic> args =
        routeSettings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
            builder: (_) =>
                GradeApprovalDetailsScreen(approval: args['approval']));

      case taskAssignment:
        return MaterialPageRoute(builder: (_) => const TaskAssignmentScreen());

      case createNewTask:
        return MaterialPageRoute(builder: (_) => const CreateNewTaskScreen());

      case search:
        return MaterialPageRoute(builder: (_) => const SearchScreen());

      case settings:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());

      case activity: // Add this case
        return MaterialPageRoute(builder: (_) => const ActivityScreen());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${routeSettings.name}'),
            ),
          ),
        );
    }
  }

  static Map<String, WidgetBuilder> get routes {
    return {
      home: (context) => const HomeClassTeacher(),
      attendanceAnalytics: (context) => const AttendanceAnalyticsPage(),
      parentTickets: (context) => const ParentTicketsListPage(),
      timetable: (context) => const TimetableScreen(),
      approvalsList: (context) => const ApprovalsListScreen(),
      taskAssignment: (context) => const TaskAssignmentScreen(),
      createNewTask: (context) => const CreateNewTaskScreen(),
      search: (context) => const SearchScreen(),
      settings: (context) => const SettingsScreen(),
      activity: (context) => const ActivityScreen(),
    };
  }
}