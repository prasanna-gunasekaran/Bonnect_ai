import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../app/theme/app_tokens.dart';
import '../../core/models/network_recommendation.dart';
import '../../core/providers/app_providers.dart';
import '../../core/widgets/accessible_widgets.dart';
import '../../l10n/app_localizations.dart';

class NetworkScreen extends ConsumerStatefulWidget {
  const NetworkScreen({super.key});

  @override
  ConsumerState<NetworkScreen> createState() => _NetworkScreenState();
}

class _NetworkScreenState extends ConsumerState<NetworkScreen> {
  String _searchQuery = '';
  String _locationFilter = '';
  NetworkCategory? _selectedCategory;
  bool _savedOnly = false;

  String _categoryLabel(AppLocalizations l10n, NetworkCategory cat) {
    switch (cat) {
      case NetworkCategory.suppliers:
        return l10n.catSuppliers;
      case NetworkCategory.mentors:
        return l10n.catMentors;
      case NetworkCategory.investors:
        return l10n.catInvestors;
      case NetworkCategory.manufacturers:
        return l10n.catManufacturers;
      case NetworkCategory.distributors:
        return l10n.catDistributors;
      case NetworkCategory.businessCommunities:
        return l10n.catCommunities;
      case NetworkCategory.governmentSupport:
        return l10n.catGovtSupport;
      case NetworkCategory.incubators:
        return l10n.catIncubators;
      case NetworkCategory.professionalServices:
        return l10n.catProfServices;
      case NetworkCategory.businessEvents:
        return l10n.catEvents;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final prefs = ref.watch(preferencesProvider);
    final items = ref.watch(networkProvider);

    final filtered = items.where((item) {
      if (_savedOnly && !item.isSaved) return false;
      if (_selectedCategory != null && item.category != _selectedCategory) {
        return false;
      }
      if (_locationFilter.trim().isNotEmpty &&
          !item.location.toLowerCase().contains(
            _locationFilter.trim().toLowerCase(),
          )) {
        return false;
      }
      if (_searchQuery.trim().isNotEmpty) {
        final q = _searchQuery.trim().toLowerCase();
        final match =
            item.organisationName.toLowerCase().contains(q) ||
            item.description.toLowerCase().contains(q) ||
            item.location.toLowerCase().contains(q);
        if (!match) return false;
      }
      return true;
    }).toList();

    final savedCount = items.where((e) => e.isSaved).length;

    return SingleChildScrollView(
      child: ResponsivePageContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ModuleHeroHeader(
              icon: Icons.people_rounded,
              title: l10n.networkTitle,
              subtitle: l10n.networkSubtitle,
            ),
            const SizedBox(height: AppSpacing.md),
            Phase1NoticeBanner(message: l10n.networkPhase1Notice),
            const SizedBox(height: AppSpacing.md),

            // Search & Saved Filter
            LayoutBuilder(
              builder: (context, constraints) {
                final searchField = TextField(
                  decoration: InputDecoration(
                    hintText: l10n.networkSearchHint,
                    prefixIcon: const Icon(Icons.search_rounded),
                  ),
                  onChanged: (v) => setState(() => _searchQuery = v),
                );
                final savedChip = FilterChip(
                  label: Text('${l10n.savedConnectionsTitle} ($savedCount)'),
                  selected: _savedOnly,
                  onSelected: (v) => setState(() => _savedOnly = v),
                );
                if (constraints.maxWidth < 500) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      searchField,
                      const SizedBox(height: 8),
                      savedChip,
                    ],
                  );
                }
                return Row(
                  children: [
                    Expanded(child: searchField),
                    const SizedBox(width: 10),
                    savedChip,
                  ],
                );
              },
            ),

            if (!prefs.isGuidedMode) ...[
              const SizedBox(height: AppSpacing.sm),
              TextField(
                decoration: InputDecoration(
                  hintText: l10n.locationFilterHint,
                  prefixIcon: const Icon(Icons.location_on_outlined),
                ),
                onChanged: (v) => setState(() => _locationFilter = v),
              ),
            ],
            const SizedBox(height: AppSpacing.md),

