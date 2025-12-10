// lib/screens/parents/home_parents.dart
import 'package:flutter/material.dart';
import '../../routes/parents_routes.dart';
import '../../widgets/common_widgets.dart';

class HomeParents extends StatefulWidget {
  const HomeParents({Key? key}) : super(key: key);

  @override
  _HomeParentsState createState() => _HomeParentsState();
}

class _HomeParentsState extends State<HomeParents> {
  int _currentIndex = 0;
  String _selectedLanguage = 'తెలుగు';
  bool _showAlert = true;

  // Color Palette extracted from images
  final Color _primaryOrange = const Color(0xFFFF5722);
  final Color _heroStatBg = const Color(0xFFF44336);
  final Color _scaffoldBg = const Color(0xFFF5F5F5);
  final Color _textPrimary = const Color(0xFF1F2937);
  final Color _textSecondary = const Color(0xFF6B7280);

  void _toggleLanguage() {
    setState(() {
      _selectedLanguage = _selectedLanguage == 'తెలుగు' ? 'English' : 'తెలుగు';
    });
  }

  // Navigation methods
  void _navigateToAttendance() => Navigator.pushNamed(context, ParentsRoutes.attendance);
  void _navigateToGrades() => Navigator.pushNamed(context, ParentsRoutes.grades);
  void _navigateToHomework() => Navigator.pushNamed(context, ParentsRoutes.homework);
  void _navigateToAnnouncements() => Navigator.pushNamed(context, ParentsRoutes.announcements);
  void _navigateToEvents() => Navigator.pushNamed(context, ParentsRoutes.events);
  void _navigateToBusTracking() => Navigator.pushNamed(context, ParentsRoutes.busTracking);
  void _navigateToTickets() => Navigator.pushNamed(context, ParentsRoutes.tickets);
  void _navigateToMoreOptions() => Navigator.pushNamed(context, ParentsRoutes.moreOptions);

