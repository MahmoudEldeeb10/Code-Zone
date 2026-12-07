import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/localization/l10n_extension.dart';
import '../../../core/theme/theme_extensions.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/tab_refresh_notifier.dart';

/// The frame around the three main tabs.
/// Mobile: bottom bar. Tablet: small side rail. Desktop: full sidebar.
class MainShell extends StatelessWidget {
  const MainShell({super.key, required this.navigationShell});

  /// Provided by go_router. It shows the current tab and switches tabs.
  final StatefulNavigationShell navigationShell;

  void _onTabSelected(BuildContext context, int index) {
    // Tapping the current tab again goes back to its first page.
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );

    // Tell the tabs which one was opened, so they can reload their data.
    context.read<TabRefreshNotifier>().tabSelected(index);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final ScreenSize screenSize = Responsive.of(context);

    final List<_NavItem> items = [
      _NavItem(Icons.menu_book_outlined, Icons.menu_book, l10n.navCourses),
      _NavItem(
        Icons.credit_card_outlined,
        Icons.credit_card,
        l10n.navMyCourses,
      ),
      _NavItem(Icons.person_outline, Icons.person, l10n.navAccount),
    ];

    // ---------- Mobile ----------
    if (screenSize == ScreenSize.mobile) {
      return Scaffold(
        body: navigationShell,
        bottomNavigationBar: NavigationBar(
          selectedIndex: navigationShell.currentIndex,
          onDestinationSelected: (index) => _onTabSelected(context, index),
          destinations: [
            for (final item in items)
              NavigationDestination(
                icon: Icon(item.icon),
                selectedIcon: Icon(item.selectedIcon),
                label: item.label,
              ),
          ],
        ),
      );
    }

    // ---------- Tablet and desktop ----------
    final bool isDesktop = screenSize == ScreenSize.desktop;

    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: navigationShell.currentIndex,
            onDestinationSelected: (index) => _onTabSelected(context, index),
            extended: isDesktop,
            labelType: isDesktop
                ? NavigationRailLabelType.none
                : NavigationRailLabelType.all,
            leading: _BrandHeader(showName: isDesktop),
            destinations: [
              for (final item in items)
                NavigationRailDestination(
                  icon: Icon(item.icon),
                  selectedIcon: Icon(item.selectedIcon),
                  label: Text(item.label),
                ),
            ],
          ),
          const VerticalDivider(width: 1),
          Expanded(
            // Keeps the content centered with a max width on huge screens.
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: Responsive.maxContentWidth,
                ),
                child: navigationShell,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// One tab: its two icons and its label.
class _NavItem {
  const _NavItem(this.icon, this.selectedIcon, this.label);

  final IconData icon;
  final IconData selectedIcon;
  final String label;
}

/// Logo area at the top of the side rail.
/// TODO: replace the icon with the real Code Zone logo.
class _BrandHeader extends StatelessWidget {
  const _BrandHeader({required this.showName});

  final bool showName;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.code_rounded, size: 32, color: context.colors.primary),
          if (showName) ...[
            const SizedBox(width: AppSpacing.sm),
            Text(context.l10n.appName, style: context.text.titleLarge),
          ],
        ],
      ),
    );
  }
}
