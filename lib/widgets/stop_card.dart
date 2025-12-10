import 'package:flutter/material.dart';

class StopCard extends StatelessWidget {
  final int number;
  final String name;
  final String time;
  final String status;
  final bool isCompleted;
  final bool isCurrent;
  final VoidCallback? onTap;

  const StopCard({
    Key? key,
    required this.number,
    required this.name,
    required this.time,
    required this.status,
    required this.isCompleted,
    required this.isCurrent,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Color backgroundColor = Colors.white;
    Color borderColor = Color(0xFFE6E7EA);
    Color iconColor = Color(0xFF6B7280);
    Color statusBgColor = Color(0xFFF3F4F6);
    Color statusTextColor = Color(0xFF6B7280);
    IconData icon = Icons.location_on_outlined;
    String statusText = status;

    if (isCompleted) {
      backgroundColor = Color(0xFFECFDF5);
      borderColor = Color(0xFF10B981);
      iconColor = Color(0xFF065F46);
      statusBgColor = Color(0xFF10B981);
      statusTextColor = Colors.white;
      icon = Icons.check_circle;
      statusText = 'Crossed';
    } else if (isCurrent) {
      backgroundColor = Color(0xFFEFF6FF);
      borderColor = Color(0xFF2563EB);
      iconColor = Color(0xFF2563EB);
      statusBgColor = Color(0xFF2563EB);
      statusTextColor = Colors.white;
      icon = Icons.navigation;
      statusText = 'Current';
    }

    return Container(
      margin: EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: borderColor),
          ),
          child: Row(
            children: [
              // Status Icon
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              SizedBox(width: 12),
              
              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            name,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF111827),
                              fontFamily: 'Poppins',
                            ),
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: statusBgColor,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            statusText,
                            style: TextStyle(
                              color: statusTextColor,
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Poppins',
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.access_time, size: 12, color: Color(0xFF6B7280)),
                        SizedBox(width: 4),
                        Text(
                          time,
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF6B7280),
                            fontFamily: 'Poppins',
                          ),
                        ),
                        if (isCurrent) ...[
                          SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'GPS: 17.4359, 78.4015',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Color(0xFF2563EB),
                                    fontFamily: 'Poppins',
                                  ),
                                ),
                                Text(
                                  'Will auto-complete when near this stop',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: Color(0xFF6B7280),
                                    fontFamily: 'Poppins',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}