import 'package:flutter/material.dart';
import '../../widgets/common_widgets.dart';
import '../../routes/driver_routes.dart';

class TripHistoryPage extends StatefulWidget {
  const TripHistoryPage({Key? key}) : super(key: key);

  @override
  State<TripHistoryPage> createState() => _TripHistoryPageState();
}

class _TripHistoryPageState extends State<TripHistoryPage> {
  int _currentIndex = 1; // Trip tab selected

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CommonWidgets.scaffoldBackground,
      appBar: AppBar(
        title: Text(
          'Trip History',
          style: CommonWidgets.titleLarge(),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Date Filter
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: CommonWidgets.borderColor),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                      const SizedBox(width: 8),
                      Text('October 2024', style: CommonWidgets.bodyMedium()),
                      const Spacer(),
                      const Icon(Icons.arrow_drop_down, color: Colors.grey),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Trip History List
          _buildTripCard(
            tripId: 'TRIP-001',
            date: 'October 30, 2024',
            time: 'Morning',
            status: 'Completed',
            stops: '4/4',
            distance: '25 km',
            onTap: () {
              Navigator.pushNamed(
                context,
                DriverRoutes.tripDetail,
                arguments: {'tripId': 'TRIP-001'},
              );
            },
          ),
          const SizedBox(height: 12),

          _buildTripCard(
            tripId: 'TRIP-002',
            date: 'October 29, 2024',
            time: 'Evening',
            status: 'Completed',
            stops: '4/4',
            distance: '24 km',
            onTap: () {
              Navigator.pushNamed(
                context,
                DriverRoutes.tripDetail,
                arguments: {'tripId': 'TRIP-002'},
              );
            },
          ),

          const SizedBox(height: 12),

          _buildTripCard(
            tripId: 'TRIP-003',
            date: 'October 28, 2024',
            time: 'Morning',
            status: 'Cancelled',
            stops: '2/4',
            distance: '12 km',
            isCancelled: true,
            onTap: () {},
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildTripCard({
    required String tripId,
    required String date,
    required String time,
    required String status,
    required String stops,
    required String distance,
    bool isCancelled = false,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(tripId, style: CommonWidgets.titleMedium()),
                    const SizedBox(height: 4),
                    Text(date, style: CommonWidgets.caption()),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: isCancelled ? Colors.red.withOpacity(0.1) : Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      color: isCancelled ? Colors.red : Colors.green,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _buildTripStat(Icons.access_time, time),
                const Spacer(),
                _buildTripStat(Icons.location_on, stops),
                const Spacer(),
                _buildTripStat(Icons.speed, distance),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTripStat(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey),
        const SizedBox(width: 4),
        Text(text, style: CommonWidgets.bodySmall()),
      ],
    );
  }

  BottomNavigationBar _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      onTap: (index) {
        if (index == 0) {
          // Navigate to Home and remove all routes
          Navigator.pushNamedAndRemoveUntil(
            context,
            DriverRoutes.home,
                (route) => false,
          );
        } else if (index == 1) {
          // Already on Trip History, do nothing or refresh
          setState(() {
            _currentIndex = index;
          });
        } else if (index == 2) {
          // Tickets - you'll need to implement this
          // For now, stay on current page
          setState(() {
            _currentIndex = index;
          });
        } else if (index == 3) {
          // Profile - you'll need to implement this
          // For now, stay on current page
          setState(() {
            _currentIndex = index;
          });
        }
      },
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: CommonWidgets.primaryColor,
      unselectedItemColor: CommonWidgets.textSecondary,
      selectedLabelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
      unselectedLabelStyle: const TextStyle(fontSize: 12),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.directions_bus_outlined),
          activeIcon: Icon(Icons.directions_bus),
          label: 'Trip',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.confirmation_number_outlined),
          activeIcon: Icon(Icons.confirmation_number),
          label: 'Tickets',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          activeIcon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }
}