  void _onBottomNavTap(int index) {
    setState(() => _currentIndex = index);
    switch (index) {
      case 0:
        break; // Already on Home
      case 1:
        Navigator.pushReplacementNamed(context, ParentsRoutes.reports);
        break;
      case 2:
        Navigator.pushReplacementNamed(context, ParentsRoutes.busTracking);
        break;
      case 3:
        _navigateToMoreOptions();
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _scaffoldBg,
      body: SafeArea(
        child: Column(
          children: [
            // 1. App Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: _primaryOrange,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      "A",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Aditya International School",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        "Powered by Toki Tech",
                        style: TextStyle(
                          color: Colors.grey[500],
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: _toggleLanguage,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey[300]!),
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.white,
                      ),
                      child: Text(
                        _selectedLanguage,
                        style: TextStyle(
                          color: _primaryOrange,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // 2. Scrollable Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Hero Section
                    _buildHeroSection(),
                    const SizedBox(height: 16),

                    // Alert Banner
                    if (_showAlert) ...[
                      _buildAlertBanner(),
                      const SizedBox(height: 16),
                    ],

                    // TODAY'S VIEW TILE - Shows comprehensive daily information
                    _buildGenericCard(
                      onTap: () {
                        // Can navigate to a detailed daily schedule page
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Detailed daily schedule view')),
                        );
                      },
                      icon: Icons.today_outlined,
                      iconColor: const Color(0xFF3B82F6),
                      iconBg: const Color(0xFFEFF6FF),
                      title: "Today's View",
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Row showing current day and date
                          Row(
                            children: [
                              Icon(Icons.calendar_today_outlined,
                                  size: 16, color: _textSecondary),
                              const SizedBox(width: 6),
                              Text(
                                "Saturday, November 9, 2025",
                                style: TextStyle(fontSize: 12, color: _textSecondary),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),

                          // Today Event (if any)
                          _buildTodayItem(
                            icon: Icons.event_available,
                            iconColor: const Color(0xFF7C3AED),
                            title: "Today Event",
                            status: "Parent-Teacher Meeting",
                            statusColor: const Color(0xFF7C3AED),
                            showDivider: true,
                          ),

                          // Today Attendance
                          _buildTodayItem(
                            icon: Icons.check_circle_outline,
                            iconColor: Colors.green,
                            title: "Today Attendance",
                            status: "Present",
                            statusColor: Colors.green,
                            showDivider: true,
                          ),

                          // Today Bus Tracking - Morning
                          _buildTodayItem(
                            icon: Icons.directions_bus,
                            iconColor: const Color(0xFFF59E0B),
                            title: "Morning Bus",
                            status: "On Time • 7:30 AM",
                            statusColor: const Color(0xFF10B981),
                            showDivider: true,
                          ),

                          // Today Classes (Periods)
                          _buildTodayItem(
                            icon: Icons.schedule,
                            iconColor: const Color(0xFF2563EB),
                            title: "Today's Classes",
                            status: "8 Periods",
                            statusColor: const Color(0xFF2563EB),
                            showDivider: true,
                          ),

                          // Show today's timetable
                          Container(
                            margin: const EdgeInsets.only(left: 28, bottom: 8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 4,
                                  children: const [
                                    PeriodChip(period: "1", subject: "Maths"),
                                    PeriodChip(period: "2", subject: "Science"),
                                    PeriodChip(period: "3", subject: "English"),
                                    PeriodChip(period: "4", subject: "Hindi"),
                                    PeriodChip(period: "5", subject: "Social"),
                                    PeriodChip(period: "6", subject: "PE"),
                                    PeriodChip(period: "7", subject: "Arts"),
                                    PeriodChip(period: "8", subject: "Computer"),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          // Evening Bus Status
                          _buildTodayItem(
                            icon: Icons.directions_bus,
                            iconColor: const Color(0xFFEA580C),
                            title: "Evening Bus",
                            status: "ETA: 3:45 PM",
                            statusColor: const Color(0xFFEA580C),
                            showDivider: true,
                          ),

                          // Today Homework
                          _buildTodayItem(
                            icon: Icons.assignment,
                            iconColor: const Color(0xFF9333EA),
                            title: "Today's Homework",
                            status: "2 Pending",
                            statusColor: const Color(0xFF9333EA),
                            showDivider: false,
                          ),

                          // Homework items
                          Container(
                            margin: const EdgeInsets.only(left: 28, top: 8),
                            child: Column(
                              children: [
                                _buildHomeworkItem(
                                  "Mathematics - Exercise 5.2",
                                  "Due Today",
                                  const Color(0xFFFFF7ED),
                                  const Color(0xFFEA580C),
                                ),
                                const SizedBox(height: 6),
                                _buildHomeworkItem(
                                  "Science - Lab Report",
                                  "Due Tomorrow",
                                  const Color(0xFFEFF6FF),
                                  const Color(0xFF2563EB),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // ATTENDANCE ANALYTICS TILE - Changed from "Today's Info"
                    _buildGenericCard(
                      onTap: _navigateToAttendance,
                      icon: Icons.analytics_outlined,
                      iconColor: const Color(0xFF10B981),
                      iconBg: const Color(0xFFD1FAE5),
                      title: "Attendance Analytics",
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Overall attendance percentage
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "This Month",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      color: _textPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    "November 2025",
                                    style: TextStyle(
                                      color: _textSecondary,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                padding:
                                const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFD1FAE5),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  "95.5%",
                                  style: TextStyle(
                                    color: const Color(0xFF059669),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          // Attendance breakdown
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildAttendanceStat("21", "Present", Colors.green),
                              _buildAttendanceStat("1", "Absent", Colors.red),
                              _buildAttendanceStat("22", "Total", Colors.blue),
                            ],
                          ),
                          const SizedBox(height: 16),

                          // Attendance trend
                          Row(
                            children: [
                              Icon(Icons.trending_up, size: 16, color: Colors.green),
                              const SizedBox(width: 6),
                              Text(
                                "Trend: +2% from last month",
                                style: TextStyle(color: _textSecondary, fontSize: 12),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),

                          // View detailed analytics link
                          GestureDetector(
                            onTap: _navigateToAttendance,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: const [
                                Text(
                                  "View detailed analytics ",
                                  style: TextStyle(
                                    color: Colors.blue,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                ),
                                Icon(Icons.arrow_forward, size: 14, color: Colors.blue),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Grades Card
                    _buildGenericCard(
                      onTap: _navigateToGrades,
                      icon: Icons.star_border,
                      iconColor: const Color(0xFFF59E0B),
                      iconBg: const Color(0xFFFEF3C7),
                      title: "Latest Grades",
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Mid-term Exam",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      color: _textPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    "October 2025",
                                    style: TextStyle(color: _textSecondary, fontSize: 12),
                                  ),
                                ],
                              ),
                              Container(
                                padding:
                                const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFD1FAE5),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Text(
                                  "A+ Grade",
                                  style: TextStyle(
                                    color: Color(0xFF059669),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Overall Score: 92%",
                            style: TextStyle(color: _textSecondary, fontSize: 13),
                          ),
                          const SizedBox(height: 12),

                          // Grade breakdown
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _buildGradeStat("Rank", "3rd"),
                              _buildGradeStat("Subjects", "8"),
                              _buildGradeStat("Avg Score", "92%"),
                            ],
                          ),
                          const SizedBox(height: 12),

                          GestureDetector(
                            onTap: _navigateToGrades,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: const [
                                Text(
                                  "View report card ",
                                  style: TextStyle(
                                    color: Colors.blue,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                ),
                                Icon(Icons.arrow_forward, size: 14, color: Colors.blue),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Bus Tracking Card
                    _buildGenericCard(
                      onTap: _navigateToBusTracking,
                      icon: Icons.directions_bus_filled_outlined,
                      iconColor: const Color(0xFFF59E0B),
                      iconBg: const Color(0xFFFFF7ED),
                      title: "Bus Tracking",
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF10B981),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                "Bus Route 5 • KA-01-AB-1234",
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: _textPrimary,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "Currently at: Sector 12 • ETA: 15 mins",
                            style: TextStyle(color: _textSecondary, fontSize: 12),
                          ),
                          const SizedBox(height: 12),

                          // Bus schedule
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _buildBusSchedule("Morning", "7:30 AM", "On Time"),
                              _buildBusSchedule("Evening", "3:45 PM", "Scheduled"),
                            ],
                          ),
                          const SizedBox(height: 8),
                          GestureDetector(
                            onTap: _navigateToBusTracking,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: const [
                                Text(
                                  "View live tracking ",
                                  style: TextStyle(
                                    color: Colors.blue,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                ),
                                Icon(Icons.arrow_forward, size: 14, color: Colors.blue),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Upcoming Events
                    _buildGenericCard(
                      onTap: _navigateToEvents,
                      icon: Icons.calendar_today,
                      iconColor: const Color(0xFF2563EB),
                      iconBg: const Color(0xFFEFF6FF),
                      title: "Upcoming Events",
                      child: Column(
                        children: [
                          _buildEventRow("Parent-Teacher Meeting", "Nov 15"),
                          const SizedBox(height: 10),
                          _buildEventRow("Annual Sports Day", "Nov 25"),
                          const SizedBox(height: 10),
                          _buildEventRow("Science Exhibition", "Dec 5"),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Recent Updates
                    _buildGenericCard(
                      onTap: _navigateToAnnouncements,
                      icon: Icons.info_outline,
                      iconColor: const Color(0xFFDC2626),
                      iconBg: const Color(0xFFFEE2E2),
                      title: "Recent Updates",
                      child: Column(
                        children: [
                          _buildUpdateItem(
                            isNew: true,
                            time: "2 hours ago",
                            text:
                            "School will remain closed on Nov 11 due to public holiday",
                          ),
                          const SizedBox(height: 12),
                          _buildUpdateItem(
                            isNew: false,
                            time: "Yesterday",
                            text:
                            "Mid-term exam results published. Check Grades section.",
                          ),
                          const SizedBox(height: 12),
                          _buildUpdateItem(
                            isNew: false,
                            time: "2 days ago",
                            text: "Parent-Teacher meeting scheduled for Nov 15",
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Tickets Card
                    _buildGenericCard(
                      onTap: _navigateToTickets,
                      icon: Icons.chat_bubble_outline,
                      iconColor: const Color(0xFF10B981),
                      iconBg: const Color(0xFFD1FAE5),
                      title: "Support Tickets",
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _buildTicketStat("Active", "1", Colors.orange),
                              _buildTicketStat("Resolved", "3", Colors.green),
                              _buildTicketStat("Total", "4", Colors.blue),
                            ],
                          ),
                          const SizedBox(height: 8),
                          GestureDetector(
                            onTap: _navigateToTickets,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: const [
                                Text(
                                  "View all tickets ",
                                  style: TextStyle(
                                    color: Colors.blue,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                ),
                                Icon(Icons.arrow_forward, size: 14, color: Colors.blue),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onBottomNavTap,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: _primaryOrange,
        unselectedItemColor: Colors.grey,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt),
            label: "Reports",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.directions_bus_outlined),
            label: "Bus",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view),
            label: "More",
          ),
        ],
      ),
    );
  }

  // --- Hero Section ---
  Widget _buildHeroSection() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: _primaryOrange,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.2),
                  ),
                  child: const Icon(Icons.person_outline, color: Colors.white, size: 28),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Ananya Sharma",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      "Class 8B • Roll No. 12",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildHeroStatPill("95%", "Attendance"),
                const SizedBox(width: 10),
                _buildHeroStatPill("A+", "Grade"),
                const SizedBox(width: 10),
                _buildHeroStatPill("3", "Homework"),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              border: const Border(top: BorderSide(color: Colors.white24)),
            ),
            child: Row(
              children: const [
                Icon(Icons.calendar_today_outlined, color: Colors.white70, size: 14),
                SizedBox(width: 8),
                Text(
                  "Saturday, November 9, 2025",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroStatPill(String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: _heroStatBg,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Alert Banner ---
  Widget _buildAlertBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF2F2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFECACA)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: const [
                  Icon(Icons.warning_amber_rounded, color: Color(0xFFDC2626), size: 20),
                  SizedBox(width: 8),
                  Text(
                    "Cyclone Alert - School Closed",
                    style: TextStyle(
                      color: Color(0xFF7F1D1D),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () => setState(() => _showAlert = false),
                child: const Icon(Icons.close, size: 18, color: Color(0xFF7F1D1D)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            "Due to severe cyclone warning, school will remain closed on October 21-22, 2025. Stay safe!",
            style: TextStyle(
              color: Color(0xFF7F1D1D),
              fontSize: 13,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  // --- Generic Card Builder ---
  Widget _buildGenericCard({
    required VoidCallback onTap,
    required IconData icon,
    required Color iconColor,
    required Color iconBg,
    required String title,
    required Widget child,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: iconBg,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        icon,
                        color: iconColor,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      title,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                        color: _textPrimary,
                      ),
                    ),
                  ],
                ),
                Icon(Icons.chevron_right, color: Colors.grey[400], size: 20),
              ],
            ),
            const SizedBox(height: 12),
            const Divider(height: 1, color: Color(0xFFF3F4F6)),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }

  // Today's View item builder
  Widget _buildTodayItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String status,
    required Color statusColor,
    required bool showDivider,
  }) {
    return Column(
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: iconColor),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 13,
                  color: _textPrimary,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                status,
                style: TextStyle(
                  color: statusColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        if (showDivider) ...[
          const SizedBox(height: 8),
          Divider(height: 1, color: Colors.grey.shade100),
          const SizedBox(height: 8),
        ],
      ],
    );
  }

  // Homework item widget
  Widget _buildHomeworkItem(String title, String dueText, Color badgeBg, Color badgeText) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              color: _textPrimary,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: badgeBg,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            dueText,
            style: TextStyle(
              color: badgeText,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  // Event row widget
  Widget _buildEventRow(String title, String date) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            color: _textPrimary,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          date,
          style: TextStyle(
            color: _textSecondary,
            fontSize: 13,
          ),
        ),
      ],
    );
  }

  // Update item widget
  Widget _buildUpdateItem({required bool isNew, required String time, required String text}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (isNew)
              Container(
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFE4E6),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  "New",
                  style: TextStyle(
                    color: Color(0xFFE11D48),
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            Text(
              time,
              style: TextStyle(
                color: _textSecondary,
                fontSize: 11,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          text,
          style: TextStyle(
            color: _textPrimary,
            fontSize: 13,
            height: 1.3,
          ),
        ),
      ],
    );
  }

  // Attendance stat widget
  Widget _buildAttendanceStat(String value, String label, Color color) {
    return Column(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(
            value,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: _textSecondary,
            fontSize: 11,
          ),
        ),
      ],
    );
  }

  // Grade stat widget
  Widget _buildGradeStat(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: _textPrimary,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: _textSecondary,
          ),
        ),
      ],
    );
  }

  // Bus schedule widget
  Widget _buildBusSchedule(String session, String time, String status) {
    Color statusColor = status == "On Time" ? Colors.green : Colors.orange;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: statusColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              session,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: _textPrimary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          time,
          style: TextStyle(
            fontSize: 11,
            color: _textSecondary,
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: statusColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            status,
            style: TextStyle(
              fontSize: 10,
              color: statusColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  // Ticket stat widget
  Widget _buildTicketStat(String label, String value, Color color) {
    return Column(
      children: [
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(
            value,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: _textSecondary,
          ),
        ),
      ],
    );
  }
}

// Period Chip widget for Today's Classes (moved outside the class)
class PeriodChip extends StatelessWidget {
  final String period;
  final String subject;

  const PeriodChip({
    Key? key,
    required this.period,
    required this.subject,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        "$period. $subject",
        style: const TextStyle(
          fontSize: 10,
          color: Colors.grey,
        ),
      ),
    );
  }
}