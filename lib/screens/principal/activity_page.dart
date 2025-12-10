import 'package:flutter/material.dart';
import '../../widgets/common_widgets.dart';
import '../../routes/principal_routes.dart';

class ActivityPage extends StatefulWidget {
  const ActivityPage({super.key});

  @override
  State<ActivityPage> createState() => _ActivityPageState();
}

class _ActivityPageState extends State<ActivityPage> {
  int _currentIndex = 2;
  bool _isTelugu = true;

  final List<Map<String, dynamic>> _activityItems = [
    {
      'title': 'Take Attendance',
      'subtitle': 'Monthly Average: 96%',
      'icon': Icons.event_available_rounded, // or Icons.info_outline to match image exactly
      'iconBgColor': const Color(0xFFE6F9ED),
      'iconColor': const Color(0xFF16A34A),
      'route': PrincipalRoutes.takeAttendance,
    },
    {
      'title': 'Add Task (Teachers)',
      'subtitle': 'Monthly Average: 96%',
      'icon': Icons.task_rounded,
      'iconBgColor': const Color(0xFFE0ECFF),
      'iconColor': const Color(0xFF2563EB),
      'route': PrincipalRoutes.pendingApprovals,
    },
    {
      'title': 'Collect Fee',
      'subtitle': 'Monthly Average: 96%',
      'icon': Icons.currency_rupee_rounded,
      'iconBgColor': const Color(0xFFFEF3C7),
      'iconColor': const Color(0xFFD97706),
      'route': null,
    },
    {
      'title': 'Add Event (School)',
      'subtitle': 'Monthly Average: 96%',
      'icon': Icons.event_rounded,
      'iconBgColor': const Color(0xFFF3E8FF),
      'iconColor': const Color(0xFF7C3AED),
      'route': null,
    },
    {
      'title': 'Add Grades',
      'subtitle': 'Monthly Average: 96%',
      'icon': Icons.grading_rounded,
      'iconBgColor': const Color(0xFFFFF1F2),
      'iconColor': const Color(0xFFDC2626),
      'route': PrincipalRoutes.uploadGrades,
    },
    {
      'title': 'Add Homework',
      'subtitle': 'Monthly Average: 96%',
      'icon': Icons.assignment_rounded,
      'iconBgColor': const Color(0xFFE0F2FE),
      'iconColor': const Color(0xFF0284C7),
      'route': null,
    },
  ];

  void _toggleLanguage() {
    setState(() {
      _isTelugu = !_isTelugu;
    });
  }

  void _navigateTo(String routeName, {Map<String, dynamic>? arguments}) {
    Navigator.pushNamed(context, routeName, arguments: arguments);
  }

  void _onBottomNavTapped(int index) {
    if (index == _currentIndex) return;

    setState(() {
      _currentIndex = index;
    });

    switch (index) {
      case 0:
        Navigator.of(context).pushNamedAndRemoveUntil(
          PrincipalRoutes.home,
              (route) => false,
        );
        break;
      case 1:
        _navigateTo(PrincipalRoutes.search);
        break;
      case 2:
      // Already on activity page
        break;
      case 3:
        Navigator.pushNamed(
          context,
          PrincipalRoutes.morePage,
          arguments: {'section': null},
        );
        break;
    }
  }

  void _openMoreSection(String sectionKey) {
    Navigator.pushNamed(
      context,
      PrincipalRoutes.morePage,
      arguments: {'section': sectionKey},
    );
  }

  void _handleActivityTap(Map<String, dynamic> item) {
    if (item['route'] != null) {
      _navigateTo(item['route']);
    } else {
      switch (item['title']) {
        case 'Collect Fee':
          _openMoreSection('fee');
          break;
        case 'Add Event (School)':
          _openMoreSection('events');
          break;
        case 'Add Homework':
          _openMoreSection('homework');
          break;
        default:
          _openMoreSection('more');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Changed to match the clean white look of the image
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(),

            // Main Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Page Title
                    _buildPageTitle(),
                    const SizedBox(height: 20),

                    // Activity List (Changed from Grid to List)
                    _buildActivityList(),
                    const SizedBox(height: 24),

                    // Recent Activity Section
                    _buildRecentActivity(),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: Colors.white,
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFF1D4ED8),
              borderRadius: BorderRadius.circular(8),
            ),
            alignment: Alignment.center,
            child: const Text(
              'A',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 22,
              ),
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Aditya International School',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Powered by Toki Tech',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: Text(
              _isTelugu ? 'తెలుగు' : 'English',
              style: const TextStyle(
                color: Color(0xFF1D4ED8),
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPageTitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Saturday, November 9, 2025',
          style: TextStyle(
            color: Colors.grey,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Activity Dashboard',
          style: TextStyle(
            color: Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  // Changed from GridView to ListView to match the image UI
  Widget _buildActivityList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _activityItems.length,
      itemBuilder: (context, index) {
        final item = _activityItems[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12), // Spacing between cards
          child: _ActivityCard(
            title: item['title'],
            subtitle: item['subtitle'],
            icon: item['icon'],
            iconBgColor: item['iconBgColor'],
            iconColor: item['iconColor'],
            onTap: () => _handleActivityTap(item),
          ),
        );
      },
    );
  }

  Widget _buildRecentActivity() {
    return _Card(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Recent Activity',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 16),
          _activityItem('Attendance taken for Class 8A', '5 mins ago', Icons.event_available_rounded, const Color(0xFF16A34A)),
          const SizedBox(height: 12),
          _activityItem('Grade uploaded for Class 9B', '15 mins ago', Icons.grading_rounded, const Color(0xFFDC2626)),
          const SizedBox(height: 12),
          _activityItem('Fee collected for Student ID 2345', '1 hour ago', Icons.currency_rupee_rounded, const Color(0xFFD97706)),
        ],
      ),
    );
  }

  Widget _activityItem(String title, String time, IconData icon, Color iconColor) {
    return Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: iconColor, size: 16),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                time,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      onTap: _onBottomNavTapped,
      selectedItemColor: const Color(0xFF1D4ED8),
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_rounded),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.search_rounded),
          label: 'Search',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.dashboard_rounded),
          label: 'Activity',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.more_horiz_rounded),
          label: 'More',
        ),
      ],
    );
  }
}

class _Card extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  const _Card({
    Key? key,
    required this.child,
    this.padding = const EdgeInsets.all(12),
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final widget = Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200), // Clean border like the image
        boxShadow: [
          BoxShadow(
            blurRadius: 4,
            spreadRadius: 0,
            offset: const Offset(0, 2),
            color: Colors.black.withOpacity(0.02),
          ),
        ],
      ),
      child: child,
    );

    if (onTap == null) return widget;

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: widget,
    );
  }
}

// Redesigned to be a horizontal Row card instead of a vertical Column card
class _ActivityCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconBgColor;
  final Color iconColor;
  final VoidCallback onTap;

  const _ActivityCard({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconBgColor,
    required this.iconColor,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _Card(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Row(
        children: [
          // Icon Section
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.black87, width: 1.5),
            ),
            child: Icon(
              Icons.info_outline_rounded, // Using generic 'i' to match image, or use `icon` for colored ones
              size: 20,
              color: Colors.black87,
            ),
          ),
          const SizedBox(width: 16),

          // Text Section
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF6B7280),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}