import 'package:flutter/material.dart';
import '../../widgets/common_widgets.dart';
import '../../routes/principal_routes.dart';

class ClassSearchPage extends StatefulWidget {
  const ClassSearchPage({super.key});

  @override
  State<ClassSearchPage> createState() => _ClassSearchPageState();
}

class _ClassSearchPageState extends State<ClassSearchPage> {
  int _currentIndex = 1;
  int _selectedFilter = 0;
  bool _isTelugu = true;
  final TextEditingController _searchController = TextEditingController();
  final List<String> _filters = ['All Classes', 'Class 8A', 'Class 12B', 'Class 12A', 'Class 11', 'Class 10B'];

  final List<Map<String, dynamic>> _classes = [
    {
      'className': 'Class 8A',
      'section': 'Section A',
      'teacher': 'Miss Raghini Sharma',
      'avgGrade': 82.0,
      'totalStudents': 42,
    },
    {
      'className': 'Class 12B',
      'section': 'Section B',
      'teacher': 'Mr. Rajesh Kumar',
      'avgGrade': 78.0,
      'totalStudents': 38,
    },
    {
      'className': 'Class 12A',
      'section': 'Section A',
      'teacher': 'Mrs. Priya Singh',
      'avgGrade': 85.0,
      'totalStudents': 45,
    },
    {
      'className': 'Class 11',
      'section': 'Science Stream',
      'teacher': 'Mr. Amit Verma',
      'avgGrade': 76.0,
      'totalStudents': 40,
    },
    {
      'className': 'Class 10B',
      'section': 'Section B',
      'teacher': 'Mrs. Sneha Reddy',
      'avgGrade': 80.0,
      'totalStudents': 43,
    },
    {
      'className': 'Class 9A',
      'section': 'Section A',
      'teacher': 'Mr. Suresh Patel',
      'avgGrade': 79.5,
      'totalStudents': 41,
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

  void _onClassTap(Map<String, dynamic> classData) {
    _navigateTo(PrincipalRoutes.classDetails, arguments: classData);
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

                    // Class List
                    _buildClassList(),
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
            'Search Class Profiles',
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

  Widget _buildClassList() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: _classes.length,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final classData = _classes[index];
          return _buildClassCard(classData);
        },
      ),
    );
  }

  Widget _buildClassCard(Map<String, dynamic> classData) {
    return CommonWidgets.card(
      backgroundColor: Colors.white,
      borderColor: const Color(0xFFE5E7EB),
      hasShadow: true,
      onTap: () => _onClassTap(classData),
      child: Column(
        children: [
          // Row 1
          Row(
            children: [
              // Class Icon
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    classData['className'].toString().split(' ').last,
                    style: CommonWidgets.titleMedium(color: CommonWidgets.primaryColor).copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // Text Column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      classData['className'].toString(),
                      style: CommonWidgets.titleMedium().copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      classData['section'].toString(),
                      style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Row 2
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Class Teacher',
                      style: CommonWidgets.caption(color: CommonWidgets.textSecondary),
                    ),
                    Text(
                      classData['teacher'].toString(),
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
                    'Avg Grade',
                    style: CommonWidgets.caption(color: CommonWidgets.textSecondary),
                  ),
                  Text(
                    '${classData['avgGrade']}%',
                    style: CommonWidgets.bodyMedium(color: CommonWidgets.primaryColor).copyWith(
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