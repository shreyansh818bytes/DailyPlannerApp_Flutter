import 'dart:async';
import 'dart:developer' as developer;

import 'package:daily_planner_app/global.dart';
import 'package:daily_planner_app/services/google_api_handler.dart';
import 'package:daily_planner_app/components/loading_spinner.dart';
import 'package:daily_planner_app/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:extension_google_sign_in_as_googleapis_auth/extension_google_sign_in_as_googleapis_auth.dart';

class SignInHandlerScreen extends StatefulWidget {
  const SignInHandlerScreen({super.key});

  @override
  State createState() => _SignInHandlerScreenState();
}

class _SignInHandlerScreenState extends State<SignInHandlerScreen> {
  final GoogleAPIHandler _api = GoogleAPIHandler();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _handleAutoSignin();
  }

  void _handleAutoSignin() async {
    try {
      await _api.googleSignIn.signInSilently();

      // Check signed-in
      final user = _api.googleSignIn.currentUser;
      if (user != null) {
        _handleSignedIn('auto');
      } else {
        setState(() {
          _isLoading = false;
        });
      }
    } catch (error) {
      developer.log(error.toString());
    }
  }

  void _handleSignedIn(String type) async {
    // Set Current user
    final currentUser = _api.googleSignIn.currentUser;
    if (currentUser == null) return;
    _api.currentUser = currentUser;

    // Set API Client
    final authClient = await _api.googleSignIn.authenticatedClient();
    if (authClient == null) return;
    _api.client = authClient;

    // Show Signed-in Snack Bar
    final userEmail = _api.currentUser.email;
    final SnackBar snackBar =
        SnackBar(content: Text('Signed-in as $userEmail.'));
    scaffoldMessengerKey.currentState?.showSnackBar(snackBar);

    // Navigate to next screen based on sign in type
    if (type == 'auto') {
      navigatorKey.currentState?.pushReplacementNamed('/home');
    } else if (type == 'manual') {
      navigatorKey.currentState?.pushReplacementNamed('/choose_calendar');
    }
  }

  Future<void> _onPressSignIn() async {
    setState(() {
      _isLoading = true;
    });
    try {
      await _api.googleSignIn.signIn();

      // Check signed-in
      final user = _api.googleSignIn.currentUser;
      if (user != null) {
        _handleSignedIn('manual');
      } else {
        // Show Sign-in Failed Snackbar
        const SnackBar snackbar =
            SnackBar(content: Text('Couldn\'t sign-in. Please try again.'));
        scaffoldMessengerKey.currentState?.showSnackBar(snackbar);

        setState(() {
          _isLoading = false;
        });
      }
    } catch (error) {
      developer.log(error.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: Column(
              children: <Widget>[
                const Spacer(flex: 2),
                Image.asset(
                  'assets/app_icon_512x512.png',
                  height: 120,
                  color: AppColors.primary,
                ),
                const SizedBox(height: 24.0),
                const Text(
                  'DailyPlanner',
                  style: TextStyle(
                    fontFamily: 'Futura',
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 8.0),
                const Text(
                  'Stay on Top of Your Day',
                  style: TextStyle(
                    fontFamily: 'FuturaLight',
                    fontSize: 18,
                    color: AppColors.subtitleText,
                  ),
                ),
                const Spacer(flex: 3),
                const SizedBox(height: 24.0),
                _isLoading
                    ? const LoadingSpinner()
                    : SizedBox(
                        width: double.infinity,
                        height: 56.0,
                        child: OutlinedButton(
                          onPressed: _onPressSignIn,
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: AppColors.surface),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(28.0),
                            ),
                            backgroundColor: Colors.white,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/g_logo.png',
                                height: 24.0,
                              ),
                              const SizedBox(width: 12.0),
                              const Text(
                                'Sign in with Google',
                                style: TextStyle(
                                  fontFamily: 'Futura',
                                  fontSize: 18,
                                  color: AppColors.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                const SizedBox(height: 16.0),
                const Text(
                  'Choose an account to sync calendar with',
                  style: TextStyle(
                    fontFamily: 'FuturaLight',
                    fontSize: 14,
                    color: AppColors.helperText,
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
