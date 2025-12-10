import 'package:flutter/material.dart';
import '../../widgets/common_widgets.dart';
import '../../routes/principal_routes.dart';

class TeacherSearchPage extends StatefulWidget {
  const TeacherSearchPage({super.key});

  @override
  State<TeacherSearchPage> createState() => _TeacherSearchPageState();
}

class _TeacherSearchPageState extends State<TeacherSearchPage> {
  int _currentIndex = 1;
  int _selectedFilter = 0;
  bool _isTelugu = true;
  final TextEditingController _searchController = TextEditingController();
  final List<String> _filters = ['All Classes', 'Class 8A', 'Class 12B', 'Class 12A', 'Class 11', 'Class 10B'];

  final List<Map<String, dynamic>> _teachers = [
    {
      'name': 'Mr. Rachit Rai',
      'subject': 'English',
      'role': 'Class Teacher',
      'classes': '8A, 9A',
      'experience': '8 years',
      'isClassTeacher': true,
    },
    {
      'name': 'Mrs. Ruchita Rai',
      'subject': 'Mathematics',
      'role': 'Subject Teacher',
      'classes': '10A, 11, 12A',
      'experience': '6 years',
      'isClassTeacher': false,
    },
    {
      'name': 'Miss Raghini Sharma',
      'subject': 'Mathematics',
      'role': 'Class Teacher',
      'classes': '8A, 9B',
      'experience': '8 years',
      'isClassTeacher': true,
    },
    {
      'name': 'Mr. Rajesh Kumar',
      'subject': 'Science',
      'role': 'Subject Teacher',
      'classes': '9A, 10A, 11',
      'experience': '10 years',
      'isClassTeacher': false,
    },
    {
      'name': 'Mrs. Priya Singh',
      'subject': 'Social Studies',
      'role': 'Class Teacher',
      'classes': '12A',
      'experience': '12 years',
      'isClassTeacher': true,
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

  void _onTeacherTap(Map<String, dynamic> teacherData) {
    _navigateTo(PrincipalRoutes.teacherProfile, arguments: teacherData);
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

                    // Teacher List
                    _buildTeacherList(),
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
            'Search Teachers',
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

  Widget _buildTeacherList() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: _teachers.length,
        separatorBuilder: (context, index) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final teacher = _teachers[index];
          return _buildTeacherCard(teacher);
        },
      ),
    );
  }

  Widget _buildTeacherCard(Map<String, dynamic> teacher) {
    final bool isClassTeacher = teacher['isClassTeacher'] as bool;

    return CommonWidgets.card(
      backgroundColor: Colors.white,
      borderColor: const Color(0xFFE5E7EB),
      hasShadow: true,
      onTap: () => _onTeacherTap(teacher),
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
                  color: const Color(0xFFFFEDD5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.person,
                  color: const Color(0xFFEA580C),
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
                      teacher['name'].toString(),
                      style: CommonWidgets.titleMedium().copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      teacher['subject'].toString(),
                      style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary),
                    ),
                  ],
                ),
              ),

              // Badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isClassTeacher
                      ? const Color(0xFFEFF6FF)
                      : const Color(0xFFE5E7EB),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  teacher['role'].toString(),
                  style: CommonWidgets.caption(
                    color: isClassTeacher
                        ? CommonWidgets.primaryColor
                        : const Color(0xFF4B5563),
                  ).copyWith(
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

          // Row 2 - Details
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Classes',
                      style: CommonWidgets.caption(color: CommonWidgets.textSecondary),
                    ),
                    Text(
                      teacher['classes'].toString(),
                      style: CommonWidgets.bodySmall().copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Experience',
                    style: CommonWidgets.caption(color: CommonWidgets.textSecondary),
                  ),
                  Text(
                    teacher['experience'].toString(),
                    style: CommonWidgets.bodySmall(color: CommonWidgets.primaryColor).copyWith(
                      fontWeight: FontWeight.w600,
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