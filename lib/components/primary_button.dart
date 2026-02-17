import 'package:daily_planner_app/utils/app_colors.dart';
import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final String? loadingLabel;

  const PrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.loadingLabel,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          disabledBackgroundColor: AppColors.primary,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: isLoading
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(
                    height: 18,
                    width: 18,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2.5,
                    ),
                  ),
                  if (loadingLabel != null) ...[
                    const SizedBox(width: 10),
                    Text(
                      loadingLabel!,
                      style: const TextStyle(
                        fontFamily: 'Futura',
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ],
              )
            : Text(
                label,
                style: const TextStyle(
                  fontFamily: 'Futura',
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),
      ),
    );
  }
}
