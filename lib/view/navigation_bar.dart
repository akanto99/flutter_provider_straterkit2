import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_provider_straterkit2/configs/res/color.dart';
import 'package:flutter_provider_straterkit2/configs/res/text_styles.dart';

class NavigationScreen extends StatefulWidget {
  final int initialIndex;
  const NavigationScreen({super.key, this.initialIndex = 0});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  static const List<Widget> _pages = [
    Text("Home 1"),
    Text("Home 2"),
    Text("Home 3"),
    Text("Home 4"),
  ];
  static const List<String> _labels = ['Home', 'Explore', 'Bell', 'Profile'];
  static const List<IconData> _icons = [
    Icons.home,
    Icons.explore,
    Icons.notifications,
    Icons.person,
  ];
  static const List<IconData> _iconsOutlined = [
    Icons.home_outlined,
    Icons.explore_outlined,
    Icons.notifications_outlined,
    Icons.person_outline,
  ];

  late int _currentIndex;
  DateTime? _lastBackPressed;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  void _onBack(bool didPop, Object? result) {
    if (didPop) return;

    final now = DateTime.now();
    final isDoubleBack =
        _lastBackPressed != null &&
        now.difference(_lastBackPressed!) < const Duration(seconds: 2);

    if (isDoubleBack) {
      SystemNavigator.pop();
      return;
    }

    _lastBackPressed = now;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Center(
          child: Text(
            'Double tap to exit',
            style: AppTextStyles.body(context, weight: FontWeight.w600),
          ),
        ),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.containerBackground(context),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: _onBack,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: SafeArea(child: _pages[_currentIndex]),
        bottomNavigationBar: DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.navBar(context),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: SizedBox(
              height: 65,
              child: Column(
                children: [
                  Divider(color: AppColors.border(context), height: 1),
                  Expanded(
                    child: Row(
                      children: List.generate(_icons.length, (index) {
                        final bool isSelected = _currentIndex == index;
                        final Color color = isSelected
                            ? AppColors.primary
                            : AppColors.subtitle(context);

                        return Expanded(
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () => setState(() => _currentIndex = index),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  isSelected
                                      ? _icons[index]
                                      : _iconsOutlined[index],
                                  size: 24,
                                  color: color,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  _labels[index],
                                  style: AppTextStyles.caption(
                                    context,
                                    weight: isSelected
                                        ? FontWeight.w600
                                        : FontWeight.w400,
                                    color: color,
                                  ).copyWith(fontSize: 11),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
