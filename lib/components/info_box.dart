import 'package:daily_planner_app/utils/app_colors.dart';
import 'package:flutter/material.dart';

class InfoBox extends StatelessWidget {
  final String message;

  const InfoBox({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.info_outline,
            color: AppColors.subtitleText,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                fontFamily: 'FuturaLight',
                fontSize: 13,
                color: AppColors.subtitleText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
