import 'package:flutter/material.dart';
import 'package:flutter_provider_straterkit2/configs/buttons/round_button.dart';
import 'package:flutter_provider_straterkit2/configs/utils/routes/routes_name.dart';

/// Placeholder. Replace with your real login form.
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: RoundButton(
            title: 'Continue',
            onPress: () => Navigator.pushReplacementNamed(context, RoutesName.navigationBar),
          ),
        ),
      ),
    );
  }
}
