import 'package:flutter/material.dart';
import '../../app/theme/app_tokens.dart';
import '../../l10n/app_localizations.dart';

/// Responsive centered page wrapper preventing overly wide lines on desktop.
class ResponsivePageContainer extends StatelessWidget {
  const ResponsivePageContainer({
    super.key,
    required this.child,
    this.maxWidth = AppSpacing.maxContentWidth,
    this.padding,
  });

  final Widget child;
  final double maxWidth;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final horizontal = width >= 768 ? AppSpacing.lg : AppSpacing.md;
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding:
              padding ??
              EdgeInsets.symmetric(
                horizontal: horizontal,
                vertical: AppSpacing.md,
              ),
          child: child,
        ),
      ),
    );
  }
}

/// Consistent rounded card with subtle border and zero heavy shadow.
class AppSectionCard extends StatelessWidget {
  const AppSectionCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.md),
    this.backgroundColor = AppColors.surface,
    this.borderColor = AppColors.border,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color backgroundColor;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: AppRadii.cardRadius,
        border: Border.all(color: borderColor, width: 1),
      ),
      padding: padding,
      child: child,
    );
  }
}

/// Accessible notice banner communicating via icon + text (never colour alone).
class Phase1NoticeBanner extends StatelessWidget {
  const Phase1NoticeBanner({
    super.key,
    required this.message,
    this.icon = Icons.info_outline_rounded,
    this.backgroundColor = AppColors.lightTeal,
    this.foregroundColor = AppColors.darkTeal,
    this.borderColor = AppColors.primaryTeal,
  });

  final String message;
  final IconData icon;
  final Color backgroundColor;
  final Color foregroundColor;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: 12,
        ),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: AppRadii.buttonRadius,
          border: Border.all(color: borderColor.withValues(alpha: 0.45)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: foregroundColor, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: foregroundColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Prominent Microphone and Read-Aloud controls for Guided Mode & AI Assistant.
/// Clearly communicates Phase 1 unavailability without simulating voice features.
class VoiceControlsRow extends StatelessWidget {
  const VoiceControlsRow({super.key, this.compact = false});

  final bool compact;

  void _showUnavailableMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.info_outline, color: Colors.white, size: 20),
              const SizedBox(width: 10),
              Expanded(child: Text(message)),
            ],
          ),
          duration: const Duration(seconds: 4),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (compact) {
      return Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          Semantics(
            button: true,
            label: l10n.micLabel,
            child: OutlinedButton.icon(
              onPressed: () =>
                  _showUnavailableMessage(context, l10n.voiceUnavailable),
              icon: const Icon(Icons.mic_off_outlined, size: 20),
              label: Text(l10n.micLabel),
            ),
          ),
          Semantics(
            button: true,
            label: l10n.readAloudLabel,
            child: OutlinedButton.icon(
              onPressed: () =>
                  _showUnavailableMessage(context, l10n.readAloudUnavailable),
              icon: const Icon(Icons.volume_off_outlined, size: 20),
              label: Text(l10n.readAloudLabel),
            ),
          ),
        ],
      );
    }

    return Wrap(
      spacing: 12,
      runSpacing: 10,
      children: [
        Semantics(
          button: true,
          label: l10n.micLabel,
          child: OutlinedButton.icon(
            onPressed: () =>
                _showUnavailableMessage(context, l10n.voiceUnavailable),
            icon: const Icon(Icons.mic_off_outlined),
            label: Text(l10n.micLabel),
          ),
        ),
        Semantics(
          button: true,
          label: l10n.readAloudLabel,
          child: OutlinedButton.icon(
            onPressed: () =>
                _showUnavailableMessage(context, l10n.readAloudUnavailable),
            icon: const Icon(Icons.volume_off_outlined),
            label: Text(l10n.readAloudLabel),
          ),
        ),
      ],
    );
  }
}

/// Friendly empty state widget.
class EmptyStateView extends StatelessWidget {
  const EmptyStateView({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.action,
  });

  final IconData icon;
  final String title;
  final String body;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return AppSectionCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xl,
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: const BoxDecoration(
                color: AppColors.lightTeal,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 32, color: AppColors.darkTeal),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              title,
              textAlign: TextAlign.center,
              style: textTheme.titleLarge,
            ),
            const SizedBox(height: AppSpacing.sm),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Text(
                body,
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium,
              ),
            ),
            if (action != null) ...[
              const SizedBox(height: AppSpacing.lg),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}

/// Accessible confirmation dialog before destructive actions.
Future<bool> showConfirmDeleteDialog({
  required BuildContext context,
  required String title,
  required String body,
  required String confirmLabel,
}) async {
  final l10n = AppLocalizations.of(context);
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: Text(body),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: Text(l10n.cancelBtn),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.error,
            foregroundColor: Colors.white,
          ),
          onPressed: () => Navigator.of(ctx).pop(true),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );
  return result ?? false;
}
