import 'dart:ui';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../shared/theme/app_colors.dart';
import '../providers/home_navigation_provider.dart';
import 'home_dashboard_screen.dart';
import '../../../notes/presentation/screens/notes_screen.dart';
import '../../../tasks/presentation/screens/tasks_screen.dart';
import '../../../wellbeing/presentation/screens/wellbeing_screen.dart';

@RoutePage()
class HomeTabsScreen extends ConsumerStatefulWidget {
  const HomeTabsScreen({super.key});

  @override
  ConsumerState<HomeTabsScreen> createState() => _HomeTabsScreenState();
}

class _HomeTabsScreenState extends ConsumerState<HomeTabsScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  final _pages = const [
    HomeDashboardScreen(),
    NotesScreen(),
    TasksScreen(),
    WellbeingScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onTabTapped(int index) {
    ref.read(homeNavigationProvider.notifier).setTab(index);
    _animationController.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = ref.watch(homeNavigationProvider);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          // Main content
          _pages[currentIndex],
          
          // Floating Bottom Navigation
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 0),
              child: _FloatingBottomNavBar(
                currentIndex: currentIndex,
                onTap: _onTabTapped,
                animationController: _animationController,
              ),
            ),
          ),
        ],
      ),
      extendBody: true,
    );
  }
}

class _FloatingBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final AnimationController animationController;

  const _FloatingBottomNavBar({
    required this.currentIndex,
    required this.onTap,
    required this.animationController,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    return IgnorePointer(
      ignoring: false,
      child: Container(
        margin: const EdgeInsets.only(
          left: 20,
          right: 20,
          bottom: 20,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              height: 72,
              decoration: BoxDecoration(
                color: isDark 
                  ? AppColors.bgCard.withOpacity(0.8)
                  : Colors.white.withOpacity(0.95),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: isDark 
                    ? AppColors.border.withOpacity(0.5)
                    : Colors.grey.shade300,
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.2),
                    blurRadius: 30,
                    spreadRadius: 0,
                    offset: const Offset(0, 10),
                  ),
                  BoxShadow(
                    color: Colors.black.withOpacity(isDark ? 0.3 : 0.1),
                    blurRadius: 20,
                    spreadRadius: 0,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _NavItem(
                    icon: Icons.home_rounded,
                    label: 'Home',
                    isSelected: currentIndex == 0,
                    onTap: () => onTap(0),
                    gradient: AppColors.gradientPurple,
                    animationController: animationController,
                  ),
                  _NavItem(
                    icon: Icons.menu_book_rounded,
                    label: 'Notes',
                    isSelected: currentIndex == 1,
                    onTap: () => onTap(1),
                    gradient: AppColors.gradientCool,
                    animationController: animationController,
                  ),
                  _NavItem(
                    icon: Icons.task_alt_rounded,
                    label: 'Tasks',
                    isSelected: currentIndex == 2,
                    onTap: () => onTap(2),
                    gradient: AppColors.gradientWarning,
                    animationController: animationController,
                  ),
                  _NavItem(
                    icon: Icons.favorite_rounded,
                    label: 'Wellbeing',
                    isSelected: currentIndex == 3,
                    onTap: () => onTap(3),
                    gradient: AppColors.gradientSuccess,
                    animationController: animationController,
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

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final Gradient gradient;
  final AnimationController animationController;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
    required this.gradient,
    required this.animationController,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          decoration: BoxDecoration(
            gradient: isSelected ? gradient : null,
            borderRadius: BorderRadius.circular(16),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: _getGradientColor().withOpacity(0.4),
                      blurRadius: 12,
                      spreadRadius: 0,
                    ),
                  ]
                : null,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedScale(
                scale: isSelected ? 1.1 : 1.0,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                child: Icon(
                  icon,
                  color: isSelected
                      ? Colors.white
                      : (isDark ? AppColors.textSecondary : Colors.grey.shade600),
                  size: 24,
                ),
              ),
              const SizedBox(height: 4),
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                style: TextStyle(
                  fontSize: isSelected ? 12 : 11,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected
                      ? Colors.white
                      : (isDark ? AppColors.textSecondary : Colors.grey.shade600),
                ),
                child: Text(label),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getGradientColor() {
    if (gradient == AppColors.gradientPurple) {
      return AppColors.primary;
    } else if (gradient == AppColors.gradientCool) {
      return AppColors.accentCyan;
    } else if (gradient == AppColors.gradientWarning) {
      return AppColors.warning;
    } else if (gradient == AppColors.gradientSuccess) {
      return AppColors.success;
    }
    return AppColors.primary;
  }
}
