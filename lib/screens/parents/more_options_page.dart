// lib/screens/parents/more_options_page.dart
import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class MoreOptionsPage extends StatefulWidget {
  const MoreOptionsPage({Key? key}) : super(key: key);



  @override
  _MoreOptionsPageState createState() => _MoreOptionsPageState();
}

class _MoreOptionsPageState extends State<MoreOptionsPage> {
  String _selectedLanguage = 'తెలుగు';
  int _currentIndex = 3; // More tab active

  // Colors extracted from the screenshot
  final Color _headerOrange = const Color(0xFFFF5722);
  final Color _profileCardColor = const Color(0xFFC63F25); // Darker orange/red for profile card
  final Color _avatarColor = const Color(0xFF5D4037); // Dark brown for avatar
  final Color _scaffoldBg = Colors.white;
  final Color _textPrimary = const Color(0xFF1F2937);
  final Color _textSecondary = const Color(0xFF6B7280);

  // Icon Background Colors
  final Color _blueIconBg = const Color(0xFFEFF6FF);
  final Color _blueIconColor = const Color(0xFF3B82F6);
  final Color _purpleIconBg = const Color(0xFFF3E8FF);
  final Color _purpleIconColor = const Color(0xFF9333EA);
  final Color _orangeIconBg = const Color(0xFFFFF7ED);
  final Color _orangeIconColor = const Color(0xFFF97316);
  final Color _redIconBg = const Color(0xFFFEF2F2);
  final Color _redIconColor = const Color(0xFFEF4444);

  void _toggleLanguage() {
    setState(() {
      _selectedLanguage = _selectedLanguage == 'తెలుగు' ? 'English' : 'తెలుగు';
    });
  }

  void _onBottomNavTap(int index) {
    setState(() {
      _currentIndex = index;
    });
    switch (index) {
      case 0:
        Navigator.pushReplacementNamed(context, '/home');
        break;
      case 1:
        Navigator.pushReplacementNamed(context, '/bus-tracking');
        break;
      case 2:
        Navigator.pushReplacementNamed(context, '/reports');
        break;
      case 3:
      // already here
        break;
    }
  }

  void _logout() {

    Navigator.pushReplacementNamed(context, '/');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _scaffoldBg,
      body: SafeArea(
        child: Column(
          children: [
            // 1. App Header
            _buildAppHeader(),

            // 2. Scrollable Content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Orange Hero Section
                    _buildHeroSection(),

                    // Body Content
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildSectionTitle('Profile & Settings'),
                          const SizedBox(height: 12),
                          _buildSettingsCard(
                            title: 'My Profile',
                            subtitle: 'View and edit your details',
                            icon: Icons.person_outline,
                            iconBg: _blueIconBg,
                            iconColor: _blueIconColor,
                            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfilePage())),
                          ),
                          _buildSettingsCard(
                            title: 'Settings',
                            subtitle: 'App preferences',
                            icon: Icons.settings_outlined,
                            iconBg: _purpleIconBg,
                            iconColor: _purpleIconColor,
                            onTap: () => Navigator.pushNamed(context, '/settings'),
                          ),

                          const SizedBox(height: 24),
                          _buildSectionTitle('Academic'),
                          const SizedBox(height: 12),
                          _buildSettingsCard(
                            title: 'Academic Calendar',
                            subtitle: 'View full year schedule',
                            icon: Icons.calendar_today_outlined,
                            iconBg: _orangeIconBg,
                            iconColor: _orangeIconColor,
                            onTap: () => Navigator.pushNamed(context, '/academic-calendar'),
                          ),

                          const SizedBox(height: 24),
                          _buildSectionTitle('Support'),
                          const SizedBox(height: 12),
                          _buildSettingsCard(
                            title: 'Help & Support',
                            subtitle: 'Get help using the app',
                            icon: Icons.info_outline,
                            iconBg: _redIconBg,
                            iconColor: _redIconColor,
                            onTap: () => Navigator.pushNamed(context, '/support'),
                          ),
                          _buildSettingsCard(
                            title: 'Contact School',
                            subtitle: 'Phone & email details',
                            icon: Icons.chat_bubble_outline,
                            iconBg: _blueIconBg,
                            iconColor: _blueIconColor,
                            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ContactPage())),
                          ),
                          _buildSettingsCard(
                            title: 'Logout',
                            subtitle: 'Sign out of your account',
                            icon: Icons.logout,
                            iconBg: _redIconBg,
                            iconColor: _redIconColor,
                            onTap: _logout,
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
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
        selectedItemColor: const Color(0xFFFF5722),
        unselectedItemColor: Colors.grey,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.directions_bus_outlined), label: "Bus"),
          BottomNavigationBarItem(icon: Icon(Icons.confirmation_number_outlined), label: "Reports"),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: "More"),
        ],
      ),
    );
  }

  Widget _buildAppHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(color: const Color(0xFFFF5722), borderRadius: BorderRadius.circular(8)),
            alignment: Alignment.center,
            child: const Text("A", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Aditya International School", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              Text("Powered by Toki Tech", style: TextStyle(color: Colors.grey[500], fontSize: 11)),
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
              child: Text(_selectedLanguage, style: const TextStyle(color: Color(0xFFFF5722), fontWeight: FontWeight.w600, fontSize: 12)),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildHeroSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
      decoration: BoxDecoration(
        color: _headerOrange,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'More Options',
            style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _profileCardColor,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: _avatarColor,
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Text(
                      'A',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Rajesh & Priya Sharma',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Parents of Ananya Sharma',
                        style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: _textPrimary,
      ),
    );
  }

  Widget _buildSettingsCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconColor, size: 22),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: title == 'Logout' ? _redIconColor : _textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 12, color: _textSecondary),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: Colors.grey[400], size: 20),
          ],
        ),
      ),
    );
  }
}

