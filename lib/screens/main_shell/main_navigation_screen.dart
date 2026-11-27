import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../directory/business_directory_screen.dart';
import '../home/home_screen.dart';
import '../jobs/jobs_screen.dart';
import '../profile/profile_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  List<Widget> get _screens => [
    HomeScreen(onTabSelected: (index) => setState(() => _currentIndex = index)),
    const BusinessDirectoryScreen(showBackButton: false),
    const JobsScreen(showBackButton: false),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _currentIndex == 0,

      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;

        if (_currentIndex != 0) {
          setState(() {
            _currentIndex = 0;
          });
        }
      },
      child: Scaffold(
        body: IndexedStack(index: _currentIndex, children: _screens),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: context.card,
            border: Border(top: BorderSide(color: context.border, width: 1)),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, -3))],
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildNavItem(index: 0, label: 'Home', icon: Icons.home_rounded, activeIcon: Icons.home_rounded),
                  _buildNavItem(index: 1, label: 'Directory', icon: Icons.storefront_outlined, activeIcon: Icons.storefront_rounded),
                  _buildNavItem(index: 2, label: 'Jobs', icon: Icons.work_outline_rounded, activeIcon: Icons.work_rounded),
                  _buildNavItem(index: 3, label: 'More', icon: Icons.more_horiz_outlined, activeIcon: Icons.more_horiz),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({required int index, required String label, required IconData icon, required IconData activeIcon}) {
    final isSelected = _currentIndex == index;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(color: isSelected ? context.primary.withValues(alpha: 0.1) : Colors.transparent, borderRadius: BorderRadius.circular(16)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(isSelected ? activeIcon : icon, size: 22, color: isSelected ? context.primary : context.textSecondary),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(fontSize: 11.5, fontWeight: isSelected ? FontWeight.bold : FontWeight.w500, color: isSelected ? context.primary : context.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}
