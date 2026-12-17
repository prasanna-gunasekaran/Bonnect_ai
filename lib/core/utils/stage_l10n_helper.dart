import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import '../models/business_stage.dart';

abstract final class StageL10nHelper {
  static IconData iconForStage(int stageNumber) {
    switch (stageNumber) {
      case 1:
        return Icons.lightbulb_outline_rounded;
      case 2:
        return Icons.auto_fix_high_rounded;
      case 3:
        return Icons.groups_outlined;
      case 4:
        return Icons.assignment_outlined;
      case 5:
        return Icons.calculate_outlined;
      case 6:
        return Icons.verified_user_outlined;
      case 7:
        return Icons.savings_outlined;
      case 8:
        return Icons.inventory_2_outlined;
      case 9:
        return Icons.rocket_launch_outlined;
      case 10:
      default:
        return Icons.trending_up_rounded;
    }
  }

  static String titleForStage(AppLocalizations l10n, int stageNumber) {
    switch (stageNumber) {
      case 1:
        return l10n.stage1Title;
      case 2:
        return l10n.stage2Title;
      case 3:
        return l10n.stage3Title;
      case 4:
        return l10n.stage4Title;
      case 5:
        return l10n.stage5Title;
      case 6:
        return l10n.stage6Title;
      case 7:
        return l10n.stage7Title;
      case 8:
        return l10n.stage8Title;
      case 9:
        return l10n.stage9Title;
      case 10:
      default:
        return l10n.stage10Title;
    }
  }

  static String summaryForStage(AppLocalizations l10n, int stageNumber) {
    switch (stageNumber) {
      case 1:
        return l10n.stage1Summary;
      case 2:
        return l10n.stage2Summary;
      case 3:
        return l10n.stage3Summary;
      case 4:
        return l10n.stage4Summary;
      case 5:
        return l10n.stage5Summary;
      case 6:
        return l10n.stage6Summary;
      case 7:
        return l10n.stage7Summary;
      case 8:
        return l10n.stage8Summary;
      case 9:
        return l10n.stage9Summary;
      case 10:
      default:
        return l10n.stage10Summary;
    }
  }

  static String statusLabel(AppLocalizations l10n, StageStatus status) {
    switch (status) {
      case StageStatus.notStarted:
        return l10n.stageStatusNotStarted;
      case StageStatus.inProgress:
        return l10n.stageStatusInProgress;
      case StageStatus.completed:
        return l10n.stageStatusCompleted;
    }
  }
}
