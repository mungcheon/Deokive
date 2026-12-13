import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import '../l10n/app_strings.dart';
import '../models/goods_item.dart';
import '../models/ledger_expense.dart';
import '../state/app_state.dart';
import 'goods_detail_screen.dart';

class LedgerScreen extends StatefulWidget {
  const LedgerScreen({super.key});

  @override
  State<LedgerScreen> createState() => _LedgerScreenState();
}

class _LedgerScreenState extends State<LedgerScreen> {
  DateTime _month = DateTime.now();

  void _changeMonth(int difference) {
    setState(() => _month = DateTime(_month.year, _month.month + difference));
  }

  Future<void> _editExpense(AppState state, [LedgerExpense? expense]) async {
    final now = DateTime.now();
    final monthIsCurrent = _month.year == now.year && _month.month == now.month;
    final entry = await showDialog<LedgerExpense>(
      context: context,
      builder: (context) => _ExpenseEditor(
        date: expense?.date ??
            (monthIsCurrent ? now : DateTime(_month.year, _month.month)),
        currency: expense == null
            ? state.displayCurrency
            : state.currencyFromCode(expense.currencyCode),
        expense: expense,
      ),
    );
    if (!mounted || entry == null) return;
    await state.saveLedgerExpense(entry);
    if (!mounted) return;
    setState(() => _month = DateTime(entry.date.year, entry.date.month));
  }

  Future<void> _deleteExpense(AppState state, LedgerExpense expense) async {
    final l = AppStrings.translations(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l.ledgerDeletePrompt),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l.deleteAction),
          ),
        ],
      ),
    );
    if (mounted && confirmed == true) {
      await state.deleteLedgerExpense(expense.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final l = AppStrings.translations(context);
    final dates = MaterialLocalizations.of(context);
    final wishlistFolders = state.folders
        .where((folder) => folder.isSystemWishlist)
        .map((folder) => folder.id)
        .toSet();
    final goods = state.goodsItems.where((item) =>
        !item.isWishlistItem &&
        !wishlistFolders.contains(item.folderId) &&
        item.paidPrice != null &&
        item.paidPrice! >= 0 &&
        item.quantity > 0);
    final allEntries = [
      for (final item in goods) _LedgerEntry.goods(item),
      for (final expense in state.ledgerExpenses) _LedgerEntry.manual(expense),
    ];
    final monthly = allEntries.where((entry) {
      final date = entry.date;
      return date != null &&
          date.year == _month.year &&
          date.month == _month.month;
    }).toList()
      ..sort((a, b) => b.date!.compareTo(a.date!));
    final undated = allEntries.where((entry) => entry.date == null).toList();
    final totals = <String, int>{};
    for (final entry in monthly) {
      totals.update(
        entry.currencyCode,
        (current) => current + entry.amountMinor,
        ifAbsent: () => entry.amountMinor,
      );
    }
    final currencies = totals.keys.toList()..sort();
    final theme = Theme.of(context);

    Widget row(_LedgerEntry entry) {
      final manual = entry.expense;
      final item = entry.item;
      return Card(
        child: ListTile(
          leading: Icon(manual == null
              ? Icons.shopping_bag_outlined
              : Icons.receipt_long_outlined),
          title: Text(entry.title),
          subtitle: Text([
            if (entry.date case final date?) dates.formatCompactDate(date),
            manual == null ? l.ledgerGoods : l.ledgerManual,
          ].join(' · ')),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(_formatAmount(
                  context, entry.amountMinor, entry.currencyCode)),
              if (manual != null)
                PopupMenuButton<bool>(
                  itemBuilder: (context) => [
                    PopupMenuItem(value: false, child: Text(l.ledgerEdit)),
                    PopupMenuItem(value: true, child: Text(l.deleteAction)),
                  ],
                  onSelected: (delete) => delete
                      ? _deleteExpense(state, manual)
                      : _editExpense(state, manual),
                ),
            ],
          ),
          onTap: item == null
              ? () => _editExpense(state, manual)
              : () => Navigator.of(context).push(MaterialPageRoute<void>(
                    builder: (context) => GoodsDetailScreen(item: item),
                  )),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l.ledgerTab)),
      floatingActionButton: FloatingActionButton(
        heroTag: 'ledger-add-expense',
        tooltip: l.ledgerAdd,
        onPressed: () => _editExpense(state),
        child: const Icon(Icons.add_rounded),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(12, 4, 12, 86),
        children: [
          Row(
            children: [
              IconButton(
                tooltip: dates.previousMonthTooltip,
                onPressed: () => _changeMonth(-1),
                icon: const Icon(Icons.chevron_left),
              ),
              Expanded(
                child: Text(dates.formatMonthYear(_month),
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleMedium),
              ),
              IconButton(
                tooltip: dates.nextMonthTooltip,
                onPressed: () => _changeMonth(1),
                icon: const Icon(Icons.chevron_right),
              ),
            ],
          ),
          Card(
            color: theme.colorScheme.secondaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l.ledgerMonthlyTotal, style: theme.textTheme.labelLarge),
                  const SizedBox(height: 8),
                  if (currencies.isEmpty)
                    Text(l.ledgerEmpty)
                  else
                    Wrap(
                      spacing: 20,
                      runSpacing: 8,
                      children: [
                        for (final currency in currencies)
                          Text(
                              _formatAmount(
                                  context, totals[currency]!, currency),
                              style: theme.textTheme.titleLarge),
                      ],
                    ),
                ],
              ),
            ),
          ),
          ...monthly.map(row),
          if (undated.isNotEmpty) ...[
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(l.ledgerUndated, style: theme.textTheme.titleMedium),
            ),
            ...undated.map(row),
          ],
        ],
      ),
    );
  }
}