//  Profile Page

class ProfilePage extends StatefulWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  File? _profileImage;
  final ImagePicker _picker = ImagePicker();

  // Parent information
  String _parentName = 'Rajesh & Priya Sharma';
  String _email = 'rajesh.sharma@email.com';
  String _phone = '+91 9876543210';

  // Student information
  final String _studentName = 'Ananya Sharma';
  final String _studentClass = 'Grade 5, Section A';
  final String _studentRollNo = '2025AIS001';

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _profileImage = File(pickedFile.path);
      });
    }
  }

  void _saveProfile() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile updated successfully')),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        backgroundColor: const Color(0xFFFF5722),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          TextButton(
            onPressed: _saveProfile,
            child: const Text('SAVE', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Profile Picture
              GestureDetector(
                onTap: _pickImage,
                child: Stack(
                  children: [
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFF5D4037),
                        image: _profileImage != null
                            ? DecorationImage(
                          image: FileImage(_profileImage!),
                          fit: BoxFit.cover,
                        )
                            : null,
                      ),
                      child: _profileImage == null
                          ? const Center(
                        child: Text(
                          'A',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )
                          : null,
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFF5722),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: const Icon(Icons.camera_alt, color: Colors.white, size: 18),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Tap to change photo',
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
              const SizedBox(height: 32),

              // Student Information
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F7FF),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFF3B82F6).withOpacity(0.3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.school, color: Color(0xFF3B82F6), size: 20),
                        const SizedBox(width: 8),
                        Text(
                          'Student Information',
                          style: TextStyle(
                            color: const Color(0xFF1F2937),
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildReadOnlyField('Student Name', _studentName),
                    _buildReadOnlyField('Class', _studentClass),
                    _buildReadOnlyField('Roll Number', _studentRollNo),
                    const SizedBox(height: 8),
                    Text(
                      'Note: Student information cannot be edited. Contact school administration for changes.',
                      style: TextStyle(color: Colors.grey[600], fontSize: 11),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Parent Information
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.family_restroom, color: Color(0xFFFF5722), size: 20),
                        const SizedBox(width: 8),
                        Text(
                          'Parent Information',
                          style: TextStyle(
                            color: const Color(0xFF1F2937),
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      initialValue: _parentName,
                      decoration: InputDecoration(
                        labelText: 'Parent Name',
                        prefixIcon: const Icon(Icons.person_outline),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter parent name';
                        }
                        return null;
                      },
                      onSaved: (value) => _parentName = value!,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      initialValue: _email,
                      decoration: InputDecoration(
                        labelText: 'Email Address',
                        prefixIcon: const Icon(Icons.email_outlined),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter email address';
                        }
                        if (!value.contains('@')) {
                          return 'Please enter a valid email';
                        }
                        return null;
                      },
                      onSaved: (value) => _email = value!,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      initialValue: _phone,
                      decoration: InputDecoration(
                        labelText: 'Phone Number',
                        prefixIcon: const Icon(Icons.phone_outlined),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter phone number';
                        }
                        if (value.length < 10) {
                          return 'Please enter a valid phone number';
                        }
                        return null;
                      },
                      onSaved: (value) => _phone = value!,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Save Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _saveProfile,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF5722),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'SAVE CHANGES',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildReadOnlyField(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(color: Colors.grey[600], fontSize: 12),
          ),
          const SizedBox(height: 4),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Text(
              value,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}

// Contact Page

