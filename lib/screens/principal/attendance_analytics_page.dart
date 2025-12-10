import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../widgets/common_widgets.dart';
import '../../routes/principal_routes.dart';

class AttendanceAnalyticsPage extends StatefulWidget {
  const AttendanceAnalyticsPage({super.key});

  @override
  State<AttendanceAnalyticsPage> createState() => _AttendanceAnalyticsPageState();
}

class _AttendanceAnalyticsPageState extends State<AttendanceAnalyticsPage> {
  int _currentIndex = 0;
  int _selectedTimeFilter = 0;
  bool _isTelugu = true;
  bool _sortAscending = false;
  final List<String> _timeFilters = ['Today', 'This Week', 'This Month', '6 Month'];

  // Original mock data
  List<Map<String, dynamic>> _classBreakdown = [
    {
      'className': 'Class 10-A',
      'section': 'Section A',
      'teacher': 'Mr. Rajesh Kumar',
      'percentage': 93.3,
      'present': 42,
      'absent': 3,
      'total': 45,
      'isHigh': false,
    },
    {
      'className': 'Class 10-B',
      'section': 'Section B',
      'teacher': 'Ms. Priya Sharma',
      'percentage': 90.9,
      'present': 40,
      'absent': 4,
      'total': 44,
      'isHigh': false,
    },
    {
      'className': 'Class 9-A',
      'section': 'Section A',
      'teacher': 'Mr. Suresh Patel',
      'percentage': 97.4,
      'present': 38,
      'absent': 1,
      'total': 39,
      'isHigh': true,
    },
    {
      'className': 'Class 9-B',
      'section': 'Section B',
      'teacher': 'Ms. Anjali Singh',
      'percentage': 95.0,
      'present': 38,
      'absent': 2,
      'total': 40,
      'isHigh': true,
    },
    {
      'className': 'Class 8-A',
      'section': 'Section A',
      'teacher': 'Mr. Vikram Reddy',
      'percentage': 92.1,
      'present': 35,
      'absent': 3,
      'total': 38,
      'isHigh': false,
    },
    {
      'className': 'Class 8-B',
      'section': 'Section B',
      'teacher': 'Ms. Kavita Joshi',
      'percentage': 96.2,
      'present': 38,
      'absent': 1,
      'total': 39,
      'isHigh': true,
    },
  ];

  // Data for different time filters
  final Map<int, List<Map<String, dynamic>>> _timeFilterData = {
    0: [
      {
        'className': 'Class 10-A',
        'section': 'Section A',
        'teacher': 'Mr. Rajesh Kumar',
        'percentage': 93.3,
        'present': 42,
        'absent': 3,
        'total': 45,
        'isHigh': false,
      },
      {
        'className': 'Class 10-B',
        'section': 'Section B',
        'teacher': 'Ms. Priya Sharma',
        'percentage': 90.9,
        'present': 40,
        'absent': 4,
        'total': 44,
        'isHigh': false,
      },
      {
        'className': 'Class 9-A',
        'section': 'Section A',
        'teacher': 'Mr. Suresh Patel',
        'percentage': 97.4,
        'present': 38,
        'absent': 1,
        'total': 39,
        'isHigh': true,
      },
    ],
    1: [
      {
        'className': 'Class 10-A',
        'section': 'Section A',
        'teacher': 'Mr. Rajesh Kumar',
        'percentage': 91.5,
        'present': 215,
        'absent': 20,
        'total': 235,
        'isHigh': false,
      },
      {
        'className': 'Class 10-B',
        'section': 'Section B',
        'teacher': 'Ms. Priya Sharma',
        'percentage': 94.2,
        'present': 228,
        'absent': 14,
        'total': 242,
        'isHigh': true,
      },
      {
        'className': 'Class 9-A',
        'section': 'Section A',
        'teacher': 'Mr. Suresh Patel',
        'percentage': 96.8,
        'present': 210,
        'absent': 7,
        'total': 217,
        'isHigh': true,
      },
      {
        'className': 'Class 8-B',
        'section': 'Section B',
        'teacher': 'Ms. Kavita Joshi',
        'percentage': 89.3,
        'present': 192,
        'absent': 23,
        'total': 215,
        'isHigh': false,
      },
    ],
    2: [
      {
        'className': 'Class 10-A',
        'section': 'Section A',
        'teacher': 'Mr. Rajesh Kumar',
        'percentage': 92.8,
        'present': 890,
        'absent': 69,
        'total': 959,
        'isHigh': true,
      },
      {
        'className': 'Class 9-A',
        'section': 'Section A',
        'teacher': 'Mr. Suresh Patel',
        'percentage': 96.5,
        'present': 845,
        'absent': 31,
        'total': 876,
        'isHigh': true,
      },
      {
        'className': 'Class 8-B',
        'section': 'Section B',
        'teacher': 'Ms. Kavita Joshi',
        'percentage': 90.2,
        'present': 760,
        'absent': 83,
        'total': 843,
        'isHigh': false,
      },
      {
        'className': 'Class 7-A',
        'section': 'Section A',
        'teacher': 'Mr. Ramesh Iyer',
        'percentage': 88.7,
        'present': 720,
        'absent': 91,
        'total': 811,
        'isHigh': false,
      },
    ],
    3: [
      {
        'className': 'Class 10-A',
        'section': 'Section A',
        'teacher': 'Mr. Rajesh Kumar',
        'percentage': 94.1,
        'present': 2540,
        'absent': 159,
        'total': 2699,
        'isHigh': true,
      },
      {
        'className': 'Class 9-A',
        'section': 'Section A',
        'teacher': 'Mr. Suresh Patel',
        'percentage': 97.2,
        'present': 2480,
        'absent': 71,
        'total': 2551,
        'isHigh': true,
      },
      {
        'className': 'Class 8-B',
        'section': 'Section B',
        'teacher': 'Ms. Kavita Joshi',
        'percentage': 91.8,
        'present': 2180,
        'absent': 195,
        'total': 2375,
        'isHigh': true,
      },
      {
        'className': 'Class 7-A',
        'section': 'Section A',
        'teacher': 'Mr. Ramesh Iyer',
        'percentage': 89.5,
        'present': 2080,
        'absent': 245,
        'total': 2325,
        'isHigh': false,
      },
      {
        'className': 'Class 6-B',
        'section': 'Section B',
        'teacher': 'Ms. Sunita Rao',
        'percentage': 85.3,
        'present': 1850,
        'absent': 320,
        'total': 2170,
        'isHigh': false,
      },
    ],
  };

