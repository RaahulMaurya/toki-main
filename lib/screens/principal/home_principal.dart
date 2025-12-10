import 'package:flutter/material.dart';
import '../../routes/principal_routes.dart';

class HomePrincipal extends StatefulWidget {
  const HomePrincipal({Key? key}) : super(key: key);

  @override
  State<HomePrincipal> createState() => _HomePrincipalState();
}

class _HomePrincipalState extends State<HomePrincipal> {
  int _currentIndex = 0;
  bool _showAlert = true;
  bool _isTelugu = true;

  void _toggleLanguage() {
    setState(() {
      _isTelugu = !_isTelugu;
    });
  }

  void _onBottomNavTap(int index) {
    if (index == _currentIndex) return;

    setState(() {
      _currentIndex = index;
    });

    switch (index) {
      case 0:
      // Already on home - scroll to top if needed
        break;
      case 1:
        Navigator.pushNamed(context, PrincipalRoutes.search);
        break;
      case 2:
        Navigator.pushNamed(context, PrincipalRoutes.activity);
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 16),
              _buildHeroSection(),
              const SizedBox(height: 12),
              if (_showAlert) _buildAlertBanner(),
              const SizedBox(height: 16),
              _buildAttendanceOverviewCard(),
              const SizedBox(height: 16),
              _buildPrimaryActionGrid(),
              const SizedBox(height: 16),
              _buildGradesAnalyticsCard(),
              const SizedBox(height: 16),
              _buildPendingApprovalsCard(),
              const SizedBox(height: 16),
              _buildUpcomingEventsCard(),
              const SizedBox(height: 16),
              _buildTicketsCard(),
              const SizedBox(height: 16),
              _buildFleetManagementCard(),
              const SizedBox(height: 16),
              _buildSecondaryActionGrid(),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
          GestureDetector(
            onTap: _toggleLanguage,
            child: Container(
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
          ),
        ],
      ),
    );
  }

  Widget _buildHeroSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF2563EB),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Saturday, November 9, 2025',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Dr. Ramesh Sharma',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Principal',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 13,
            ),
          ),
          const Text(
            'Aditya International School',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: Colors.white.withOpacity(0.15),
              ),
            ),
            child: Row(
              children: [
                _buildMetricItem('850', 'Total Students'),
                _verticalDivider(),
                _buildMetricItem('45', 'Total Teachers'),
                _verticalDivider(),
                _buildMetricItem('20', 'Total Classes'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricItem(String value, String label) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _verticalDivider() {
    return Container(
      width: 1,
      height: 30,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      color: Colors.white.withOpacity(0.25),
    );
  }

  Widget _buildAlertBanner() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFFFF1F2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFDC2626)),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 36, 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.warning_amber_rounded,
                  color: Color(0xFFDC2626),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Cyclone Alert - School Closed',
                        style: TextStyle(
                          color: Color(0xFFB91C1C),
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Due to severe cyclone warning, school will remain closed on October 21-22, 2025. Stay safe!',
                        style: TextStyle(
                          color: Color(0xFF7F1D1D),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 4,
            right: 4,
            child: IconButton(
              visualDensity: VisualDensity.compact,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              icon: const Icon(
                Icons.close_rounded,
                size: 18,
                color: Color(0xFF991B1B),
              ),
              onPressed: () {
                setState(() {
                  _showAlert = false;
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAttendanceOverviewCard() {
    return _Card(
      onTap: () {
        Navigator.pushNamed(context, PrincipalRoutes.attendanceAnalytics);
      },
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _iconCircle(
                icon: Icons.calendar_today_rounded,
                bgColor: const Color(0xFFE6F9ED),
                iconColor: const Color(0xFF16A34A),
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Attendance Overview',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFE6F9ED),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Text(
                  'Today',
                  style: TextStyle(
                    color: Color(0xFF16A34A),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: const [
              _AttendanceStat(
                label: 'Present',
                value: '798',
                color: Color(0xFF16A34A),
              ),
              _AttendanceStat(
                label: 'Absent',
                value: '52',
                color: Color(0xFFDC2626),
              ),
              _AttendanceStat(
                label: 'Rate',
                value: '94%',
                color: Colors.black87,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, PrincipalRoutes.attendanceAnalytics);
              },
              child: const Text(
                'View Details >',
                style: TextStyle(
                  color: Color(0xFF2563EB),
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrimaryActionGrid() {
    return Row(
      children: [
        Expanded(
          child: _ActionCard(
            title: 'Take Attendance',
            subtitle: 'Any Class',
            icon: Icons.event_available_rounded,
            iconBgColor: const Color(0xFFE6F9ED),
            iconColor: const Color(0xFF16A34A),
            onTap: () {
              Navigator.pushNamed(context, PrincipalRoutes.takeAttendance);
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _ActionCard(
            title: 'Upload Grades',
            subtitle: 'Any Class',
            icon: Icons.upload_file_rounded,
            iconBgColor: const Color(0xFFF3E8FF),
            iconColor: const Color(0xFF7C3AED),
            onTap: () {
              Navigator.pushNamed(context, PrincipalRoutes.uploadGrades);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildGradesAnalyticsCard() {
    return _Card(
      onTap: () {
        Navigator.pushNamed(context, PrincipalRoutes.gradesAnalytics);
      },
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _iconCircle(
                icon: Icons.show_chart_rounded,
                bgColor: const Color(0xFFE0ECFF),
                iconColor: const Color(0xFF2563EB),
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Grades Analytics',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Text(
                  'unit exam',
                  style: TextStyle(
                    color: Color(0xFF6B7280),
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: const [
              Expanded(
                child: _MetricText(
                  label: 'Average Performance',
                  value: '82%',
                ),
              ),
              Expanded(
                child: _MetricText(
                  label: 'All Class Average',
                  value: '78.5%',
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, PrincipalRoutes.gradesAnalytics);
              },
              child: const Text(
                'View Details >',
                style: TextStyle(
                  color: Color(0xFF2563EB),
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPendingApprovalsCard() {
    return _Card(
      onTap: () {
        Navigator.pushNamed(context, PrincipalRoutes.pendingApprovals);
      },
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _iconCircle(
                icon: Icons.checklist_rounded,
                bgColor: const Color(0xFFFFF7ED),
                iconColor: const Color(0xFFF97316),
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Pending Approvals',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF97316),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Text(
                  '10',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _approvalRow(
            title: 'Grade Approvals',
            count: '3',
            color: const Color(0xFFF97316),
            onTap: () {
              Navigator.pushNamed(context, PrincipalRoutes.pendingApprovals);
            },
          ),
          const SizedBox(height: 8),
          _approvalRow(
            title: 'Vice-Principal Approvals',
            count: '2',
            color: const Color(0xFF7C3AED),
            onTap: () {
              Navigator.pushNamed(context, PrincipalRoutes.pendingApprovals);
            },
          ),
          const SizedBox(height: 8),
          _approvalRow(
            title: 'Class Teacher Approvals',
            count: '5',
            color: const Color(0xFF0284C7),
            onTap: () {
              Navigator.pushNamed(context, PrincipalRoutes.pendingApprovals);
            },
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, PrincipalRoutes.pendingApprovals);
              },
              child: const Text(
                'View All >',
                style: TextStyle(
                  color: Color(0xFF2563EB),
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTicketsCard() {
    return _Card(
      padding: const EdgeInsets.all(14),
      onTap: () {
        _openMoreSection('tickets');
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _iconCircle(
                icon: Icons.receipt_long_rounded,
                bgColor: const Color(0xFFFFEBEB),
                iconColor: const Color(0xFFDC2626),
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Tickets',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFDC2626),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Text(
                  '8',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _approvalRow(
            title: 'Raised Tickets',
            count: '5',
            color: const Color(0xFFDC2626),
            onTap: () {
              _openMoreSection('raisedTickets');
            },
          ),
          const SizedBox(height: 8),
          _approvalRow(
            title: 'In Progress',
            count: '3',
            color: const Color(0xFFD97706),
            onTap: () {
              _openMoreSection('inProgressTickets');
            },
          ),
        ],
      ),
    );
  }

  Widget _buildUpcomingEventsCard() {
    return _Card(
      padding: const EdgeInsets.all(14),
      onTap: () {
        _openMoreSection('events');
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _iconCircle(
                icon: Icons.event_rounded,
                bgColor: const Color(0xFFE0ECFF),
                iconColor: const Color(0xFF2563EB),
              ),
              const SizedBox(width: 8),
              const Text(
                'Upcoming Events',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _eventRow(
            date: 'Nov 15',
            title: 'Annual Sports Day',
            description: 'Annual sports day celebration with various competitions',
          ),
          const SizedBox(height: 8),
          _eventRow(
            date: 'Nov 20',
            title: 'Parent-Teacher Meeting',
            description: 'Monthly parent-teacher meeting to discuss student progress',
          ),
          const SizedBox(height: 8),
          _eventRow(
            date: 'Nov 25',
            title: 'Science Exhibition',
            description: 'Students showcase their science projects and experiments',
          ),
        ],
      ),
    );
  }

  Widget _buildFleetManagementCard() {
    return _Card(
      padding: const EdgeInsets.all(14),
      onTap: () {
        Navigator.pushNamed(context, PrincipalRoutes.fleetManagement);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _iconCircle(
                icon: Icons.directions_bus_filled_rounded,
                bgColor: const Color(0xFFFFF7ED),
                iconColor: const Color(0xFFF97316),
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Fleet Management',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, PrincipalRoutes.fleetManagement);
                },
                child: const Text(
                  'View Details >',
                  style: TextStyle(
                    color: Color(0xFF2563EB),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Expanded(
                child: _MetricText(
                  label: 'Total Buses',
                  value: '6',
                ),
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE6F9ED),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: const Text(
                        '4',
                        style: TextStyle(
                          color: Color(0xFF16A34A),
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Text(
                      'Active Trips',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSecondaryActionGrid() {
    return Row(
      children: [
        Expanded(
          child: _ActionCard(
            title: 'Manage Timetable',
            subtitle: 'All Classes',
            icon: Icons.schedule_rounded,
            iconBgColor: const Color(0xFFE0ECFF),
            iconColor: const Color(0xFF2563EB),
            onTap: () {
              _openMoreSection('timetable');
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _ActionCard(
            title: 'Announcements',
            subtitle: 'To Teachers',
            icon: Icons.campaign_rounded,
            iconBgColor: const Color(0xFFFFF7ED),
            iconColor: const Color(0xFFF97316),
            onTap: () {
              Navigator.pushNamed(context, PrincipalRoutes.announcements);
            },
          ),
        ),
      ],
    );
  }

  Widget _iconCircle({
    required IconData icon,
    required Color bgColor,
    required Color iconColor,
  }) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(
        icon,
        size: 18,
        color: iconColor,
      ),
    );
  }

  Widget _approvalRow({
    required String title,
    required String count,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.black87,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: color.withOpacity(0.08),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                count,
                style: TextStyle(
                  color: color,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _eventRow({
    required String date,
    required String title,
    required String description,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 64,
          padding: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFFF3F4F6),
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.center,
          child: Text(
            date,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF374151),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                description,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF6B7280),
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
      onTap: _onBottomNavTap,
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
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            blurRadius: 10,
            spreadRadius: -4,
            offset: const Offset(0, 6),
            color: Colors.black.withOpacity(0.05),
          ),
        ],
      ),
      child: child,
    );

    if (onTap == null) return widget;

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: widget,
    );
  }
}

class _AttendanceStat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _AttendanceStat({
    Key? key,
    required this.label,
    required this.value,
    required this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 17,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF6B7280),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconBgColor;
  final Color iconColor;
  final VoidCallback onTap;

  const _ActionCard({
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
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              size: 18,
              color: iconColor,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF6B7280),
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricText extends StatelessWidget {
  final String label;
  final String value;

  const _MetricText({
    Key? key,
    required this.label,
    required this.value,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF6B7280),
          ),
        ),
      ],
    );
  }
}