import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../l10n/app_strings.dart';
import '../models/goods_item.dart';
import '../state/app_state.dart';
import '../theme/deokive_palette.dart';
import '../widgets/deokive_header_title.dart';
import 'goods_detail_screen.dart';

Iterable<GoodsItem> folderPurchases(AppState app, String? folderId) {
  final folderIds = {if (folderId != null) folderId};
  if (folderId != null) {
    var changed = true;
    while (changed) {
      changed = false;
      for (final folder in app.folders) {
        if (folderIds.contains(folder.parentId) && folderIds.add(folder.id)) {
          changed = true;
        }
      }
    }
  }
  return app.showcaseGoods.where((item) =>
      (folderId == null || folderIds.contains(item.folderId)) &&
      item.paidPrice != null &&
      item.paidPrice! >= 0 &&
      item.quantity > 0);
}

String folderPurchaseTotal(AppState app, Iterable<GoodsItem> purchases) =>
    app.formatInDisplayCurrency(purchases.fold<int>(0, (total, item) {
      final price = app.convertCurrency(
        item.paidPrice!,
        app.currencyFromCode(item.priceCurrencyCode),
        app.displayCurrency,
      );
      return total + price * item.quantity;
    }));

class LedgerScreen extends StatefulWidget {
  const LedgerScreen({super.key, this.folderId});

  final String? folderId;

  @override
  State<LedgerScreen> createState() => _LedgerScreenState();
}

class _LedgerScreenState extends State<LedgerScreen> {
  DateTime? _selectedMonth;

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final l = AppStrings.translations(context);
    final dates = MaterialLocalizations.of(context);
    final theme = Theme.of(context);
    final palette = theme.extension<DeokivePalette>();
    final primary = palette?.primary ?? theme.colorScheme.primary;
    final surface = palette?.softSurface ?? theme.colorScheme.surfaceContainer;
    final purchases = folderPurchases(app, widget.folderId).toList();
    final dated = purchases.where((item) => item.purchaseDate != null).toList()
      ..sort((a, b) => b.purchaseDate!.compareTo(a.purchaseDate!));
    final latest = dated.firstOrNull?.purchaseDate ?? DateTime.now();
    final month = _selectedMonth ?? DateTime(latest.year, latest.month);
    final days = <DateTime, List<GoodsItem>>{};
    for (final item in dated) {
      final day = DateUtils.dateOnly(item.purchaseDate!);
      if (day.year == month.year && day.month == month.month) {
        (days[day] ??= []).add(item);
      }
    }
    final undated = purchases.where((item) => item.purchaseDate == null);
    final folder =
        app.folders.where((folder) => folder.id == widget.folderId).firstOrNull;

    Widget historyRow(GoodsItem item) {
      final currency = app.currencyFromCode(item.priceCurrencyCode);
      final number = NumberFormat.decimalPattern(
          Localizations.localeOf(context).toString());
      return ListTile(
        leading: CircleAvatar(
          backgroundColor: primary.withValues(alpha: .14),
          foregroundColor: theme.colorScheme.onSurface,
          child: const Icon(Icons.shopping_bag_outlined, size: 20),
        ),
        title: Text(item.name),
        trailing: Text(
            '${currency.symbol}${number.format(item.paidPrice! * item.quantity)}',
            style: theme.textTheme.bodyMedium
                ?.copyWith(fontWeight: FontWeight.w700)),
        onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(
          builder: (_) => GoodsDetailScreen(item: item),
        )),
      );
    }

    Widget dayCard(String title, Iterable<GoodsItem> items) => Card(
          clipBehavior: Clip.antiAlias,
          margin: const EdgeInsets.only(bottom: 10),
          child: Column(
            children: [
              ListTile(
                tileColor: surface,
                title: Text(title,
                    style: theme.textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w800)),
                trailing: Text(folderPurchaseTotal(app, items),
                    style: theme.textTheme.bodyMedium
                        ?.copyWith(fontWeight: FontWeight.w800)),
              ),
              for (final item in items) ...[
                const Divider(height: 1, indent: 14, endIndent: 14),
                historyRow(item),
              ],
            ],
          ),
        );

    return Scaffold(
      appBar: deokiveAppBar(screenTitle: folder?.name ?? l.ledgerTab),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          if (folder != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text(folder.name,
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w800)),
            ),
          Card(
            margin: const EdgeInsets.only(bottom: 12),
            clipBehavior: Clip.antiAlias,
            child: Column(children: [
              Row(
                children: [
                  IconButton(
                    tooltip: dates.previousMonthTooltip,
                    icon: const Icon(Icons.chevron_left),
                    onPressed: () => setState(() =>
                        _selectedMonth = DateTime(month.year, month.month - 1)),
                  ),
                  Expanded(
                    child: Text(dates.formatMonthYear(month),
                        textAlign: TextAlign.center,
                        style: theme.textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w800)),
                  ),
                  IconButton(
                    tooltip: dates.nextMonthTooltip,
                    icon: const Icon(Icons.chevron_right),
                    onPressed: () => setState(() =>
                        _selectedMonth = DateTime(month.year, month.month + 1)),
                  ),
                ],
              ),
              ListTile(
                tileColor: surface,
                title: Text(l.folderPurchaseCost),
                trailing: Text(
                    folderPurchaseTotal(
                        app, days.values.expand((items) => items)),
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w900)),
              ),
            ]),
          ),
          if (days.isEmpty)
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(l.folderPurchaseEmpty, textAlign: TextAlign.center),
            ),
          for (final entry in days.entries)
            dayCard(dates.formatFullDate(entry.key), entry.value),
          if (undated.isNotEmpty) dayCard(l.folderPurchaseUndated, undated),
        ],
      ),
    );
  }
}