  // Overall attendance data for different time filters
  final Map<int, Map<String, dynamic>> _overallAttendanceData = {
    0: {'present': 398, 'absent': 31, 'rate': 92.8, 'totalStudents': 850},
    1: {'present': 2350, 'absent': 210, 'rate': 91.8, 'totalStudents': 2560},
    2: {'present': 8960, 'absent': 850, 'rate': 91.3, 'totalStudents': 9810},
    3: {'present': 25400, 'absent': 2380, 'rate': 91.4, 'totalStudents': 27780},
  };

  void _toggleLanguage() {
    setState(() {
      _isTelugu = !_isTelugu;
    });
  }

  void _toggleSortOrder() {
    setState(() {
      _sortAscending = !_sortAscending;
      _sortClassBreakdown();
    });
  }

  void _sortClassBreakdown() {
    _classBreakdown.sort((a, b) {
      final double percentageA = a['percentage'] as double;
      final double percentageB = b['percentage'] as double;
      return _sortAscending
          ? percentageA.compareTo(percentageB)
          : percentageB.compareTo(percentageA);
    });
  }

  void _updateDataForFilter(int index) {
    setState(() {
      _selectedTimeFilter = index;
      _classBreakdown = List.from(_timeFilterData[index] ?? []);
      _sortClassBreakdown();
    });
  }

  void _navigateTo(String routeName, {Map<String, dynamic>? arguments}) {
    Navigator.pushNamed(context, routeName, arguments: arguments);
  }

