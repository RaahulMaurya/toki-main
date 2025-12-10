import 'package:flutter/material.dart';

class ActivityPage extends StatefulWidget {
  const ActivityPage({Key? key}) : super(key: key);

  @override
  _ActivityPageState createState() => _ActivityPageState();
}

class _ActivityPageState extends State<ActivityPage> {
  int _currentIndex = 2; // Activity tab is active

  // Colors
  final Color _primaryBlue = const Color(0xFF2979FF);
  final Color _bgColor = const Color(0xFFFDF7FF);
  final Color _purplePill = const Color(0xFFEADDFF);
  final Color _textDark = const Color(0xFF1A1A1A);

  // Activity items
  final List<Map<String, dynamic>> _activityItems = [
    {
      'icon': Icons.fact_check_outlined,
      'title': 'Take Attendance',
      'subtitle': 'Monthly Average: 96%',
      'route': '/subject-teacher/take-attendance',
    },
    {
      'icon': Icons.grading_outlined,
      'title': 'Add Grades',
      'subtitle': 'Monthly Average: 96%',
      'route': '/subject-teacher/activity',
    },
    {
      'icon': Icons.assignment_outlined,
      'title': 'Add Homework',
      'subtitle': 'Monthly Average: 96%',
      'route': '/subject-teacher/add-homework',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      body: SafeArea(
        child: Column(
          children: [
            // Custom Header
            _buildCustomHeader(),
            const Divider(height: 1, color: Color(0xFFE0E0E0)),

            // Activity List
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const SizedBox(height: 8),
                    ..._activityItems.map((item) => _buildActivityCard(item)).toList(),
                    const SizedBox(height: 20),

                    // Recent Activity Section
                    _buildRecentActivitySection(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildCustomHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: Colors.white,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Icon(Icons.info_outline, color: Colors.black, size: 28),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'school name',
                style: TextStyle(
                  color: _textDark,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                'Powered by toki',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const Spacer(),
          // Optional: Add notification icon or other header items
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none, color: Colors.black),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityCard(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            if (item['route'] != null) {
              Navigator.pushNamed(context, item['route']);
            }
          },
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Row(
              children: [
                Icon(item['icon'] as IconData, color: _primaryBlue, size: 24),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['title'] as String,
                        style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item['subtitle'] as String,
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right, color: Colors.grey[400], size: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRecentActivitySection() {
    final List<Map<String, dynamic>> recentActivities = [
      {'time': '10:30 AM', 'action': 'Took attendance for Class 8B', 'status': 'Completed'},
      {'time': 'Yesterday', 'action': 'Added grades for Math test', 'status': 'Completed'},
      {'time': '2 days ago', 'action': 'Assigned homework to Class 8A', 'status': 'Pending'},
      {'time': '1 week ago', 'action': 'Updated student records', 'status': 'Completed'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recent Activities',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 16),
        ...recentActivities.map((activity) => _buildRecentActivityItem(activity)).toList(),
      ],
    );
  }

  Widget _buildRecentActivityItem(Map<String, dynamic> activity) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: (activity['status'] == 'Completed')
                  ? Colors.green[50]
                  : Colors.orange[50],
              shape: BoxShape.circle,
            ),
            child: Icon(
              (activity['status'] == 'Completed')
                  ? Icons.check_circle_outline
                  : Icons.pending_outlined,
              color: (activity['status'] == 'Completed')
                  ? Colors.green
                  : Colors.orange,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity['action'] as String,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  activity['time'] as String,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: (activity['status'] == 'Completed')
                  ? Colors.green[50]
                  : Colors.orange[50],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              activity['status'] as String,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: (activity['status'] == 'Completed')
                    ? Colors.green[800]
                    : Colors.orange[800],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey[300]!)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            // Home
            _buildBottomNavItem(
              index: 0,
              icon: Icons.home_filled,
              label: 'Home',
              isActive: _currentIndex == 0,
            ),

            // Search
            _buildBottomNavItem(
              index: 1,
              icon: Icons.search,
              label: 'search',
              isActive: _currentIndex == 1,
            ),

            // Activity (Special styling with purple pill)
            _buildActivityNavItem(),

            // More
            _buildBottomNavItem(
              index: 3,
              icon: Icons.more_vert,
              label: 'more',
              isActive: _currentIndex == 3,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavItem({
    required int index,
    required IconData icon,
    required String label,
    required bool isActive,
  }) {
    return GestureDetector(
      onTap: () => _onBottomNavTapped(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isActive ? _primaryBlue : Colors.black,
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
              color: isActive ? _primaryBlue : Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityNavItem() {
    return GestureDetector(
      onTap: () => _onBottomNavTapped(2),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: _purplePill,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(
              Icons.monitor_heart_outlined,
              color: Colors.black,
              size: 20,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Activity',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  void _onBottomNavTapped(int index) {
    setState(() {
      _currentIndex = index;
    });

    // Navigation logic
    switch (index) {
      case 0: // Home
        Navigator.of(context).pushNamedAndRemoveUntil(
          '/subject-teacher/home',
              (route) => false,
        );
        break;
      case 1: // Search
        Navigator.pushNamed(context, '/subject-teacher/search');
        break;
      case 2: // Activity
      // Already on activity page
        break;
      case 3: // More (Settings)
        Navigator.pushNamed(context, '/subject-teacher/more');
        break;
    }
  }
}