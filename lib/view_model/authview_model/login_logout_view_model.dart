import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_provider_straterkit2/configs/services/navigator_services/navigator_services_refreshToken.dart';
import 'package:flutter_provider_straterkit2/configs/utils/routes/routes_name.dart';
import 'package:flutter_provider_straterkit2/data/network/token_manager.dart';
import 'package:flutter_provider_straterkit2/configs/utils/utils.dart';
import 'package:flutter_provider_straterkit2/model/user/user_model.dart';
import 'package:flutter_provider_straterkit2/respository/auth_repository/login_logout_repository.dart';
import 'package:flutter_provider_straterkit2/view_model/userview_model/userview_model.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginLogoutViewModel with ChangeNotifier {
  final _myRepo = LoginLogoutRepository();

  bool _loading = false;
  bool get loading => _loading;

  void setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  Future<void> loginApi(Map<String, dynamic> data, BuildContext context) async {
    setLoading(true);
    final userPreference = context.read<UserViewModel>();

    try {
      final response = await _myRepo.loginApi(data);
      final user = UserModel.fromJson(response as Map<String, dynamic>);
      await userPreference.saveUser(user);
      setLoading(false);

      final nav = NavigationService();
      nav.navigateAndClearStack(RoutesName.navigationBar);
      final navContext = nav.context;
      if (navContext != null && navContext.mounted) {
        Utils.flushBarSuccessMessage('Login Successfully', navContext);
      }
    } catch (error) {
      setLoading(false);
      if (context.mounted) _handleError(error, context);
    }
  }

  bool _loggingOut = false;
  bool get loggingOut => _loggingOut;

  void setLoggingOut(bool value) {
    _loggingOut = value;
    notifyListeners();
  }

  Future<void> logoutUser(BuildContext context) async {
    if (_loggingOut) return;
    setLoggingOut(true);
    final userPreference = context.read<UserViewModel>();

    try {
      final refreshToken = await TokenManager().refreshToken ?? '';
      try {
        await _myRepo.logoutApi(refreshToken).timeout(const Duration(seconds: 10));
      } catch (e) {
        if (kDebugMode) debugPrint('Logout API failed: $e');
      }

      await userPreference.remove();
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('image');
      setLoggingOut(false);

      NavigationService().navigateAndClearStack(RoutesName.login);
    } catch (error) {
      setLoggingOut(false);
      if (context.mounted) _handleError(error, context);
    }
  }

  void _handleError(Object error, BuildContext context) {
    Utils.flushBarErrorMessage(error.toString(), context);
  }
}