            // Category filter chips
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ChoiceChip(
                    label: Text(l10n.allCategories),
                    selected: _selectedCategory == null,
                    onSelected: (_) => setState(() => _selectedCategory = null),
                  ),
                  const SizedBox(width: 8),
                  for (final cat in NetworkCategory.values) ...[
                    ChoiceChip(
                      label: Text(_categoryLabel(l10n, cat)),
                      selected: _selectedCategory == cat,
                      onSelected: (_) =>
                          setState(() => _selectedCategory = cat),
                    ),
                    const SizedBox(width: 8),
                  ],
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            if (filtered.isEmpty)
              EmptyStateView(
                icon: Icons.people_outline_rounded,
                title: l10n.networkEmptyTitle,
                body: l10n.networkEmptyBody,
                action: OutlinedButton(
                  onPressed: () {
                    setState(() {
                      _searchQuery = '';
                      _locationFilter = '';
                      _selectedCategory = null;
                      _savedOnly = false;
                    });
                  },
                  child: Text(l10n.allCategories),
                ),
              )
            else
              LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth < 900) {
                    return Column(
                      children: [
                        for (final rec in filtered) ...[
                          _NetworkCard(
                            rec: rec,
                            categoryLabel: _categoryLabel(l10n, rec.category),
                            onToggleSave: () => ref
                                .read(networkProvider.notifier)
                                .toggleSave(rec.id),
                          ),
                          const SizedBox(height: AppSpacing.md),
                        ],
                      ],
                    );
                  }
                  return Column(
                    children: [
                      for (int i = 0; i < filtered.length; i += 2) ...[
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: _NetworkCard(
                                rec: filtered[i],
                                categoryLabel: _categoryLabel(
                                  l10n,
                                  filtered[i].category,
                                ),
                                onToggleSave: () => ref
                                    .read(networkProvider.notifier)
                                    .toggleSave(filtered[i].id),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: i + 1 < filtered.length
                                  ? _NetworkCard(
                                      rec: filtered[i + 1],
                                      categoryLabel: _categoryLabel(
                                        l10n,
                                        filtered[i + 1].category,
                                      ),
                                      onToggleSave: () => ref
                                          .read(networkProvider.notifier)
                                          .toggleSave(filtered[i + 1].id),
                                    )
                                  : const SizedBox.shrink(),
                            ),
                          ],
                        ),
                        if (i + 2 < filtered.length)
                          const SizedBox(height: AppSpacing.md),
                      ],
                    ],
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}

class _NetworkCard extends StatelessWidget {
  const _NetworkCard({
    required this.rec,
    required this.categoryLabel,
    required this.onToggleSave,
  });

  final NetworkRecommendation rec;
  final String categoryLabel;
  final VoidCallback onToggleSave;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;

    return AppSectionCard(
      topAccentColor: rec.isSaved ? AppColors.success : AppColors.primaryTeal,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              Chip(
                label: Text(categoryLabel),
                backgroundColor: AppColors.lightTeal,
                labelStyle: textTheme.labelMedium?.copyWith(
                  color: AppColors.darkTeal,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (rec.isDemonstration)
                Chip(
                  label: Text(l10n.demoBadge),
                  backgroundColor: AppColors.warningLight,
                  labelStyle: textTheme.labelMedium?.copyWith(
                    color: AppColors.warningDark,
                    fontWeight: FontWeight.w700,
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(rec.organisationName, style: textTheme.titleLarge),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(
                Icons.location_on_outlined,
                size: 18,
                color: AppColors.secondaryText,
              ),
              const SizedBox(width: 4),
              Expanded(child: Text(rec.location, style: textTheme.bodyMedium)),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(rec.description, style: textTheme.bodyLarge),
          const SizedBox(height: AppSpacing.sm),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: AppRadii.chipRadius,
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${l10n.reasonLabel}: ${rec.reasonForRecommendation}',
                  style: textTheme.bodyMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  '${l10n.contactLabel}: ${rec.contactInfo}',
                  style: textTheme.labelMedium,
                ),
                Text(
                  '${l10n.sourceLabel}: ${rec.websiteOrSource}',
                  style: textTheme.labelMedium,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Align(
            alignment: Alignment.centerRight,
            child: rec.isSaved
                ? FilledButton.icon(
                    onPressed: onToggleSave,
                    icon: const Icon(Icons.bookmark_added_rounded),
                    label: Text(l10n.savedConnection),
                  )
                : OutlinedButton.icon(
                    onPressed: onToggleSave,
                    icon: const Icon(Icons.bookmark_add_outlined),
                    label: Text(l10n.saveConnection),
                  ),
          ),
        ],
      ),
    );
  }
}
