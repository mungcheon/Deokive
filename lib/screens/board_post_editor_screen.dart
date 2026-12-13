import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../data/board_posts.dart';
import '../l10n/app_strings.dart';
import '../state/app_state.dart';
import '../widgets/deokive_header_title.dart';

class BoardPostEditorScreen extends StatefulWidget {
  const BoardPostEditorScreen({super.key, this.existing});

  final BoardPost? existing;

  @override
  State<BoardPostEditorScreen> createState() => _BoardPostEditorScreenState();
}

class _BoardPostEditorScreenState extends State<BoardPostEditorScreen> {
  late final _title = TextEditingController(text: widget.existing?.title);
  late final _content = TextEditingController(text: widget.existing?.content);
  late Uint8List? _image = widget.existing?.imageBytes;
  bool _saving = false;

  @override
  void dispose() {
    _title.dispose();
    _content.dispose();
    super.dispose();
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _pickImage() async {
    final l = AppStrings.translations(context);
    try {
      final photo = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: 1600,
        imageQuality: 82,
      );
      if (photo == null || !mounted) return;
      if (await photo.length() > 2000000) {
        if (mounted) _showError(l.informationImageTooLarge);
        return;
      }
      final bytes = await photo.readAsBytes();
      if (mounted) setState(() => _image = bytes);
    } on Exception {
      if (mounted) _showError(l.informationImageError);
    }
  }

  Future<void> _publish() async {
    final app = context.read<AppState>();
    final l = AppStrings.translations(context);
    if (!app.canPublishNotice || _saving) return;
    final title = _title.text.trim();
    final content = _content.text.trim();
    if (title.isEmpty || content.isEmpty) {
      _showError(l.informationNoticeRequired);
      return;
    }
    final now = DateTime.now();
    final existing = widget.existing;
    final notice = BoardPost(
      id: existing?.id ?? 'notice_${now.microsecondsSinceEpoch}',
      tag: BoardPostTag.notice,
      title: title,
      summary: content.split('\n').first,
      content: content,
      date: existing?.date ?? now,
      updatedAt: now,
      author: existing?.author ?? app.currentDisplayName,
      imageBytes: _image,
    );
    setState(() => _saving = true);
    try {
      await app.publishNotice(notice, editing: existing != null);
      if (mounted) Navigator.of(context).pop();
    } on Exception {
      if (mounted) _showError(l.informationPublishError);
    } on StateError {
      if (mounted) _showError(l.informationPublishError);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppStrings.translations(context);
    final canPublish = context.watch<AppState>().canPublishNotice;
    return Scaffold(
      appBar: deokiveAppBar(
        screenTitle: widget.existing == null
            ? l.informationWriteNotice
            : l.informationEditNotice,
        actions: [
          TextButton(
            onPressed: canPublish && !_saving ? _publish : null,
            child: Text(l.informationPublish),
          ),
        ],
      ),
      body: canPublish
          ? ListView(
              padding: const EdgeInsets.all(16),
              children: [
                TextField(
                    controller: _title,
                    decoration:
                        InputDecoration(labelText: l.informationNoticeTitle)),
                const SizedBox(height: 12),
                TextField(
                  controller: _content,
                  minLines: 5,
                  maxLines: 12,
                  decoration: InputDecoration(
                      labelText: l.informationNoticeBody,
                      alignLabelWithHint: true),
                ),
                Wrap(
                  spacing: 8,
                  children: [
                    TextButton.icon(
                      onPressed: _saving ? null : _pickImage,
                      icon: const Icon(Icons.add_photo_alternate_outlined),
                      label: Text(l.informationAttachPhoto),
                    ),
                    if (_image != null)
                      TextButton(
                        onPressed: _saving
                            ? null
                            : () => setState(() => _image = null),
                        child: Text(l.deleteAction),
                      ),
                  ],
                ),
                if (_image != null)
                  Image.memory(_image!, height: 150, fit: BoxFit.contain),
                if (_saving) const LinearProgressIndicator(),
              ],
            )
          : Center(child: Text(l.informationPublishError)),
    );
  }
}
