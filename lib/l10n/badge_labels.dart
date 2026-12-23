import 'package:intl/intl.dart';

import '../models/badge_item.dart';
import 'generated/app_localizations.dart';

extension LocalizedBadgeLabels on BadgeItem {
  String titleFor(AppLocalizations l) => switch (id) {
        'count_01' => l.badgeTitleCount01,
        'count_02' => l.badgeTitleCount02,
        'count_03' => l.badgeTitleCount03,
        'count_04' => l.badgeTitleCount04,
        'count_05' => l.badgeTitleCount05,
        'count_06' => l.badgeTitleCount06,
        'count_07' => l.badgeTitleCount07,
        'count_08' => l.badgeTitleCount08,
        'count_09' => l.badgeTitleCount09,
        'spend_01' => l.badgeTitleSpend01,
        'spend_02' => l.badgeTitleSpend02,
        'spend_03' => l.badgeTitleSpend03,
        'spend_04' => l.badgeTitleSpend04,
        'spend_05' => l.badgeTitleSpend05,
        'spend_06' => l.badgeTitleSpend06,
        'spend_07' => l.badgeTitleSpend07,
        'spend_08' => l.badgeTitleSpend08,
        'spend_09' => l.badgeTitleSpend09,
        'org_01' => l.badgeTitleOrg01,
        'org_02' => l.badgeTitleOrg02,
        'org_03' => l.badgeTitleOrg03,
        'org_04' => l.badgeTitleOrg04,
        'org_05' => l.badgeTitleOrg05,
        'org_06' => l.badgeTitleOrg06,
        'org_07' => l.badgeTitleOrg07,
        'org_08' => l.badgeTitleOrg08,
        'org_09' => l.badgeTitleOrg09,
        _ => title,
      };

  String descriptionFor(AppLocalizations l) {
    if (l.localeName == 'ko') return description;
    const counts = [1, 5, 10, 30, 50, 100, 200, 500, 1000];
    const spending = [
      10000,
      50000,
      100000,
      300000,
      500000,
      1000000,
      3000000,
      5000000,
      10000000
    ];
    if (level >= 1 && level <= counts.length) {
      if (category == BadgeCategory.collectionCount) {
        return l.badgeRegisterGoods(counts[level - 1]);
      }
      if (category == BadgeCategory.spending) {
        final amount = NumberFormat.currency(
            locale: l.localeName, name: 'KRW', symbol: '₩', decimalDigits: 0);
        return l.badgeSpendAmount(amount.format(spending[level - 1]));
      }
    }
    return switch (id) {
      'org_01' => l.badgeDescriptionOrg01,
      'org_02' => l.badgeDescriptionOrg02,
      'org_03' => l.badgeDescriptionOrg03,
      'org_04' => l.badgeDescriptionOrg04,
      'org_05' => l.badgeDescriptionOrg05,
      'org_06' => l.badgeDescriptionOrg06,
      'org_07' => l.badgeDescriptionOrg07,
      'org_08' => l.badgeDescriptionOrg08,
      'org_09' => l.badgeDescriptionOrg09,
      _ => description,
    };
  }
}
