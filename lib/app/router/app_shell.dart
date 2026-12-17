import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/providers/app_providers.dart';
import '../../core/widgets/accessible_widgets.dart';
import '../../l10n/app_localizations.dart';
import '../theme/app_tokens.dart';

class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _onSelectBranch(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= 1024;
    final isTablet = width >= 768 && width < 1024;
    final isOnline = ref.watch(connectivityProvider).value ?? true;

    final destinations = [
      (Icons.home_outlined, Icons.home_rounded, l10n.navHome),
      (Icons.people_outline_rounded, Icons.people_rounded, l10n.navNetwork),
      (Icons.checklist_outlined, Icons.checklist_rounded, l10n.navProgress),
      (Icons.trending_up_outlined, Icons.trending_up_rounded, l10n.navGrow),
      (
        Icons.account_balance_wallet_outlined,
        Icons.account_balance_wallet_rounded,
        l10n.navEarnings,
      ),
    ];

    final currentLocation = GoRouterState.of(context).uri.path;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: isDesktop
          ? null
          : AppBar(
              title: Row(
                children: [
                  const Icon(
                    Icons.storefront_rounded,
                    color: AppColors.primaryTeal,
                    size: 26,
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(l10n.appName, overflow: TextOverflow.ellipsis),
                  ),
                ],
              ),
              actions: [
                IconButton(
                  tooltip: l10n.navProfile,
                  onPressed: () => context.push('/profile'),
                  icon: const Icon(Icons.badge_outlined),
                ),
                IconButton(
                  tooltip: l10n.navHelp,
                  onPressed: () => context.push('/help'),
                  icon: const Icon(Icons.help_outline_rounded),
                ),
                IconButton(
                  tooltip: l10n.navSettings,
                  onPressed: () => context.push('/settings'),
                  icon: const Icon(Icons.settings_outlined),
                ),
                const SizedBox(width: 4),
              ],
            ),
      bottomNavigationBar: (!isDesktop && !isTablet)
          ? NavigationBar(
              selectedIndex: navigationShell.currentIndex,
              onDestinationSelected: _onSelectBranch,
              destinations: [
                for (final d in destinations)
                  NavigationDestination(
                    icon: Icon(d.$1),
                    selectedIcon: Icon(d.$2),
                    label: d.$3,
                  ),
              ],
            )
          : null,
      body: SafeArea(
        child: Row(
          children: [
            if (isDesktop)
              _DesktopSidebar(
                selectedIndex: navigationShell.currentIndex,
                destinations: destinations,
                onSelectBranch: _onSelectBranch,
                currentLocation: currentLocation,
              )
            else if (isTablet)
              NavigationRail(
                selectedIndex: navigationShell.currentIndex,
                onDestinationSelected: _onSelectBranch,
                labelType: NavigationRailLabelType.all,
                destinations: [
                  for (final d in destinations)
                    NavigationRailDestination(
                      icon: Icon(d.$1),
                      selectedIcon: Icon(d.$2),
                      label: Text(d.$3),
                    ),
                ],
              ),
            if (isDesktop || isTablet)
              const VerticalDivider(width: 1, thickness: 1),
            Expanded(
              child: Column(
                children: [
                  if (!isOnline)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                      child: Phase1NoticeBanner(
                        message: l10n.offlineBannerText,
                        icon: Icons.wifi_off_rounded,
                        backgroundColor: AppColors.warningLight,
                        foregroundColor: AppColors.warningDark,
                        borderColor: AppColors.warning,
                      ),
                    ),
                  Expanded(child: navigationShell),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DesktopSidebar extends StatelessWidget {
  const _DesktopSidebar({
    required this.selectedIndex,
    required this.destinations,
    required this.onSelectBranch,
    required this.currentLocation,
  });

  final int selectedIndex;
  final List<(IconData, IconData, String)> destinations;
  final ValueChanged<int> onSelectBranch;
  final String currentLocation;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: 248,
      color: AppColors.surface,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.lg,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.darkTeal,
              borderRadius: AppRadii.buttonRadius,
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.storefront_rounded,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.appName,
                        style: textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        l10n.appTagline,
                        style: textTheme.labelMedium?.copyWith(
                          color: AppColors.lightTeal,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          for (int i = 0; i < destinations.length; i++) ...[
            _SidebarItem(
              icon: selectedIndex == i
                  ? destinations[i].$2
                  : destinations[i].$1,
              label: destinations[i].$3,
              selected: selectedIndex == i,
              onTap: () => onSelectBranch(i),
            ),
            const SizedBox(height: 4),
          ],
          const Spacer(),
          const Divider(),
          const SizedBox(height: AppSpacing.sm),
          _SidebarItem(
            icon: Icons.badge_outlined,
            label: l10n.navProfile,
            selected: currentLocation == '/profile',
            onTap: () => context.push('/profile'),
          ),
          _SidebarItem(
            icon: Icons.settings_outlined,
            label: l10n.navSettings,
            selected: currentLocation == '/settings',
            onTap: () => context.push('/settings'),
          ),
          _SidebarItem(
            icon: Icons.help_outline_rounded,
            label: l10n.navHelp,
            selected: currentLocation == '/help',
            onTap: () => context.push('/help'),
          ),
        ],
      ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  const _SidebarItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadii.buttonRadius,
        child: Container(
          constraints: const BoxConstraints(minHeight: 48),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: selected ? AppColors.lightTeal : Colors.transparent,
            borderRadius: AppRadii.buttonRadius,
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: selected ? AppColors.darkTeal : AppColors.secondaryText,
                size: 22,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontSize: 15.5,
                    color: selected
                        ? AppColors.darkTeal
                        : AppColors.primaryText,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
