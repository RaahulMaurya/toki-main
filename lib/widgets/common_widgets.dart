import 'package:flutter/material.dart';

class CommonWidgets {
  // Colors
  static const Color primaryColor = Color(0xFF2563EB);
  static const Color scaffoldBackground = Color(0xFFF6F7FB);
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color borderColor = Color(0xFFE6E7EA);
  static const Color successColor = Color(0xFF10B981);
  static const Color warningColor = Color(0xFFF59E0B);
  static const Color errorColor = Color(0xFFEF4444);
  static const Color infoColor = Color(0xFF3B82F6);

  // Gradients
  static Gradient get parentsHeroGradient => const LinearGradient(
    colors: [Color(0xFFF97316), Color(0xFFFB923C)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static Gradient get primaryGradient => const LinearGradient(
    colors: [Color(0xFF2563EB), Color(0xFF1D4ED8)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static Gradient get teacherGradient => const LinearGradient(
    colors: [Color(0xFF10B981), Color(0xFF059669)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static Gradient get ticketsGradient => const LinearGradient(
    colors: [Color(0xFF8B5CF6), Color(0xFF7C3AED)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static Gradient get approvalsGradient => const LinearGradient(
    colors: [Color(0xFFF59E0B), Color(0xFFD97706)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static Gradient get infoGradient => const LinearGradient(
    colors: [Color(0xFF3B82F6), Color(0xFF1D4ED8)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static Gradient get successGradient => const LinearGradient(
    colors: [Color(0xFF10B981), Color(0xFF059669)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Text styles
  static TextStyle headlineLarge({Color color = textPrimary}) => TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: color,
  );

  static TextStyle headlineMedium({Color color = textPrimary}) => TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: color,
  );

  static TextStyle titleLarge({Color color = textPrimary}) => TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: color,
  );

  static TextStyle titleMedium({Color color = textPrimary}) => TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: color,
  );

  static TextStyle bodyLarge({Color color = textPrimary}) => TextStyle(
    fontSize: 16,
    color: color,
  );

  static TextStyle bodyMedium({Color color = textPrimary}) => TextStyle(
    fontSize: 14,
    color: color,
  );

  static TextStyle bodySmall({Color color = textSecondary}) => TextStyle(
    fontSize: 12,
    color: color,
  );

  static TextStyle caption({Color color = textSecondary}) => TextStyle(
    fontSize: 11,
    color: color,
  );

  // Generic card container - UPDATED to accept borderColor parameter
  static Widget card({
    required Widget child,
    EdgeInsetsGeometry padding = const EdgeInsets.all(16),
    Color backgroundColor = cardBackground,
    double borderRadius = 12,
    bool hasShadow = true,
    Color borderColor = borderColor, // This was missing in your original
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: padding,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(color: borderColor),
          boxShadow: hasShadow
              ? [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ]
              : null,
        ),
        child: child,
      ),
    );
  }

  // NEW METHODS - Add all missing methods that are referenced in errors

  // Badge widget
  static Widget badge({
    required String text,
    Color backgroundColor = const Color(0xFFF3F4F6),
    Color textColor = const Color(0xFF374151),
    double borderRadius = 8,
    double horizontalPadding = 8,
    double verticalPadding = 4,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: verticalPadding,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Text(
        text,
        style: bodySmall(color: textColor).copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // Icon Circle widget
  static Widget iconCircle({
    required IconData icon,
    Color backgroundColor = const Color(0xFFEFF6FF),
    Color iconColor = const Color(0xFF2563EB),
    double size = 40,
    double iconSize = 20,
  }) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        size: iconSize,
        color: iconColor,
      ),
    );
  }

  // Action Button widget
  static Widget actionButton({
    required String text,
    VoidCallback? onPressed,
    bool isPrimary = true,
    IconData? icon,
  }) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isPrimary ? primaryColor : Colors.transparent,
          foregroundColor: isPrimary ? Colors.white : primaryColor,
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: isPrimary
                ? BorderSide.none
                : BorderSide(color: primaryColor, width: 1),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 18),
              const SizedBox(width: 8),
            ],
            Text(
              text,
              style: bodyMedium().copyWith(
                fontWeight: FontWeight.w600,
                color: isPrimary ? Colors.white : primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Teacher Hero Section
  static Widget teacherHeroSection({
    required String day,
    required String date,
    required String teacherName,
    required String designation,
    required String schoolName,
    required int totalStudents,
    required double avgAttendance,
    required double avgGrade,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: teacherGradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$day, $date',
                      style: bodySmall(color: Colors.white.withOpacity(0.9)),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      teacherName,
                      style: titleLarge(color: Colors.white),
                    ),
                    Text(
                      designation,
                      style: bodyMedium(color: Colors.white.withOpacity(0.9)),
                    ),
                  ],
                ),
              ),
              iconCircle(
                icon: Icons.person,
                backgroundColor: Colors.white.withOpacity(0.2),
                iconColor: Colors.white,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildTeacherStat('$totalStudents', 'Students'),
              _buildTeacherStat('${avgAttendance.toInt()}%', 'Attendance'),
              _buildTeacherStat('${avgGrade.toInt()}%', 'Avg Grade'),
            ],
          ),
        ],
      ),
    );
  }

  static Widget _buildTeacherStat(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: headlineMedium(color: Colors.white).copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: bodySmall(color: Colors.white.withOpacity(0.9)),
        ),
      ],
    );
  }

  // Class Teacher Bottom Navigation
  static Widget buildClassTeacherBottomNavigation({
    required int currentIndex,
    required Function(int) onTap,
  }) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      backgroundColor: cardBackground,
      selectedItemColor: primaryColor,
      unselectedItemColor: textSecondary,
      selectedLabelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
      unselectedLabelStyle: const TextStyle(fontSize: 12),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.analytics_outlined),
          activeIcon: Icon(Icons.analytics),
          label: 'Analytics',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.assignment_outlined),
          activeIcon: Icon(Icons.assignment),
          label: 'Tasks',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.settings_outlined),
          activeIcon: Icon(Icons.settings),
          label: 'Settings',
        ),
      ],
    );
  }

  // Segmented Tabs
  static Widget segmentedTabs({
    required List<String> tabs,
    required int selectedIndex,
    required Function(int) onTap,
  }) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: List.generate(tabs.length, (index) {
          final isSelected = index == selectedIndex;
          return Expanded(
            child: GestureDetector(
              onTap: () => onTap(index),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: isSelected
                      ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ]
                      : null,
                ),
                child: Text(
                  tabs[index],
                  textAlign: TextAlign.center,
                  style: bodySmall(
                    color: isSelected ? primaryColor : textSecondary,
                  ).copyWith(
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

  // Parents hero (existing method - keep as is)
  static Widget parentsHero({
    required String studentName,
    required String subtitle,
    required List<Widget> statPills,
    required VoidCallback onTap,
    String schoolInitial = 'A',
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: parentsHeroGradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: onTap,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        schoolInitial,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(studentName,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            )),
                        const SizedBox(height: 4),
                        Text(
                          subtitle,
                          style: TextStyle(
                              color: Colors.white.withOpacity(0.9), fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: statPills,
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              const Icon(Icons.calendar_today, size: 16, color: Colors.white70),
              const SizedBox(width: 8),
              Text(
                _formattedDate(),
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Stat pill (existing method - keep as is)
  static Widget statPill({
    required String value,
    required String label,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.12),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                color: Colors.white.withOpacity(0.95),
                fontSize: 12,
              ),
            )
          ],
        ),
      ),
    );
  }

  // Alert Banner (existing method - keep as is)
  static Widget alertBanner({
    required String title,
    required String message,
    required VoidCallback onDismiss,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3F3),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFECACA)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.warning_amber, color: errorColor, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFFB91C1C))),
                const SizedBox(height: 6),
                Text(message, style: bodySmall(color: errorColor)),
              ],
            ),
          ),
          IconButton(
            onPressed: onDismiss,
            icon: Icon(Icons.close, color: textSecondary),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }

  // Card header (existing method - keep as is)
  static Widget cardHeader({
    required IconData icon,
    required String title,
    Widget? trailing,
    Color iconBackground = const Color(0xFFEFF6FF),
    Color iconColor = const Color(0xFF2563EB),
  }) {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: iconBackground,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 20, color: iconColor),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            style: titleMedium(color: textPrimary),
          ),
        ),
        if (trailing != null) trailing,
      ],
    );
  }

  // Small badge (existing method - keep as is)
  static Widget smallBadge({
    required String text,
    Color backgroundColor = const Color(0xFFFEEBC8),
    Color textColor = const Color(0xFFF97316),
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(text, style: bodySmall(color: textColor).copyWith(fontWeight: FontWeight.w600)),
    );
  }

  // Card footer (existing method - keep as is)
  static Widget cardFooter(String text, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Text(text, style: bodyMedium(color: primaryColor).copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(width: 6),
          Icon(Icons.arrow_forward, size: 16, color: primaryColor),
        ],
      ),
    );
  }

  // Bottom navigation bar (existing method - keep as is)
  static Widget bottomNavigationBar({
    required int currentIndex,
    required Function(int) onTap,
  }) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      backgroundColor: cardBackground,
      selectedItemColor: primaryColor,
      unselectedItemColor: textSecondary,
      selectedLabelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
      unselectedLabelStyle: const TextStyle(fontSize: 12),
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.directions_bus_outlined), activeIcon: Icon(Icons.directions_bus), label: 'Bus'),
        BottomNavigationBarItem(icon: Icon(Icons.confirmation_number_outlined), activeIcon: Icon(Icons.confirmation_number), label: 'Tickets'),
        BottomNavigationBarItem(icon: Icon(Icons.more_horiz_outlined), activeIcon: Icon(Icons.more_horiz), label: 'More'),
      ],
    );
  }

  // App header (existing method - keep as is)
  static Widget appHeader({
    String schoolName = 'Aditya International School',
    String poweredBy = 'Powered by Toki Tech',
    String selectedLanguage = 'తెలుగు',
    VoidCallback? onLanguageToggle,
    String schoolInitial = 'A',
  }) {
    return Container(
      height: 72,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(
        color: cardBackground,
        border: Border(
          bottom: BorderSide(color: borderColor, width: 1),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFFF97316),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(
                schoolInitial,
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(schoolName, style: titleMedium(color: textPrimary)),
                const SizedBox(height: 2),
                Text(poweredBy, style: caption(color: textSecondary)),
              ],
            ),
          ),
          GestureDetector(
            onTap: onLanguageToggle,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFFF1F5F9)),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 6, offset: const Offset(0, 3))],
              ),
              child: Text(selectedLanguage, style: caption(color: const Color(0xFFF97316)).copyWith(fontWeight: FontWeight.w600)),
            ),
          )
        ],
      ),
    );
  }

  static String _formattedDate() {
    return 'Saturday, November 9, 2025';
  }
}