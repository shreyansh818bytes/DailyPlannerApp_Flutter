import 'package:daily_planner_app/utils/app_colors.dart';
import 'package:daily_planner_app/models/calendar.dart';
import 'package:flutter/material.dart';

class CalendarItem extends StatelessWidget {
  final CalendarModel calendar;
  final bool isSelected;
  final VoidCallback? onTap;

  const CalendarItem({
    super.key,
    required this.calendar,
    required this.isSelected,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final calendarColor = Color(calendar.colorInt);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? calendarColor : Colors.grey.shade200,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 4,
              height: 56,
              decoration: BoxDecoration(
                color: calendarColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  bottomLeft: Radius.circular(12),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      calendar.title,
                      style: const TextStyle(
                        fontFamily: 'Futura',
                        fontSize: 15,
                        color: AppColors.primary,
                      ),
                    ),
                    if (calendar.description.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        calendar.description,
                        style: const TextStyle(
                          fontFamily: 'FuturaLight',
                          fontSize: 13,
                          color: AppColors.subtitleText,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Icon(
                isSelected ? Icons.check_circle : Icons.circle_outlined,
                color: isSelected ? calendarColor : Colors.grey.shade400,
                size: 24,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
