import 'package:flutter/material.dart';
import '../../widgets/common_widgets.dart';
import '../../routes/principal_routes.dart';

class StudentSearchPage extends StatefulWidget {
  const StudentSearchPage({super.key});

  @override
  State<StudentSearchPage> createState() => _StudentSearchPageState();
}

class _StudentSearchPageState extends State<StudentSearchPage> {
  int _currentIndex = 1;
  int _selectedFilter = 0;
  bool _isTelugu = true;
  final TextEditingController _searchController = TextEditingController();
  final List<String> _filters = ['All Classes', 'Class 8A', 'Class 10A', 'Class 12B', 'Class 11', 'Class 9A'];

  final List<Map<String, dynamic>> _students = [
    {
      'name': 'Rajesh Singh',
      'details': '10A • STU-2021-001',
      'avgGrade': 45.0,
      'attendance': 78.0,
      'status': 'Critical',
      'isCritical': true,
    },
    {
      'name': 'Rachit Pandey',
      'details': '9B • STU-2021-045',
      'avgGrade': 82.0,
      'attendance': 92.0,
      'status': 'Good',
      'isCritical': false,
    },
    {
      'name': 'Kiriti Rai',
      'details': '11A • STU-2020-078',
      'avgGrade': 78.0,
      'attendance': 88.0,
      'status': 'Good',
      'isCritical': false,
    },
    {
      'name': 'Priya Sharma',
      'details': '8A • STU-2022-012',
      'avgGrade': 35.0,
      'attendance': 65.0,
      'status': 'Critical',
      'isCritical': true,
    },
    {
      'name': 'Amit Kumar',
      'details': '12A • STU-2019-123',
      'avgGrade': 85.0,
      'attendance': 95.0,
      'status': 'Excellent',
      'isCritical': false,
    },
  ];

  void _toggleLanguage() {
    setState(() {
      _isTelugu = !_isTelugu;
    });
  }

  void _navigateTo(String routeName, {Map<String, dynamic>? arguments}) {
    if (arguments != null) {
      Navigator.pushNamed(context, routeName, arguments: arguments);
    } else {
      Navigator.pushNamed(context, routeName);
    }
  }

  void _onFilterSelected(int index) {
    setState(() {
      _selectedFilter = index;
    });
  }

  void _onBottomNavTapped(int index) {
    setState(() {
      _currentIndex = index;
    });

    switch (index) {
      case 0:
        Navigator.of(context).pushNamedAndRemoveUntil(
            PrincipalRoutes.home,
                (route) => false
        );
        break;
      case 1:
      // Already on search
        break;
      case 2:
        _navigateTo(PrincipalRoutes.gradesAnalytics);
        break;
      case 3:
        _navigateTo(PrincipalRoutes.morePage);
        break;
    }
  }

  void _onStudentTap(Map<String, dynamic> studentData) {
    _navigateTo(PrincipalRoutes.studentProfile, arguments: studentData);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header Section
            CommonWidgets.appHeader(
              selectedLanguage: _isTelugu ? 'తెలుగు' : 'English',
              onLanguageToggle: _toggleLanguage,
            ),

            // Sub-Header
            _buildSubHeader(),

            // Divider
            Container(
              height: 1,
              color: CommonWidgets.borderColor,
            ),

            // Scrollable Body Content
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    // Search Field
                    _buildSearchField(),

                    // Filter Tabs
                    _buildFilterTabs(),

                    // Student List
                    _buildStudentList(),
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

  Widget _buildSubHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          // Back Button
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.arrow_back,
                color: CommonWidgets.textPrimary,
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Text(
            'Search Students',
            style: CommonWidgets.headlineMedium().copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: const Color(0xFFF3F4F6),
          borderRadius: BorderRadius.circular(12),
        ),
        child: TextField(
          controller: _searchController,
          decoration: InputDecoration(
            hintText: 'search for any profiles',
            hintStyle: CommonWidgets.bodyMedium(color: const Color(0xFF9CA3AF)),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16),
            suffixIcon: Icon(
              Icons.search,
              color: const Color(0xFF6B7280),
              size: 20,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFilterTabs() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(_filters.length, (index) {
            final isSelected = index == _selectedFilter;
            return Container(
              margin: const EdgeInsets.only(right: 8),
              child: GestureDetector(
                onTap: () => _onFilterSelected(index),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected ? CommonWidgets.primaryColor : const Color(0xFFF3F4F6),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _filters[index],
                    style: CommonWidgets.bodyMedium(
                      color: isSelected ? Colors.white : CommonWidgets.textPrimary,
                    ).copyWith(
                      fontWeight: FontWeight.w500,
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

  Widget _buildStudentList() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: _students.length,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final student = _students[index];
          return _buildStudentCard(student);
        },
      ),
    );
  }

  Widget _buildStudentCard(Map<String, dynamic> student) {
    final bool isCritical = student['isCritical'] as bool;
    final Color statusColor = isCritical ? const Color(0xFFEF4444) : const Color(0xFF10B981);
    final Color statusBgColor = isCritical ? const Color(0xFFFEF2F2) : const Color(0xFFECFDF5);

    return CommonWidgets.card(
      backgroundColor: Colors.white,
      borderColor: const Color(0xFFE5E7EB),
      hasShadow: true,
      onTap: () => _onStudentTap(student),
      child: Column(
        children: [
          // Row 1 - Identity
          Row(
            children: [
              // Avatar
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFFECFDF5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.person,
                  color: const Color(0xFF10B981),
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),

              // Info Column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      student['name'].toString(),
                      style: CommonWidgets.titleMedium().copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      student['details'].toString(),
                      style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary),
                    ),
                  ],
                ),
              ),

              // Badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: statusBgColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  student['status'].toString(),
                  style: CommonWidgets.caption(color: statusColor).copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),
          Container(
            height: 1,
            color: const Color(0xFFE5E7EB),
          ),
          const SizedBox(height: 12),

          // Row 2 - Metrics
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Avg Grade',
                      style: CommonWidgets.caption(color: CommonWidgets.textSecondary),
                    ),
                    Text(
                      '${student['avgGrade']}%',
                      style: CommonWidgets.bodySmall(color: _getGradeColor(student['avgGrade'])).copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Attendance',
                    style: CommonWidgets.caption(color: CommonWidgets.textSecondary),
                  ),
                  Text(
                    '${student['attendance']}%',
                    style: CommonWidgets.bodySmall(color: _getAttendanceColor(student['attendance'])).copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getGradeColor(double grade) {
    if (grade < 40) return const Color(0xFFEF4444);
    if (grade < 60) return const Color(0xFFF59E0B);
    if (grade < 80) return CommonWidgets.primaryColor;
    return const Color(0xFF10B981);
  }

  Color _getAttendanceColor(double attendance) {
    if (attendance < 75) return const Color(0xFFEF4444);
    if (attendance < 85) return const Color(0xFFF59E0B);
    return const Color(0xFF10B981);
  }

  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      onTap: _onBottomNavTapped,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: CommonWidgets.primaryColor,
      unselectedItemColor: CommonWidgets.textSecondary,
      selectedLabelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
      unselectedLabelStyle: const TextStyle(fontSize: 12),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.search_outlined),
          activeIcon: Icon(Icons.search),
          label: 'Search',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.analytics_outlined),
          activeIcon: Icon(Icons.analytics),
          label: 'Activity',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.more_horiz_outlined),
          activeIcon: Icon(Icons.more_horiz),
          label: 'More',
        ),
      ],
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}