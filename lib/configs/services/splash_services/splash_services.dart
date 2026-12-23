import 'package:flutter/material.dart';
import 'package:flutter_provider_straterkit2/configs/utils/routes/routes_name.dart';
import 'package:flutter_provider_straterkit2/data/network/token_manager.dart';
import 'package:flutter_provider_straterkit2/view_model/userview_model/userview_model.dart';
import 'package:provider/provider.dart';

class SplashService {
  Future<void> navigateAfterDelay(BuildContext context) async {
    final user = context.read<UserViewModel>();
    await Future.delayed(const Duration(seconds: 2));

    var signedIn = false;
    try {
      signedIn = await TokenManager().hasSession;
      if (signedIn) await user.loadUserFromPrefs();
    } catch (e) {
      debugPrint('Could not read session: $e');
      signedIn = false;
    }

    if (!context.mounted) return;
    Navigator.pushNamedAndRemoveUntil(
      context,
      signedIn ? RoutesName.navigationBar : RoutesName.login,
      (route) => false,
    );
  }
}
