import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import '../../widgets/common_widgets.dart';
import '../../routes/principal_routes.dart';

class MorePage extends StatefulWidget {
  final String? initialSection;

  const MorePage({
    super.key,
    this.initialSection,
  });

  @override
  State<MorePage> createState() => _MorePageState();
}

class _MorePageState extends State<MorePage> {
  int _currentIndex = 3;
  bool _isTelugu = true;
  bool _isDarkMode = false;

  // --- Menu Data Lists ---

  // 1. Management (Added to match Home Screen Intents)
  final List<Map<String, dynamic>> _managementItems = [
    {
      'title': 'Pending Approvals',
      'id': 'approvals',
      'icon': Icons.check_circle_outline,
      'hasBadge': true,
      'badgeCount': 6,
      'badgeColor': CommonWidgets.warningColor,
    },
    {
      'title': 'Tickets',
      'id': 'tickets',
      'icon': Icons.receipt_long,
      'hasBadge': true,
      'badgeCount': 8,
      'badgeColor': CommonWidgets.errorColor,
    },
    {
      'title': 'Upcoming Events',
      'id': 'events',
      'icon': Icons.event,
      'hasBadge': false,
    },
    {
      'title': 'Manage Timetable',
      'id': 'timetable',
      'icon': Icons.schedule,
      'hasBadge': false,
    },
    {
      'title': 'Announcements',
      'id': 'announcements',
      'icon': Icons.campaign,
      'hasBadge': false,
    },
  ];

  // 2. Settings
  final List<Map<String, dynamic>> _settingsItems = [
    {
      'title': 'Feedbacks',
      'id': 'feedbacks',
      'icon': Icons.feedback,
      'hasBadge': true,
      'badgeCount': 3,
      'badgeColor': Colors.red,
    },
    {
      'title': 'Privacy & Security',
      'id': 'privacy',
      'icon': Icons.security,
      'hasBadge': false,
    },
    {
      'title': 'Language Preferences',
      'id': 'language',
      'icon': Icons.language,
      'hasBadge': false,
    },
  ];

  // 3. Preferences
  final List<Map<String, dynamic>> _preferencesItems = [
    {
      'title': 'Dark Mode',
      'id': 'dark_mode',
      'icon': Icons.dark_mode,
      'isToggle': true,
    },
    {
      'title': 'Download Reports',
      'id': 'downloads',
      'icon': Icons.download,
      'isToggle': false,
    },
    {
      'title': 'Share App',
      'id': 'share',
      'icon': Icons.share,
      'isToggle': false,
    },
  ];

  // 4. Support
  final List<Map<String, dynamic>> _supportItems = [
    {
      'title': 'Help Center',
      'id': 'help',
      'icon': Icons.help_center,
      'hasBadge': false,
    },
    {
      'title': 'Contact Toki Tech Support',
      'id': 'contact',
      'icon': Icons.support_agent,
      'hasBadge': false,
    },
    {
      'title': 'About Toki Tech',
      'id': 'about',
      'icon': Icons.info,
      'hasBadge': false,
    },
  ];

