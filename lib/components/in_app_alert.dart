import 'package:daily_planner_app/global.dart';
import 'package:daily_planner_app/utils/app_colors.dart';
import 'package:flutter/material.dart';

enum AlertVariant { info, success, warning, danger }

/// Shows a floating alert pill near the bottom of the screen.
///
/// Appears at a fixed position, stays visible briefly, then fades out.
/// Tap or drag down to dismiss early.
void showInAppAlert({
  required String message,
  AlertVariant variant = AlertVariant.info,
}) {
  final overlay = navigatorKey.currentState?.overlay;
  if (overlay == null) return;

  late OverlayEntry entry;
  bool removed = false;

  final animController = AnimationController(
    vsync: overlay,
    duration: const Duration(milliseconds: 300),
  );

  void dismiss() {
    if (removed) return;
    removed = true;
    animController.reverse().then((_) {
      entry.remove();
      animController.dispose();
    });
  }

  final color = switch (variant) {
    AlertVariant.info => AppColors.primary,
    AlertVariant.success => const Color(0xFF2E7D32),
    AlertVariant.warning => const Color(0xFFE65100),
    AlertVariant.danger => const Color(0xFFC62828),
  };

  final icon = switch (variant) {
    AlertVariant.info => Icons.info_outline,
    AlertVariant.success => Icons.check_circle_outline,
    AlertVariant.warning => Icons.warning_amber_rounded,
    AlertVariant.danger => Icons.error_outline,
  };

  final (Color bgColor, Color fgColor, Border? border) = switch (variant) {
    AlertVariant.info => (
      Colors.white,
      AppColors.primary,
      Border.all(color: AppColors.surface, width: 1.5),
    ),
    AlertVariant.success => (
      const Color(0xFFE8F5E9),
      color,
      Border.all(color: color, width: 1.5),
    ),
    AlertVariant.danger => (
      const Color(0xFFFFEBEE),
      color,
      Border.all(color: color, width: 1.5),
    ),
    AlertVariant.warning => (color, Colors.white, null),
  };

  entry = OverlayEntry(
    builder: (context) {
      final bottomPadding = MediaQuery.of(context).padding.bottom;
      return Positioned(
        bottom: bottomPadding + 120,
        left: 0,
        right: 0,
        child: FadeTransition(
          opacity: animController,
          child: GestureDetector(
            onTap: dismiss,
            onVerticalDragEnd: (details) {
              if (details.primaryVelocity != null &&
                  details.primaryVelocity! > 0) {
                dismiss();
              }
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Center(
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 20,
                    ),
                    decoration: BoxDecoration(
                      color: bgColor,
                      border: border,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(icon, color: fgColor, size: 18),
                        const SizedBox(width: 10),
                        Flexible(
                          child: Text(
                            message,
                            style: TextStyle(
                              fontFamily: 'FuturaLight',
                              fontSize: 14,
                              color: fgColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    },
  );

  overlay.insert(entry);
  animController.forward();

  Future.delayed(const Duration(seconds: 1), dismiss);
}
