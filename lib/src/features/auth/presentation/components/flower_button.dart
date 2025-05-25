import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ReactButton extends StatefulWidget {
  final void Function(String reaction) onReact;
  final String? currentReaction; // SVG asset path
  final List<String>? reactionOptions;

  const ReactButton({super.key, required this.onReact, this.currentReaction, this.reactionOptions});

  @override
  State<ReactButton> createState() => _ReactButtonState();
}

class _ReactButtonState extends State<ReactButton> {
  OverlayEntry? _overlayEntry;

  List<String> get _reactions =>
      widget.reactionOptions ?? ['assets/svg/tulip.svg', 'assets/svg/rui.svg', 'assets/svg/Shiuli.svg'];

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
                              child: SvgPicture.asset(reaction, width: 100, height: 100),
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
    final hasReaction = widget.currentReaction != null && widget.currentReaction!.isNotEmpty;

    return GestureDetector(
      onTap: () {
        widget.onReact(hasReaction ? '' : _reactions.first);
      },
      onLongPress: _showReactions,
      child: Row(
        children: [
          if (!hasReaction)
            Icon(Icons.emoji_emotions_outlined, color: Colors.grey[700])
          else
            SvgPicture.asset(widget.currentReaction!, width: 24, height: 24),
          SizedBox(width: 6),
          Text(
            hasReaction ? 'Reacted' : 'React',
            style: TextStyle(color: Colors.grey[700]),
          ),
        ],
      ),
    );
  }
}