class ContactPage extends StatelessWidget {
  const ContactPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact Information'),
        backgroundColor: const Color(0xFFFF5722),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // School Information
            _buildContactSection(
              title: 'School Administration',
              icon: Icons.school,
              color: const Color(0xFF3B82F6),
              contacts: [
                _ContactItem(
                  type: 'Main Office',
                  number: '+91 40 1234 5678',
                  email: 'info@adityaschool.edu',
                  icon: Icons.business,
                ),
                _ContactItem(
                  type: 'Principal',
                  number: '+91 98765 43210',
                  email: 'principal@adityaschool.edu',
                  icon: Icons.supervisor_account,
                ),
                _ContactItem(
                  type: 'Admissions',
                  number: '+91 40 1234 5679',
                  email: 'admissions@adityaschool.edu',
                  icon: Icons.how_to_reg,
                ),
                _ContactItem(
                  type: 'Accounts',
                  number: '+91 40 1234 5680',
                  email: 'accounts@adityaschool.edu',
                  icon: Icons.account_balance_wallet,
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Class Teacher
            _buildContactSection(
              title: 'Class Teacher',
              icon: Icons.person,
              color: const Color(0xFF10B981),
              contacts: [
                _ContactItem(
                  type: 'Ms. Priya Reddy',
                  number: '+91 98765 43211',
                  email: 'priya.reddy@adityaschool.edu',
                  icon: Icons.assignment_ind,
                  subject: 'Class Teacher - Grade 5A',
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Transport Department
            _buildContactSection(
              title: 'Transport Department',
              icon: Icons.directions_bus,
              color: const Color(0xFFF97316),
              contacts: [
                _ContactItem(
                  type: 'Transport Incharge',
                  number: '+91 98765 43212',
                  email: 'transport@adityaschool.edu',
                  icon: Icons.local_shipping,
                ),
                _ContactItem(
                  type: 'Bus Driver (Route 5)',
                  number: '+91 98765 43213',
                  email: null,
                  icon: Icons.emoji_transportation,
                  name: 'Mr. Ramesh Kumar',
                  busNumber: 'KA-01-AB-1234',
                ),
                _ContactItem(
                  type: 'Bus Attendant',
                  number: '+91 98765 43214',
                  email: null,
                  icon: Icons.people,
                  name: 'Ms. Sunita',
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Emergency Contacts
            _buildContactSection(
              title: 'Emergency Contacts',
              icon: Icons.warning,
              color: const Color(0xFFEF4444),
              contacts: [
                _ContactItem(
                  type: 'Security',
                  number: '+91 40 1234 5681',
                  email: null,
                  icon: Icons.security,
                ),
                _ContactItem(
                  type: 'Medical Room',
                  number: '+91 40 1234 5682',
                  email: 'medical@adityaschool.edu',
                  icon: Icons.local_hospital,
                ),
              ],
            ),

            const SizedBox(height: 32),

            // School Address
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.location_on, color: Color(0xFFFF5722), size: 20),
                      SizedBox(width: 8),
                      Text(
                        'School Address',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Color(0xFF1F2937),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Aditya International School\nPlot No. 123, Gachibowli\nHyderabad, Telangana 500032\nIndia',
                    style: TextStyle(color: Colors.grey[700], fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Office Hours: 8:00 AM - 5:00 PM\nMonday to Saturday',
                    style: TextStyle(color: Colors.grey[600], fontSize: 12),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildContactSection({
    required String title,
    required IconData icon,
    required Color color,
    required List<_ContactItem> contacts,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: const Color(0xFF1F2937),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...contacts.map((contact) => _buildContactCard(contact, color)),
        ],
      ),
    );
  }

  Widget _buildContactCard(_ContactItem contact, Color sectionColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(contact.icon, color: sectionColor, size: 18),
              const SizedBox(width: 8),
              Text(
                contact.type,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: const Color(0xFF1F2937),
                ),
              ),
              if (contact.name != null) ...[
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: sectionColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    contact.name!,
                    style: TextStyle(
                      color: sectionColor,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ],
          ),
          if (contact.subject != null) ...[
            const SizedBox(height: 4),
            Text(
              contact.subject!,
              style: TextStyle(color: Colors.grey[600], fontSize: 12),
            ),
          ],
          if (contact.busNumber != null) ...[
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.directions_bus, size: 12, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(
                  contact.busNumber!,
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
              ],
            ),
          ],
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.phone, size: 16, color: Colors.grey[600]),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  contact.number,
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
              ),
              IconButton(
                icon: Icon(Icons.phone_outlined, color: sectionColor),
                onPressed: () {
                  // Handle phone call
                },
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                iconSize: 20,
              ),
            ],
          ),
          if (contact.email != null) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.email, size: 16, color: Colors.grey[600]),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    contact.email!,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.email_outlined, color: sectionColor),
                  onPressed: () {
                    // Handle email
                  },
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  iconSize: 20,
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _ContactItem {
  final String type;
  final String number;
  final String? email;
  final IconData icon;
  final String? name;
  final String? subject;
  final String? busNumber;

  _ContactItem({
    required this.type,
    required this.number,
    this.email,
    required this.icon,
    this.name,
    this.subject,
    this.busNumber,
  });
}