String _formatAmount(BuildContext context, int amount, String code) {
  final scale = LedgerExpense.currencyScale(code);
  final formatter = NumberFormat.decimalPatternDigits(
    locale: Localizations.localeOf(context).toString(),
    decimalDigits: scale == 1 ? 0 : 2,
  );
  return '$code ${formatter.format(amount / scale)}';
}

class _LedgerEntry {
  final GoodsItem? item;
  final LedgerExpense? expense;

  const _LedgerEntry.goods(GoodsItem this.item) : expense = null;
  const _LedgerEntry.manual(LedgerExpense this.expense) : item = null;

  String get title => expense?.title ?? item!.name;
  DateTime? get date => expense?.date ?? item?.purchaseDate;
  String get currencyCode => expense?.currencyCode ?? item!.priceCurrencyCode;
  int get amountMinor =>
      expense?.amountMinor ??
      item!.paidPrice! *
          item!.quantity *
          LedgerExpense.currencyScale(currencyCode);
}

class _ExpenseEditor extends StatefulWidget {
  const _ExpenseEditor(
      {required this.date, required this.currency, this.expense});

  final DateTime date;
  final Currency currency;
  final LedgerExpense? expense;

  @override
  State<_ExpenseEditor> createState() => _ExpenseEditorState();
}

class _ExpenseEditorState extends State<_ExpenseEditor> {
  final _form = GlobalKey<FormState>();
  late DateTime _date = widget.date;
  late Currency _currency = widget.currency;
  String _title = '';
  int? _amount;

  Future<void> _pickDate() async {
    final first = DateTime(1900);
    final today = DateTime.now();
    final last = DateTime(today.year + 10, 12, 31);
    final next = await showDatePicker(
      context: context,
      initialDate: _date.isBefore(first) || _date.isAfter(last) ? today : _date,
      firstDate: first,
      lastDate: last,
    );
    if (mounted && next != null) setState(() => _date = next);
  }

  void _save() {
    if (!_form.currentState!.validate()) return;
    _form.currentState!.save();
    Navigator.pop(
      context,
      LedgerExpense(
        id: widget.expense?.id ?? const Uuid().v4(),
        title: _title,
        date: _date,
        amountMinor: _amount!,
        currencyCode: _currency.code,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppStrings.translations(context);
    final dates = MaterialLocalizations.of(context);
    return AlertDialog(
      title: Text(widget.expense == null ? l.ledgerAdd : l.ledgerEdit),
      scrollable: true,
      content: SizedBox(
        width: 360,
        child: Form(
          key: _form,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                initialValue: widget.expense?.title,
                maxLength: 80,
                decoration: InputDecoration(labelText: l.ledgerTitle),
                validator: (value) => (value?.trim().isEmpty ?? true)
                    ? l.ledgerTitleRequired
                    : null,
                onSaved: (value) => _title = value!.trim(),
              ),
              DropdownButtonFormField<Currency>(
                initialValue: _currency,
                decoration: InputDecoration(labelText: l.ledgerCurrency),
                items: [
                  for (final currency in Currency.values)
                    DropdownMenuItem(
                        value: currency, child: Text(currency.code)),
                ],
                onChanged: (value) {
                  if (value != null) setState(() => _currency = value);
                },
              ),
              TextFormField(
                initialValue: widget.expense?.inputAmount,
                decoration: InputDecoration(labelText: l.ledgerAmount),
                keyboardType: TextInputType.numberWithOptions(
                  decimal: LedgerExpense.currencyScale(_currency.code) > 1,
                ),
                validator: (value) =>
                    LedgerExpense.parseAmount(value ?? '', _currency.code) ==
                            null
                        ? l.ledgerInvalidAmount
                        : null,
                onSaved: (value) => _amount =
                    LedgerExpense.parseAmount(value ?? '', _currency.code),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _pickDate,
                icon: const Icon(Icons.calendar_today_outlined),
                label:
                    Text('${l.ledgerDate} · ${dates.formatCompactDate(_date)}'),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context), child: Text(l.cancel)),
        FilledButton(onPressed: _save, child: Text(l.save)),
      ],
    );
  }
}
