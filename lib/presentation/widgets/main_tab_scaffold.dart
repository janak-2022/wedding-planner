import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/core/theme/app_colors.dart';
import 'package:perfect_wedding_planner/core/utils/platform_utils.dart';
import 'package:perfect_wedding_planner/presentation/widgets/responsive_layout.dart';
import 'package:perfect_wedding_planner/presentation/widgets/web_navigation_rail.dart';

class MainTabScaffold extends StatefulWidget {
  final Widget child;
  
  const MainTabScaffold({
    Key? key,
    required this.child,
  }) : super(key: key);

  @override
  State<MainTabScaffold> createState() => _MainTabScaffoldState();
}

class _MainTabScaffoldState extends State<MainTabScaffold> {
  int _currentIndex = 0;
  
  final List<String> _tabPaths = [
    '/home',
    '/checklist',
    '/guests',
    '/budget',
    '/vendors',
  ];
  
  final List<String> _tabLabels = [
    'Home',
    'Tasks',
    'Guests',
    'Budget',
    'Vendors',
  ];
  
  final List<IconData> _tabIcons = [
    Icons.home_outlined,
    Icons.check_circle_outline,
    Icons.people_outline,
    Icons.account_balance_wallet_outlined,
    Icons.store_outlined,
  ];
  
  void _onDestinationSelected(int index) {
    if (index != _currentIndex) {
      context.go(_tabPaths[index]);
    }
  }
  
  @override
  Widget build(BuildContext context) {
    // Update current index based on location
    final location = GoRouterState.of(context).matchedLocation;
    for (int i = 0; i < _tabPaths.length; i++) {
      if (location.startsWith(_tabPaths[i])) {
        _currentIndex = i;
        break;
      }
    }
    
    return ResponsiveLayout(
      mobile: _buildMobileLayout(),
      tablet: _buildTabletLayout(),
      desktop: _buildDesktopLayout(),
    );
  }
  
  Widget _buildMobileLayout() {
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onDestinationSelected,
        items: List.generate(
          _tabLabels.length,
          (index) => BottomNavigationBarItem(
            icon: Icon(_tabIcons[index]),
            label: _tabLabels[index],
          ),
        ),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textMedium,
        showUnselectedLabels: true,
        selectedFontSize: 12,
        unselectedFontSize: 12,
      ),
    );
  }
  
  Widget _buildTabletLayout() {
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: _currentIndex,
            onDestinationSelected: _onDestinationSelected,
            labelType: NavigationRailLabelType.all,
            backgroundColor: AppColors.surface,
            selectedIconTheme: const IconThemeData(
              color: AppColors.primary,
            ),
            selectedLabelTextStyle: TextStyles.caption.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
            unselectedIconTheme: IconThemeData(
              color: AppColors.textMedium,
            ),
            unselectedLabelTextStyle: TextStyles.caption.copyWith(
              color: AppColors.textMedium,
            ),
            destinations: List.generate(
              _tabLabels.length,
              (index) => NavigationRailDestination(
                icon: Icon(_tabIcons[index]),
                label: Text(_tabLabels[index]),
              ),
            ),
          ),
          const VerticalDivider(thickness: 1, width: 1),
          Expanded(child: widget.child),
        ],
      ),
    );
  }
  
  Widget _buildDesktopLayout() {
    return Scaffold(
      body: Row(
        children: [
          WebNavigationRail(
            selectedIndex: _currentIndex,
            onDestinationSelected: _onDestinationSelected,
          ),
          Expanded(child: widget.child),
        ],
      ),
    );
  }
}