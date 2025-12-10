// lib/screens/parents/homework_page.dart
import 'package:flutter/material.dart';
import '../../routes/parents_routes.dart';
import '../../widgets/common_widgets.dart';

class HomeworkPage extends StatefulWidget {
  const HomeworkPage({Key? key}) : super(key: key);

  @override
  _HomeworkPageState createState() => _HomeworkPageState();
}

class _HomeworkPageState extends State<HomeworkPage> {
  String _selectedLanguage = 'తెలుగు';

  void _toggleLanguage() {
    setState(() {
      _selectedLanguage = _selectedLanguage == 'తెలుగు' ? 'English' : 'తెలుగు';
    });
  }

  void _onBottomNavTap(int index) {
    if (index == 0) {
      Navigator.pushReplacementNamed(context, ParentsRoutes.home);
    } else if (index == 1) {
      Navigator.pushNamed(context, ParentsRoutes.busTracking);
    } else if (index == 2) {
      Navigator.pushNamed(context, ParentsRoutes.reports);
    } else if (index == 3) {
      Navigator.pushNamed(context, ParentsRoutes.moreOptions);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CommonWidgets.scaffoldBackground,
      body: SafeArea(
        child: Column(
          children: [
            CommonWidgets.appHeader(
              schoolName: 'Aditya International School',
              poweredBy: 'Powered by Toki Tech',
              selectedLanguage: _selectedLanguage,
              onLanguageToggle: _toggleLanguage,
              schoolInitial: 'A',
            ),
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.assignment, size: 64, color: CommonWidgets.primaryColor),
                    const SizedBox(height: 16),
                    Text(
                      'Homework Page',
                      style: CommonWidgets.headlineMedium(),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Homework management coming soon...',
                      style: CommonWidgets.bodyMedium(color: CommonWidgets.textSecondary),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CommonWidgets.bottomNavigationBar(
        currentIndex: 0,
        onTap: _onBottomNavTap,
      ),
    );
  }
}