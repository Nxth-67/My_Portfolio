import 'package:material_ui/material_ui.dart';

import '../core/app_flags.dart';

/// Shares the page scroll offset with [Reveal] widgets without rebuilding the
/// whole page on every scroll tick.
class ScrollScope extends InheritedNotifier<ValueNotifier<double>> {
  const ScrollScope({
    super.key,
    required ValueNotifier<double> offset,
    required super.child,
  }) : super(notifier: offset);

  static ValueNotifier<double>? maybeOf(BuildContext context) =>
      context.getInheritedWidgetOfExactType<ScrollScope>()?.notifier;
}

/// Fades and slides its child in the first time it enters the viewport.
///
/// It listens to [ScrollScope] instead of relying on third-party visibility
/// packages, so it works identically on web, Android, and iOS.
class Reveal extends StatefulWidget {
  const Reveal({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.offsetY = 0.06,
    this.duration = const Duration(milliseconds: 650),
  });

  final Widget child;
  final Duration delay;
  final double offsetY;
  final Duration duration;

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;
  ValueNotifier<double>? _scrollOffset;
  bool _played = false;

  @override
  void initState() {
    super.initState();
    final int totalMs =
        widget.duration.inMilliseconds + widget.delay.inMilliseconds;
    final double start = widget.delay.inMilliseconds / totalMs;

    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: totalMs),
    );
    final CurvedAnimation curved = CurvedAnimation(
      parent: _controller,
      curve: Interval(start, 1, curve: Curves.easeOutCubic),
    );
    _opacity = curved;
    _slide = Tween<Offset>(
      begin: Offset(0, widget.offsetY),
      end: Offset.zero,
    ).animate(curved);

    if (!AppFlags.animationsEnabled) {
      _played = true;
      _controller.value = 1;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_played) return;

    final ValueNotifier<double>? notifier = ScrollScope.maybeOf(context);
    if (!identical(notifier, _scrollOffset)) {
      _scrollOffset?.removeListener(_checkVisibility);
      _scrollOffset = notifier;
      _scrollOffset?.addListener(_checkVisibility);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkVisibility());
  }

  void _checkVisibility() {
    if (_played || !mounted) return;
    final RenderObject? renderObject = context.findRenderObject();
    if (renderObject is! RenderBox || !renderObject.hasSize) return;

    final double top = renderObject.localToGlobal(Offset.zero).dy;
    final double viewportHeight = MediaQuery.sizeOf(context).height;
    if (top < viewportHeight * 0.92) {
      _play();
    }
  }

  void _play() {
    if (_played) return;
    _played = true;
    _scrollOffset?.removeListener(_checkVisibility);
    if (AppFlags.animationsEnabled) {
      _controller.forward();
    } else {
      _controller.value = 1;
    }
  }

  @override
  void dispose() {
    _scrollOffset?.removeListener(_checkVisibility);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}