  void _onBottomNavTapped(int index) {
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
        break;
      case 3:
        _navigateTo(PrincipalRoutes.morePage);
        break;
    }
  }

  @override
  void initState() {
    super.initState();
    _sortClassBreakdown();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              _buildHeader(),
              const SizedBox(height: 16),

              // Attendance Overview Card
              _buildAttendanceOverviewCard(),
              const SizedBox(height: 16),

              // Time Filter Tabs
              _buildTimeFilterTabs(),
              const SizedBox(height: 24),

              // Class-wise Breakdown with Sort Button
              _buildClassBreakdownSection(),
              const SizedBox(height: 24),

              // Footer Action Buttons
              _buildFooterActions(),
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
          // School Logo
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
          // Language Toggle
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

  Widget _buildAttendanceOverviewCard() {
    final data = _overallAttendanceData[_selectedTimeFilter]!;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF10B981),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.calendar_today_rounded,
                    size: 18,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'Attendance Overview',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    _timeFilters[_selectedTimeFilter],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _AttendanceStat(
                  label: 'Present',
                  value: '${data['present']}',
                  color: Colors.white,
                ),
                _AttendanceStat(
                  label: 'Absent',
                  value: '${data['absent']}',
                  color: Colors.white,
                ),
                _AttendanceStat(
                  label: 'Rate',
                  value: '${data['rate']}%',
                  color: Colors.white,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeFilterTabs() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 44,
        decoration: BoxDecoration(
          color: const Color(0xFFE5E7EB),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: List.generate(_timeFilters.length, (index) {
            final isSelected = index == _selectedTimeFilter;
            return Expanded(
              child: GestureDetector(
                onTap: () => _updateDataForFilter(index),
                child: Container(
                  margin: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFF10B981) : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text(
                      _timeFilters[index],
                      style: TextStyle(
                        color: isSelected ? Colors.white : const Color(0xFF374151),
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _buildClassBreakdownSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header with Sort Button
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Class-wise Breakdown',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
              ),
              // Sort Button
              GestureDetector(
                onTap: _toggleSortOrder,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFFE5E7EB)),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        _sortAscending ? Icons.arrow_upward : Icons.arrow_downward,
                        size: 16,
                        color: const Color(0xFF1D4ED8),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        _sortAscending ? 'Low to High' : 'High to Low',
                        style: const TextStyle(
                          color: Color(0xFF1D4ED8),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Class List
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _classBreakdown.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final classData = _classBreakdown[index];
              return _buildClassBreakdownCard(classData);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildClassBreakdownCard(Map<String, dynamic> classData) {
    final double percentage = (classData['percentage'] as num).toDouble();
    final Color primaryColor = classData['isHigh'] as bool
        ? const Color(0xFF10B981)
        : const Color(0xFF1D4ED8);

    return GestureDetector(
      onTap: () {
        _navigateTo(PrincipalRoutes.classDetails, arguments: classData);
      },
      child: Container(
        padding: const EdgeInsets.all(16),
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
        child: Row(
          children: [
            // Class Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    classData['className'].toString(),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Class Teacher: ${classData['teacher']}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Stats Row
                  Row(
                    children: [
                      _ClassStat(
                        label: 'Present',
                        value: '${classData['present']}',
                        color: const Color(0xFF10B981),
                      ),
                      const SizedBox(width: 12),
                      _ClassStat(
                        label: 'Absent',
                        value: '${classData['absent']}',
                        color: const Color(0xFFEF4444),
                      ),
                      const SizedBox(width: 12),
                      _ClassStat(
                        label: 'Total',
                        value: '${classData['total']}',
                        color: Colors.black,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            // Pie Chart for Percentage
            _buildSmallPieChart(percentage, primaryColor: primaryColor),
          ],
        ),
      ),
    );
  }

  Widget _buildSmallPieChart(double percentage, {required Color primaryColor}) {
    return SizedBox(
      width: 70,
      height: 70,
      child: Stack(
        children: [
          PieChart(
            PieChartData(
              startDegreeOffset: -90,
              sectionsSpace: 0,
              centerSpaceRadius: 20,
              sections: [
                PieChartSectionData(
                  color: primaryColor,
                  value: percentage,
                  title: '',
                  radius: 15,
                  showTitle: false,
                ),
                PieChartSectionData(
                  color: Colors.grey[200],
                  value: 100 - percentage,
                  title: '',
                  radius: 15,
                  showTitle: false,
                ),
              ],
            ),
          ),
          Center(
            child: Text(
              '${percentage.toStringAsFixed(0)}%',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooterActions() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          // Download Report Button
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () {
                _showDownloadConfirmation();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF10B981),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 0,
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.download, size: 20),
                  SizedBox(width: 8),
                  Text(
                    'Download Report (PDF)',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Share Button
          SizedBox(
            width: double.infinity,
            height: 50,
            child: OutlinedButton(
              onPressed: () {
                _showShareOptions();
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF10B981),
                side: const BorderSide(color: Color(0xFF10B981)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                backgroundColor: Colors.white,
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.share, size: 20),
                  SizedBox(width: 8),
                  Text(
                    'Share',
                    style: TextStyle(
                      color: Color(0xFF10B981),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showDownloadConfirmation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Download Report'),
        content: const Text('The attendance report will be downloaded in PDF format.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Color(0xFF6B7280))),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Report download started'),
                  backgroundColor: Color(0xFF10B981),
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF10B981)),
            child: const Text('Download', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showShareOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16))
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Share Report',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildShareOption(Icons.email, 'Email'),
                _buildShareOption(Icons.chat, 'WhatsApp'),
                _buildShareOption(Icons.cloud_upload, 'Drive'),
                _buildShareOption(Icons.copy, 'Copy Link'),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'Cancel',
                  style: TextStyle(color: Color(0xFF6B7280)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShareOption(IconData icon, String label) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: const Color(0xFF10B981).withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: const Color(0xFF10B981), size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      onTap: _onBottomNavTapped,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: const Color(0xFF1D4ED8),
      unselectedItemColor: const Color(0xFF6B7280),
      selectedFontSize: 12,
      unselectedFontSize: 12,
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
          icon: Icon(Icons.show_chart_rounded),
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

// Helper Widgets
class _AttendanceStat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _AttendanceStat({
    required this.label,
    required this.value,
    required this.color,
  });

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
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }
}

class _ClassStat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _ClassStat({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            color: Color(0xFF6B7280),
          ),
        ),
      ],
    );
  }
}