  @override
  void initState() {
    super.initState();
    // Handle direct navigation from Home Screen cards
    if (widget.initialSection != null) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        _handleInitialSection(widget.initialSection!);
      });
    }
  }

  void _handleInitialSection(String sectionId) {
    // Map section IDs to their actions
    if (['approvals', 'tickets', 'events', 'timetable', 'announcements'].contains(sectionId)) {
      _showSectionMessage(sectionId);
    }
  }

  void _toggleLanguage() {
    setState(() {
      _isTelugu = !_isTelugu;
    });
  }

  void _toggleDarkMode(bool value) {
    setState(() {
      _isDarkMode = value;
    });
  }

  void _navigateTo(String routeName, {Map<String, dynamic>? arguments}) {
    if (arguments != null) {
      Navigator.pushNamed(context, routeName, arguments: arguments);
    } else {
      Navigator.pushNamed(context, routeName);
    }
  }

  void _onBottomNavTapped(int index) {
    setState(() {
      _currentIndex = index;
    });

    switch (index) {
      case 0:
        _navigateTo(PrincipalRoutes.home);
        break;
      case 1:
        _navigateTo(PrincipalRoutes.search);
        break;
      case 2:
        _navigateTo(PrincipalRoutes.gradesAnalytics);
        break;
      case 3:
      // Already on more page
        break;
    }
  }

  void _onMenuItemTap(Map<String, dynamic> item) {
    final String id = item['id'];
    final String title = item['title'];

    // Handle navigation for different menu items
    if (['approvals', 'tickets', 'events', 'timetable', 'announcements', 'feedbacks', 'privacy', 'downloads', 'help'].contains(id)) {
      _showSectionMessage(id);
      return;
    }

    // Specific actions
    switch (id) {
      case 'language':
        _toggleLanguage();
        break;
      case 'share':
        _shareApp();
        break;
      case 'contact':
        _contactSupport();
        break;
      case 'about':
        _showAboutDialog();
        break;
    }
  }

  void _showSectionMessage(String sectionId) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$sectionId section would open here'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _shareApp() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Share app functionality'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _contactSupport() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Contact Support'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Email: support@tokitech.com'),
            SizedBox(height: 8),
            Text('Phone: +91 9876543210'),
            SizedBox(height: 8),
            Text('Available: 9 AM - 6 PM (Mon-Sat)', style: TextStyle(color: Colors.grey)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Call Now'),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('About Toki Tech'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Toki Tech - School Management System', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Version 2.0.1', style: TextStyle(color: Colors.grey)),
            SizedBox(height: 8),
            Text('Comprehensive school management solution.'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _logout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Logged out successfully'), backgroundColor: Colors.green),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Logout', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            CommonWidgets.appHeader(
              selectedLanguage: _isTelugu ? 'తెలుగు' : 'English',
              onLanguageToggle: _toggleLanguage,
            ),
            const Divider(height: 1),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    _buildProfileSummary(),

                    // Menu Sections
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildSectionTitle('Management'),
                          _buildMenuList(_managementItems),

                          _buildSectionTitle('Settings'),
                          _buildMenuList(_settingsItems),

                          _buildSectionTitle('Preferences'),
                          _buildMenuList(_preferencesItems),

                          _buildSectionTitle('Support'),
                          _buildMenuList(_supportItems),
                        ],
                      ),
                    ),

                    _buildFooterSection(),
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

  Widget _buildProfileSummary() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 60, height: 60,
                decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.person, color: Colors.grey, size: 30),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Dr. Ramesh Kumar', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                    Text('Principal', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(12)),
            child: const Center(
              child: Text('View & update Profile', style: TextStyle(color: Colors.blue, fontWeight: FontWeight.w500)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 10),
      child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
    );
  }

  Widget _buildMenuList(List<Map<String, dynamic>> items) {
    return Column(children: items.map((item) => _buildMenuItem(item)).toList());
  }

  Widget _buildMenuItem(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: GestureDetector(
        onTap: item['isToggle'] == true ? null : () => _onMenuItemTap(item),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Row(
            children: [
              Container(
                width: 40, height: 40,
                decoration: BoxDecoration(color: Colors.blue, borderRadius: BorderRadius.circular(8)),
                child: Icon(item['icon'], color: Colors.white, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(child: Text(item['title'], style: const TextStyle(fontSize: 14))),

              if (item['isToggle'] == true)
                SizedBox(
                  height: 24,
                  child: Switch(
                    value: _isDarkMode,
                    onChanged: _toggleDarkMode,
                    activeColor: Colors.blue,
                  ),
                )
              else if (item['hasBadge'] == true)
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: item['badgeColor'] ?? Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        item['badgeCount'].toString(),
                        style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
                  ],
                )
              else
                const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFooterSection() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            height: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.red.shade100),
            ),
            child: TextButton.icon(
              onPressed: _logout,
              icon: const Icon(Icons.logout, color: Colors.red, size: 20),
              label: const Text('Logout', style: TextStyle(color: Colors.red, fontWeight: FontWeight.w500)),
            ),
          ),
          const SizedBox(height: 20),
          const Text('Version 2.0.1', style: TextStyle(color: Colors.grey, fontSize: 12)),
          const Text('© 2025 Toki Tech', style: TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      onTap: _onBottomNavTapped,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.blue,
      unselectedItemColor: Colors.grey,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
        BottomNavigationBarItem(icon: Icon(Icons.show_chart), label: 'Activity'),
        BottomNavigationBarItem(icon: Icon(Icons.more_horiz), label: 'More'),
      ],
    );
  }
}