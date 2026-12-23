import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';

/// Allows a long press to move a card within its own collection.
class ManualSortTile extends StatefulWidget {
  final String scope;
  final String itemId;
  final void Function(String fromId, String toId) onMove;
  final Widget child;

  const ManualSortTile({
    super.key,
    required this.scope,
    required this.itemId,
    required this.onMove,
    required this.child,
  });

  @override
  State<ManualSortTile> createState() => _ManualSortTileState();
}

typedef _SortDrag = ({String scope, String id});

class _ManualSortTileState extends State<ManualSortTile>
    with AutomaticKeepAliveClientMixin {
  EdgeDraggingAutoScroller? _autoScroller;
  bool _dragging = false;

  @override
  bool get wantKeepAlive => _dragging;

  void _startDrag() {
    _dragging = true;
    updateKeepAlive();
    var scrollable = Scrollable.maybeOf(context);
    while (scrollable != null &&
        scrollable.position.maxScrollExtent <=
            scrollable.position.minScrollExtent) {
      scrollable = Scrollable.maybeOf(scrollable.context);
    }
    if (scrollable != null) {
      _autoScroller = EdgeDraggingAutoScroller(scrollable, velocityScalar: 12);
    }
  }

  void _stopDrag() {
    _autoScroller?.stopAutoScroll();
    _autoScroller = null;
    if (!mounted) return;
    _dragging = false;
    updateKeepAlive();
  }

  @override
  void dispose() {
    _autoScroller?.stopAutoScroll();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final colors = Theme.of(context).colorScheme;
    return LayoutBuilder(
      builder: (context, constraints) => DragTarget<_SortDrag>(
        onWillAcceptWithDetails: (details) =>
            details.data.scope == widget.scope &&
            details.data.id != widget.itemId,
        onAcceptWithDetails: (details) =>
            widget.onMove(details.data.id, widget.itemId),
        builder: (context, candidates, rejected) => Container(
          foregroundDecoration: candidates.isEmpty
              ? null
              : BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: colors.primary, width: 3),
                ),
          child: LongPressDraggable<_SortDrag>(
            data: (scope: widget.scope, id: widget.itemId),
            maxSimultaneousDrags: 1,
            onDragStarted: _startDrag,
            onDragUpdate: (details) =>
                _autoScroller?.startAutoScrollIfNecessary(
              Rect.fromCenter(
                  center: details.globalPosition, width: 24, height: 50),
            ),
            onDragEnd: (_) => _stopDrag(),
            feedback: Material(
              color: colors.surface,
              borderRadius: BorderRadius.circular(18),
              elevation: 8,
              child: SizedBox(
                width: constraints.maxWidth,
                height:
                    constraints.hasBoundedHeight ? constraints.maxHeight : null,
                child: widget.child,
              ),
            ),
            childWhenDragging: Opacity(opacity: 0.30, child: widget.child),
            child: widget.child,
          ),
        ),
      ),
    );
  }
}

class ManualSortHint extends StatelessWidget {
  const ManualSortHint({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(Icons.drag_indicator_rounded,
              size: 17, color: theme.colorScheme.primary),
          const SizedBox(width: 6),
          Expanded(
              child: Text(
            context.l10n.collectionManualHint,
            style: theme.textTheme.bodySmall
                ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          )),
        ],
      ),
    );
  }
}
