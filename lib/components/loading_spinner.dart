import 'package:flutter/material.dart';

class LoadingSpinner extends StatelessWidget {
  const LoadingSpinner({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 80.0,
      width: 80.0,
      child: CircularProgressIndicator(
        color: Colors.grey,
        strokeWidth: 6.0,
      ),
    );
  }
}
