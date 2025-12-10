import 'package:flutter/material.dart';
import '../../routes/principal_routes.dart';

class FleetManagementPage extends StatefulWidget {
  const FleetManagementPage({super.key});

  @override
  State<FleetManagementPage> createState() => _FleetManagementPageState();
}

class _FleetManagementPageState extends State<FleetManagementPage> {
  int _currentIndex = 3;
  bool _isTelugu = true;
  int _selectedFilter = 0;
  final List<String> _filters = ['All (6)', 'Active (4)', 'Inactive', 'Maintenance'];

  // Mock data for buses
  final List<Map<String, dynamic>> _buses = [
    {
      'busNumber': 'DL-01-AB-1234',
      'status': 'Active',
      'students': 42,
      'route': 'Route 1 - Dwarka',
      'driver': 'Ramesh Kumar',
      'location': 'Near Sector 12',
      'updated': '5 mins ago',
      'resolvedTickets': 8,
      'openTickets': 1,
      'morningTripStatus': 'On Time',
      'eveningTripStatus': 'On Time',
      'phone': '+91-9876543210',
      'plate': 'AB-1234',
      'notes': 'No major issues',
    },
    {
      'busNumber': 'DL-01-CD-5678',
      'status': 'Active',
      'students': 38,
      'route': 'Route 2 - Rohini',
      'driver': 'Suresh Patel',
      'location': 'Near Metro Station',
      'updated': '12 mins ago',
      'resolvedTickets': 5,
      'openTickets': 0,
      'morningTripStatus': 'Delayed',
      'eveningTripStatus': 'On Time',
      'phone': '+91-9123456780',
      'plate': 'CD-5678',
      'notes': '',
    },
    {
      'busNumber': 'DL-01-EF-9012',
      'status': 'Maintenance',
      'students': 0,
      'route': 'Route 3 - Pitampura',
      'driver': 'Vikram Singh',
      'location': 'Service Center',
      'updated': '2 hours ago',
      'resolvedTickets': 12,
      'openTickets': 2,
      'morningTripStatus': 'Cancelled',
      'eveningTripStatus': 'Cancelled',
      'phone': '+91-9988776655',
      'plate': 'EF-9012',
      'notes': 'Engine service scheduled',
    },
    {
      'busNumber': 'DL-01-GH-3456',
      'status': 'Active',
      'students': 35,
      'route': 'Route 4 - Janakpuri',
      'driver': 'Anil Sharma',
      'location': 'Near D-Block',
      'updated': '8 mins ago',
      'resolvedTickets': 6,
      'openTickets': 1,
      'morningTripStatus': 'On Time',
      'eveningTripStatus': 'Delayed',
      'phone': '+91-9012345678',
      'plate': 'GH-3456',
      'notes': '',
    },
    {
      'busNumber': 'DL-01-IJ-7890',
      'status': 'Active',
      'students': 40,
      'route': 'Route 5 - Uttam Nagar',
      'driver': 'Rajesh Kumar',
      'location': 'Near Bus Stand',
      'updated': '3 mins ago',
      'resolvedTickets': 9,
      'openTickets': 0,
      'morningTripStatus': 'On Time',
      'eveningTripStatus': 'On Time',
      'phone': '+91-9090909090',
      'plate': 'IJ-7890',
      'notes': '',
    },
    {
      'busNumber': 'DL-01-KL-2345',
      'status': 'Inactive',
      'students': 0,
      'route': 'Route 6 - Najafgarh',
      'driver': 'Mohan Lal',
      'location': 'Parking Lot',
      'updated': '1 day ago',
      'resolvedTickets': 3,
      'openTickets': 0,
      'morningTripStatus': 'N/A',
      'eveningTripStatus': 'N/A',
      'phone': '+91-9000090000',
      'plate': 'KL-2345',
      'notes': 'Spare bus',
    },
  ];

  void _toggleLanguage() {
    setState(() {
      _isTelugu = !_isTelugu;
    });
  }

  void _navigateTo(String routeName, {Map<String, dynamic>? arguments}) {
    Navigator.pushNamed(context, routeName, arguments: arguments);
  }

  void _onFilterSelected(int index) {
    setState(() {
      _selectedFilter = index;
    });
  }

