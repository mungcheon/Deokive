import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../l10n/generated/app_localizations.dart';

class CloudAccountTag extends StatefulWidget {
  const CloudAccountTag({
    super.key,
    required this.client,
    required this.userId,
    this.onChanged,
  });

  final SupabaseClient client;
  final String userId;
  final ValueChanged<String>? onChanged;

  @override
  State<CloudAccountTag> createState() => _CloudAccountTagState();
}

class _CloudAccountTagState extends State<CloudAccountTag> {
  late Future<String?> _tag = _load();
  bool _saving = false;

  Future<String?> _load() async {
    final row = await widget.client
        .from('account_profiles')
        .select('tag')
        .eq('user_id', widget.userId)
        .maybeSingle();
    return row?['tag'] as String?;
  }

  Future<void> _edit(String tag) async {
    final strings = AppLocalizations.of(context);
    final form = GlobalKey<FormState>();
    String? candidate;
    final next = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(strings.editAccountTag),
        content: Form(
          key: form,
          child: TextFormField(
            autofocus: true,
            autocorrect: false,
            initialValue: tag,
            decoration:
                InputDecoration(prefixText: '@', labelText: strings.tag),
            validator: (input) {
              final value = (input ?? '')
                  .trim()
                  .toLowerCase()
                  .replaceFirst(RegExp(r'^@'), '');
              if (!RegExp(r'^[a-z0-9_]{2,20}$').hasMatch(value) ||
                  value == 'admin' ||
                  RegExp(r'^deokive[0-9]+$').hasMatch(value)) {
                return strings.invalidAccountTag;
              }
              candidate = value;
              return null;
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(strings.cancel),
          ),
          FilledButton(
            onPressed: () {
              if (form.currentState!.validate()) {
                Navigator.pop(dialogContext, candidate);
              }
            },
            child: Text(strings.save),
          ),
        ],
      ),
    );
    if (next == null ||
        next == tag ||
        !mounted ||
        widget.client.auth.currentUser?.id != widget.userId) {
      return;
    }

    setState(() => _saving = true);
    try {
      final saved = await widget.client.rpc<String>(
        'update_account_tag',
        params: {'p_tag': next},
      );
      if (mounted && widget.client.auth.currentUser?.id == widget.userId) {
        setState(() => _tag = Future.value(saved));
        widget.onChanged?.call(saved);
      }
    } on PostgrestException catch (error) {
      if (!mounted) return;
      final message = switch (error.code) {
        'PT409' => strings.accountTagTaken,
        '22023' => strings.invalidAccountTag,
        _ => strings.accountTagUnavailable,
      };
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
    } on Exception {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(strings.accountTagUnavailable)),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return FutureBuilder<String?>(
      future: _tag,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting || _saving) {
          return const LinearProgressIndicator();
        }
        final tag = snapshot.data;
        return ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(tag == null ? strings.accountTagUnavailable : '@$tag'),
          trailing: IconButton(
            tooltip: tag == null ? strings.retry : strings.editAccountTag,
            onPressed: tag == null
                ? () => setState(() => _tag = _load())
                : () => _edit(tag),
            icon: Icon(tag == null ? Icons.refresh : Icons.edit_outlined),
          ),
        );
      },
    );
  }
}
