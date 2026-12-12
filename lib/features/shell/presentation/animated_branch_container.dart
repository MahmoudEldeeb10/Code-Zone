import 'package:flutter/material.dart';

/// Shows the tabs on top of each other and fades between them.
/// All the tabs stay alive, so each one keeps its state (scroll, search ...).
class AnimatedBranchContainer extends StatelessWidget {
  const AnimatedBranchContainer({
    super.key,
    required this.currentIndex,
    required this.children,
  });

  final int currentIndex;

  /// One navigator per tab, given by go_router.
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        for (int i = 0; i < children.length; i++)
          _BranchLayer(isActive: i == currentIndex, child: children[i]),
      ],
    );
  }
}

class _BranchLayer extends StatelessWidget {
  const _BranchLayer({required this.isActive, required this.child});

  final bool isActive;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: isActive ? 1 : 0,
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
      // A hidden tab can not be tapped, read by screen readers, or animated.
      child: IgnorePointer(
        ignoring: !isActive,
        child: ExcludeSemantics(
          excluding: !isActive,
          child: TickerMode(enabled: isActive, child: child),
        ),
      ),
    );
  }
}
