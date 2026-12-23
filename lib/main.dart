import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_provider_straterkit2/data/network/NetworkApiService.dart';
import 'package:flutter_provider_straterkit2/theme/app_theme.dart';
import 'package:flutter_provider_straterkit2/theme/theme_provider.dart';
import 'package:flutter_provider_straterkit2/view_model/authview_model/login_logout_view_model.dart';
import 'package:flutter_provider_straterkit2/view_model/userview_model/userview_model.dart';
import 'package:provider/provider.dart';

import 'configs/services/navigator_services/navigator_services_refreshToken.dart';
import 'configs/utils/routes/routes.dart';
import 'configs/utils/routes/routes_name.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  final themeProvider = ThemeProvider();
  await themeProvider.initializeTheme();

  final userViewModel = UserViewModel();
  NetworkApiService.onSessionExpired = () {
    userViewModel.remove();
    NavigationService().navigateAndClearStack(RoutesName.login);
  };

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<ThemeProvider>.value(value: themeProvider),
        ChangeNotifierProvider(create: (_) => LoginLogoutViewModel()),
        ChangeNotifierProvider<UserViewModel>.value(value: userViewModel),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, _) {
        return MaterialApp(
          navigatorKey: NavigationService.navigatorKey,
          debugShowCheckedModeBanner: false,
          title: 'Flutter Provider Starter Kit',
          themeMode: themeProvider.themeMode,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          initialRoute: RoutesName.splash,
          onGenerateRoute: Routes.generateRoute,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling),
            child: child!,
          ),
        );
      },
    );
  }
}