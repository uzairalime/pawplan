import 'package:flutter/widgets.dart';

/// Scroll physics that keeps iOS-style bounce at the top while clamping
/// overscroll at the bottom edge.
class TopBouncingNoBottomOverscrollPhysics extends BouncingScrollPhysics {
  const TopBouncingNoBottomOverscrollPhysics({super.parent});

  /// Returns a copy of this physics attached to an optional ancestor chain.
  @override
  TopBouncingNoBottomOverscrollPhysics applyTo(ScrollPhysics? ancestor) {
    return TopBouncingNoBottomOverscrollPhysics(parent: buildParent(ancestor));
  }

  /// Blocks dragging beyond the bottom edge while preserving top pull behavior.
  @override
  double applyBoundaryConditions(ScrollMetrics position, double value) {
    if (value > position.pixels &&
        position.pixels >= position.maxScrollExtent) {
      return value - position.pixels;
    }

    if (value > position.maxScrollExtent &&
        position.pixels <= position.maxScrollExtent) {
      return value - position.maxScrollExtent;
    }

    return 0.0;
  }
}
