import 'package:flutter/material.dart';
import 'package:flutter_provider_straterkit2/theme/theme_provider.dart';
import 'package:provider/provider.dart';

class ChangeThemeButtonWidget extends StatelessWidget {
  const ChangeThemeButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Switch.adaptive(
      value: Theme.of(context).brightness == Brightness.dark,
      onChanged: context.read<ThemeProvider>().toggleTheme,
    );
  }
}
