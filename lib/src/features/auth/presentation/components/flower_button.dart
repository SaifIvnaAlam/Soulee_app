import 'package:flutter/material.dart';

class ReactButton extends StatefulWidget {
  final void Function(String reaction) onReact;
  final String? currentReaction;
  final List<String>? reactionOptions;

  const ReactButton({super.key, required this.onReact, this.currentReaction, this.reactionOptions});

  @override
  State<ReactButton> createState() => _ReactButtonState();
}

class _ReactButtonState extends State<ReactButton> {
  OverlayEntry? _overlayEntry;

  List<String> get _reactions => widget.reactionOptions ?? ['👍', '❤️', '😂', '😮', '😢', '😡'];

  void _showReactions() {
    final renderBox = context.findRenderObject() as RenderBox;
    final offset = renderBox.localToGlobal(Offset.zero);

    _overlayEntry = OverlayEntry(
      builder: (context) {
        return Stack(
          children: [
            GestureDetector(onTap: _removeOverlay, child: Container(color: Colors.transparent)),
            Positioned(
              top: offset.dy - 60,
              left: offset.dx,
              child: Material(
                color: Colors.transparent,
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 200),
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [BoxShadow(blurRadius: 10, color: Colors.black26)],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children:
                        _reactions.map((reaction) {
                          return GestureDetector(
                            onTap: () {
                              widget.onReact(reaction);
                              _removeOverlay();
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 6),
                              child: Text(reaction, style: TextStyle(fontSize: 28)),
                            ),
                          );
                        }).toList(),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (widget.currentReaction != null && widget.currentReaction!.isNotEmpty) {
          widget.onReact(''); // remove reaction
        } else {
          widget.onReact('👍'); // set default reaction
        }
      },
      onLongPress: _showReactions,
      child: Row(
        children: [
          if (widget.currentReaction == null || widget.currentReaction!.isEmpty)
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey, width: 2),
              ),

              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: Icon(Icons.emoji_emotions_outlined, color: Colors.grey[700]),
              ),
            ),
          if (widget.currentReaction == null || widget.currentReaction!.isEmpty) SizedBox(width: 4),
          Text(
            widget.currentReaction?.isNotEmpty == true ? widget.currentReaction! : '',
            style: TextStyle(color: Colors.grey[700]),
          ),
        ],
      ),
    );
  }
}
