// attendance_summary_page.dart
import 'package:flutter/material.dart';
import '../../routes/subject_teacher_routes.dart';

class AttendanceSummaryPage extends StatefulWidget {
  const AttendanceSummaryPage({Key? key}) : super(key: key);

  @override
  State<AttendanceSummaryPage> createState() => _AttendanceSummaryPageState();
}

class _AttendanceSummaryPageState extends State<AttendanceSummaryPage> {
  int _selectedToggleIndex = 0; // 0 = Today, 1 = This Week

  // Mock data for Today
  final List<Map<String, dynamic>> _todayClasses = [
    {
      "className": "Class 8B",
      "percent": "95.5%",
      "present": "42",
      "absent": "2",
      "total": "44",
      "color": "green" // Just a logic flag, UI handles colors
    },
    {
      "className": "Class 9A",
      "percent": "90.5%",
      "present": "38",
      "absent": "4",
      "total": "42",
      "color": "blue"
    },
    {
      "className": "Class 10C",
      "percent": "95.7%",
      "present": "44",
      "absent": "2",
      "total": "46",
      "color": "green"
    },
  ];

  // Mock data for This Week (Aggregated)
  final List<Map<String, dynamic>> _weekClasses = [
    {
      "className": "Class 8B",
      "percent": "94.2%",
      "present": "208", // approx 42 * 5
      "absent": "12",
      "total": "220",
      "color": "green"
    },
    {
      "className": "Class 9A",
      "percent": "91.0%",
      "present": "190",
      "absent": "20",
      "total": "210",
      "color": "blue"
    },
    {
      "className": "Class 10C",
      "percent": "96.5%",
      "present": "222",
      "absent": "8",
      "total": "230",
      "color": "green"
    },
  ];

  @override
  Widget build(BuildContext context) {
    final currentList = _selectedToggleIndex == 0 ? _todayClasses : _weekClasses;
    final averageStr = _selectedToggleIndex == 0 ? "93.9%" : "94.5%";

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF2DC58C), // Green shade
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: InkWell(
            onTap: () => Navigator.pop(context),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.arrow_back_ios_new, size: 16),
            ),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text("Aditya International School", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
            Text("Powered by Toki Tech", style: TextStyle(fontSize: 10, color: Colors.white70)),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16, top: 10, bottom: 10),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Center(child: Text("తెలుగు", style: TextStyle(color: Colors.blue, fontSize: 12))),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Green Header Section
            Container(
              color: const Color(0xFF2DC58C),
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 30),
              child: Column(
                children: [
                  Row(
                    children: [
                      // Using a back button manually if not using AppBar logic or strictly following design
                      // But AppBar covers it. Just adding the "Attendance Summary" title here as part of body header
                      const SizedBox(height: 10),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: const [
                      SizedBox(width: 4),
                      Text("Attendance Summary", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E8F65), // Darker green card
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Overall Average", style: TextStyle(color: Colors.white70, fontSize: 12)),
                        const SizedBox(height: 8),
                        Text(averageStr, style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Text(
                            "Across 3 classes • ${_selectedToggleIndex == 0 ? '132' : '660'} total students",
                            style: const TextStyle(color: Colors.white70, fontSize: 12)
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),

            // Body Content
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Toggle
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => _selectedToggleIndex = 0),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                color: _selectedToggleIndex == 0 ? const Color(0xFF2DC58C) : Colors.transparent,
                                borderRadius: BorderRadius.circular(25),
                              ),
                              child: Center(
                                child: Text(
                                    "Today",
                                    style: TextStyle(
                                        color: _selectedToggleIndex == 0 ? Colors.white : Colors.black54,
                                        fontWeight: FontWeight.bold
                                    )
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => _selectedToggleIndex = 1),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                color: _selectedToggleIndex == 1 ? const Color(0xFF2DC58C) : Colors.transparent,
                                borderRadius: BorderRadius.circular(25),
                              ),
                              child: Center(
                                child: Text(
                                    "This Week",
                                    style: TextStyle(
                                        color: _selectedToggleIndex == 1 ? Colors.white : Colors.black54,
                                        fontWeight: FontWeight.bold
                                    )
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // List
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: currentList.length,
                    itemBuilder: (context, index) {
                      return _buildClassItem(currentList[index]);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0, // Mocked
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.show_chart), label: 'Activity'),
          BottomNavigationBarItem(icon: Icon(Icons.more_vert), label: 'More'),
        ],
      ),
    );
  }

  Widget _buildClassItem(Map<String, dynamic> data) {
    Color badgeColor = data['color'] == 'green' ? Colors.green.shade50 : Colors.blue.shade50;
    Color badgeText = data['color'] == 'green' ? Colors.green : Colors.blue;

    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
            context,
            SubjectTeacherRoutes.classAttendance,
            arguments: {'classData': data} // Passing data
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade200),
            boxShadow: [
              BoxShadow(color: Colors.grey.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))
            ]
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(data['className'], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: badgeColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(data['percent'], style: TextStyle(color: badgeText, fontWeight: FontWeight.bold, fontSize: 12)),
            ),
            const SizedBox(height: 16),
            const Divider(height: 1),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStatColumn(data['present'], "Present", const Color(0xFF2DC58C)),
                _buildStatColumn(data['absent'], "Absent", Colors.red),
                _buildStatColumn(data['total'], "Total", Colors.black),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildStatColumn(String val, String label, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(val, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }
}