  void _onBottomNavTapped(int index) {
    if (index == _currentIndex) return;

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
        _navigateTo(PrincipalRoutes.activity);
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

  List<Map<String, dynamic>> get _filteredBuses {
    switch (_selectedFilter) {
      case 0:
        return _buses;
      case 1:
        return _buses.where((b) => b['status'] == 'Active').toList();
      case 2:
        return _buses.where((b) => b['status'] == 'Inactive').toList();
      case 3:
        return _buses.where((b) => b['status'] == 'Maintenance').toList();
      default:
        return _buses;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(),

            // Main Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Page Title
                    _buildPageTitle(),
                    const SizedBox(height: 20),

                    // Stats Cards
                    _buildStatsCards(),
                    const SizedBox(height: 20),

                    // Filter Tabs
                    _buildFilterTabs(),
                    const SizedBox(height: 20),

                    // Bus List
                    _buildBusList(),
                    const SizedBox(height: 32),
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

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: Colors.white,
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFF1D4ED8),
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.center,
              child: const Icon(
                Icons.arrow_back_rounded,
                color: Colors.white,
                size: 20,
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
          Container(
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
        ],
      ),
    );
  }

  Widget _buildPageTitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Saturday, November 9, 2025',
          style: TextStyle(
            color: Colors.grey,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Fleet Management',
          style: TextStyle(
            color: Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Manage school transportation fleet',
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _buildStatsCards() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildStatCard('6', 'Total Buses', const Color(0xFF2563EB)),
          const SizedBox(width: 12),
          _buildStatCard('4', 'Active Trips', const Color(0xFF16A34A)),
          const SizedBox(width: 12),
          _buildStatCard('155', 'Students', const Color(0xFFF97316)),
          const SizedBox(width: 12),
          _buildStatCard('9', 'Active Drivers', const Color(0xFF7C3AED)),
        ],
      ),
    );
  }

  Widget _buildStatCard(String value, String label, Color color) {
    return Container(
      width: 150,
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 28,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterTabs() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(_filters.length, (index) {
          final isSelected = index == _selectedFilter;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () => _onFilterSelected(index),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFF1D4ED8) : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected ? const Color(0xFF1D4ED8) : const Color(0xFFE5E7EB),
                  ),
                ),
                child: Text(
                  _filters[index],
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.grey.shade700,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildBusList() {
    return Column(
      children: _filteredBuses.map((bus) => _buildBusCard(bus)).toList(),
    );
  }

  Widget _buildBusCard(Map<String, dynamic> bus) {
    final bool isActive = bus['status'] == 'Active';
    final bool isMaintenance = bus['status'] == 'Maintenance';
    final Color statusColor = isActive
        ? const Color(0xFF16A34A)
        : isMaintenance
        ? const Color(0xFFF97316)
        : Colors.grey;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.directions_bus_rounded,
                  color: Color(0xFF6B7280),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      bus['busNumber'].toString(),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      bus['route'].toString(),
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: statusColor.withOpacity(0.3)),
                ),
                child: Text(
                  bus['status'].toString(),
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Details Row
          Row(
            children: [
              Expanded(
                child: _buildDetailItem('Students', '${bus['students']}'),
              ),
              Expanded(
                child: _buildDetailItem('Driver', bus['driver'].toString()),
              ),
              Expanded(
                child: _buildDetailItem('Phone', bus['phone'].toString()),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Trip Status
          Row(
            children: [
              _buildTripChip('Morning', bus['morningTripStatus'].toString()),
              const SizedBox(width: 8),
              _buildTripChip('Evening', bus['eveningTripStatus'].toString()),
            ],
          ),
          const SizedBox(height: 16),

          // Location
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.location_on_rounded,
                  color: Color(0xFF6B7280),
                  size: 16,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    bus['location'].toString(),
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                    ),
                  ),
                ),
                Text(
                  'Updated ${bus['updated']}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Tickets Row
          Row(
            children: [
              Expanded(
                child: _buildTicketItem('Resolved', '${bus['resolvedTickets']}', const Color(0xFF16A34A)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildTicketItem('Open', '${bus['openTickets']}', const Color(0xFFDC2626)),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // View Details Button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                _navigateTo(PrincipalRoutes.fleetDetails, arguments: bus);
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF1D4ED8),
                side: const BorderSide(color: Color(0xFF1D4ED8)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Text(
                'View Details',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildTripChip(String label, String status) {
    Color bgColor;
    Color textColor;

    if (status.toLowerCase() == 'on time') {
      bgColor = const Color(0xFFD1FAE5);
      textColor = const Color(0xFF065F46);
    } else if (status.toLowerCase() == 'delayed') {
      bgColor = const Color(0xFFFEF3C7);
      textColor = const Color(0xFF92400E);
    } else if (status.toLowerCase() == 'cancelled') {
      bgColor = const Color(0xFFFEE2E2);
      textColor = const Color(0xFF991B1B);
    } else {
      bgColor = const Color(0xFFF3F4F6);
      textColor = const Color(0xFF6B7280);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        '$label: $status',
        style: TextStyle(
          fontSize: 12,
          color: textColor,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildTicketItem(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      onTap: _onBottomNavTapped,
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