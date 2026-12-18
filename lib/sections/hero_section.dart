import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../core/app_flags.dart';
import '../core/responsive/breakpoints.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../data/portfolio_data.dart';
import '../models/hero_stat.dart';
import '../widgets/app_button.dart';
import '../widgets/meta_item.dart';
import '../widgets/reveal.dart';
import '../widgets/site_nav_bar.dart';
import '../widgets/status_badge.dart';

/// Full-width hero: name, headline, intro, CTAs, profile visual, and stats.
class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.onViewProjects,
    required this.onDownloadCv,
    required this.onContact,
  });

  final VoidCallback onViewProjects;
  final VoidCallback onDownloadCv;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final bool mobile = width < Breakpoints.mobile;
    final bool tablet = width < Breakpoints.tablet;
    final bool stack = width < 980;

    final double topPadding = kNavBarHeight + (mobile ? 28 : 44);
    final double sidePadding = mobile ? 20 : (tablet ? 32 : 48);

    final Widget copy = _HeroCopy(
      onViewProjects: onViewProjects,
      onDownloadCv: onDownloadCv,
      onContact: onContact,
    );
    const Widget visual = _HeroVisual();

    // Hero top block with the full-bleed outlined-name marquee painted
    // *behind* the copy and portrait (centred on the row on desktop, and on
    // the portrait card when the layout stacks on tablet/phone).
    final Widget topBlock = stack
        ? Column(
            children: <Widget>[
              copy,
              SizedBox(height: mobile ? 44 : 56),
              Stack(
                alignment: Alignment.center,
                children: <Widget>[
                  const Positioned.fill(
                    child: OverflowBox(
                      maxWidth: double.infinity,
                      alignment: Alignment.center,
                      child: _NameMarquee(),
                    ),
                  ),
                  visual,
                ],
              ),
            ],
          )
        : Stack(
            alignment: Alignment.center,
            children: <Widget>[
              const Positioned.fill(
                child: OverflowBox(
                  maxWidth: double.infinity,
                  alignment: Alignment.center,
                  child: _NameMarquee(),
                ),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  Expanded(flex: 6, child: copy),
                  const SizedBox(width: 44),
                  const Expanded(flex: 5, child: _HeroVisual()),
                ],
              ),
            ],
          );

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(gradient: context.palette.backgroundGradient),
      child: Stack(
        children: <Widget>[
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(
                painter: _HeroBackdropPainter(palette: context.palette),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(
              sidePadding,
              topPadding,
              sidePadding,
              mobile ? 56 : 80,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 1160),
                child: Column(
                  children: <Widget>[
                    topBlock,
                    SizedBox(height: mobile ? 44 : 64),
                    const _HeroStats(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Full-bleed, looping outline marquee of the full name that drifts from
/// right to left behind the hero content. Pauses for reduced-motion users.
class _NameMarquee extends StatefulWidget {
  const _NameMarquee();

  @override
  State<_NameMarquee> createState() => _NameMarqueeState();
}

class _NameMarqueeState extends State<_NameMarquee>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 20),
  );

  double _fontSize = 64;
  double _strokeWidth = 1.2;
  double _gap = 48;
  double _unitWidth = 1;
  int _durationMs = 20000;
  TextStyle? _outlineStyle;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final double screenWidth = MediaQuery.sizeOf(context).width;
    final AppPalette palette = context.palette;
    final bool light = palette.isLight;

    _fontSize = screenWidth >= 1240
        ? 166
        : (screenWidth >= 980
              ? 132
              : (screenWidth >= 640
                    ? 104
                    : (screenWidth * 0.17).clamp(48, 72).toDouble()));
    _strokeWidth = screenWidth < 640 ? 1.2 : 1.8;
    _gap = _fontSize * 0.75;

    final Color stroke = Color.lerp(
      palette.textPrimary,
      palette.electricBlueLight,
      0.3,
    )!.withValues(alpha: light ? 0.17 : 0.23);

    _outlineStyle = TextStyle(
      fontFamily: AppTextStyles.displayFont,
      fontSize: _fontSize,
      fontWeight: FontWeight.w700,
      letterSpacing: -_fontSize * 0.02,
      height: 1.0,
      foreground: Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = _strokeWidth
        ..color = stroke,
    );

    final TextPainter painter = TextPainter(
      text: TextSpan(text: PortfolioData.name, style: _outlineStyle),
      textDirection: TextDirection.ltr,
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: 1,
    )..layout();
    _unitWidth = painter.width + _gap;

    final double speed = screenWidth < 640 ? 46 : 68;
    _durationMs = ((_unitWidth / speed) * 1000).round().clamp(6000, 90000);

    final bool animate =
        AppFlags.animationsEnabled && !MediaQuery.disableAnimationsOf(context);
    if (_controller.duration?.inMilliseconds != _durationMs) {
      _controller.duration = Duration(milliseconds: _durationMs);
    }
    if (animate) {
      _controller.repeat();
    } else if (_controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.sizeOf(context).width;
    final int repeats = (screenWidth / _unitWidth).ceil() + 2;
    final double bandHeight = _fontSize * 1.12;
    final TextStyle style = _outlineStyle!;

    final Widget track = Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        for (int i = 0; i < repeats; i++) ...<Widget>[
          Text(PortfolioData.name, maxLines: 1, softWrap: false, style: style),
          SizedBox(width: _gap),
        ],
      ],
    );

    return IgnorePointer(
      child: RepaintBoundary(
        child: Center(
          child: SizedBox(
            width: screenWidth,
            height: bandHeight,
            child: ClipRect(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (BuildContext context, Widget? child) {
                  return Stack(
                    clipBehavior: Clip.none,
                    children: <Widget>[
                      Positioned(
                        left: -_unitWidth * _controller.value,
                        top: 0,
                        bottom: 0,
                        child: child!,
                      ),
                    ],
                  );
                },
                child: track,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroCopy extends StatelessWidget {
  const _HeroCopy({
    required this.onViewProjects,
    required this.onDownloadCv,
    required this.onContact,
  });

  final VoidCallback onViewProjects;
  final VoidCallback onDownloadCv;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final bool mobile = width < Breakpoints.mobile;
    final bool tablet = width < Breakpoints.tablet;

    final double nameSize = mobile ? 62 : (tablet ? 72 : 86);
    final double headlineSize = mobile ? 25 : (tablet ? 31 : 36);

    final TextStyle headlineStyle = TextStyle(
      fontFamily: AppTextStyles.displayFont,
      fontSize: headlineSize,
      height: 1.22,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.5,
      color: context.palette.textPrimary,
    );

    final TextStyle nameStyle = context.texts.display.copyWith(
      fontSize: nameSize,
      height: 1.02,
      letterSpacing: -2.5,
    );
    // Break a multi-word full name onto two lines so it never overflows:
    // "SOPHANITH" / "YONG." on desktop, tablet and phone.
    final List<String> nameWords = PortfolioData.name.trim().split(' ');
    final String stackedName = nameWords.length > 1
        ? '${nameWords.sublist(0, nameWords.length - 1).join(' ')}\n${nameWords.last}'
        : PortfolioData.name;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Reveal(
          child: StatusBadge(
            label: PortfolioData.role,
            color: context.palette.electricBlueLight,
            icon: Icons.school_outlined,
            wrap: true,
          ),
        ),
        SizedBox(height: mobile ? 18 : 22),
        Reveal(
          delay: Duration(milliseconds: 60),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text.rich(
              TextSpan(
                children: <InlineSpan>[
                  TextSpan(text: stackedName, style: nameStyle),
                  TextSpan(
                    text: '.',
                    style: nameStyle.copyWith(
                      color: context.palette.electricBlue,
                    ),
                  ),
                ],
              ),
              semanticsLabel: PortfolioData.name,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Reveal(
          delay: Duration(milliseconds: 110),
          child: Text.rich(
            TextSpan(
              style: headlineStyle,
              children: <InlineSpan>[
                TextSpan(text: 'Building my future in '),
                TextSpan(
                  text: 'Telecommunications, Networking, Security',
                  style: TextStyle(color: context.palette.electricBlueLight),
                ),
                TextSpan(text: ' & Intelligent Technologies.'),
              ],
            ),
            semanticsLabel: PortfolioData.headline,
          ),
        ),
        const SizedBox(height: 18),
        Reveal(
          delay: Duration(milliseconds: 160),
          child: Text(
            PortfolioData.intro,
            style: context.texts.subtitle.copyWith(
              fontSize: mobile ? 15 : 16.5,
              height: 1.72,
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Reveal(delay: Duration(milliseconds: 200), child: _FocusTicker()),
        const SizedBox(height: 26),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: <Widget>[
            AppButton(
              label: 'View Projects',
              icon: Icons.grid_view_rounded,
              trailingIcon: Icons.arrow_forward_rounded,
              onPressed: onViewProjects,
            ),
            AppButton(
              label: 'Download CV',
              icon: Icons.download_rounded,
              variant: AppButtonVariant.outline,
              onPressed: onDownloadCv,
            ),
            AppButton(
              label: 'Contact Me',
              icon: Icons.mail_outline_rounded,
              variant: AppButtonVariant.ghost,
              onPressed: onContact,
            ),
          ],
        ),
        const SizedBox(height: 26),
        const Wrap(
          spacing: 20,
          runSpacing: 10,
          children: <Widget>[
            MetaItem(
              icon: Icons.location_on_outlined,
              text: PortfolioData.location,
            ),
            MetaItem(
              icon: Icons.account_balance_outlined,
              text: PortfolioData.institution,
            ),
          ],
        ),
      ],
    );
  }
}

/// Typewriter line that cycles through the professional focus areas.
class _FocusTicker extends StatefulWidget {
  const _FocusTicker();

  @override
  State<_FocusTicker> createState() => _FocusTickerState();
}

class _FocusTickerState extends State<_FocusTicker> {
  static const List<String> _phrases = PortfolioData.focusAreas;

  int _phraseIndex = 0;
  int _charCount = 0;
  int _holdTicks = 0;
  bool _deleting = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    if (!AppFlags.animationsEnabled) {
      _charCount = _phrases.first.length;
      return;
    }
    _timer = Timer.periodic(Duration(milliseconds: 80), _onTick);
  }

  void _onTick(Timer timer) {
    if (!mounted) return;
    final String current = _phrases[_phraseIndex];
    setState(() {
      if (_holdTicks > 0) {
        _holdTicks--;
        return;
      }
      if (!_deleting) {
        if (_charCount < current.length) {
          _charCount++;
          if (_charCount == current.length) _holdTicks = 24;
        } else {
          _deleting = true;
        }
      } else {
        if (_charCount > 0) {
          _charCount--;
          if (_charCount == 0) {
            _deleting = false;
            _phraseIndex = (_phraseIndex + 1) % _phrases.length;
            _holdTicks = 5;
          }
        } else {
          _deleting = false;
        }
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String current = _phrases[_phraseIndex];
    final int end = _charCount < 0
        ? 0
        : (_charCount > current.length ? current.length : _charCount);
    final String visible = current.substring(0, end);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          'Focused on:',
          style: context.texts.small.copyWith(
            color: context.palette.textMuted,
            fontWeight: FontWeight.w600,
            fontSize: 13.5,
          ),
        ),
        const SizedBox(width: 9),
        Flexible(
          child: Text(
            '$visible▍',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.texts.small.copyWith(
              color: context.palette.cyan,
              fontWeight: FontWeight.w600,
              fontSize: 13.5,
            ),
          ),
        ),
      ],
    );
  }
}

class _HeroVisual extends StatelessWidget {
  const _HeroVisual();

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final bool mobile = width < Breakpoints.mobile;
    final bool tablet = width < Breakpoints.tablet;

    final double cardWidth = mobile ? 300 : (tablet ? 340 : 400);
    final double cardHeight = cardWidth * 1.25;
    final double margin = mobile ? 0 : 20;

    return Center(
      child: SizedBox(
        width: cardWidth + margin * 2,
        height: cardHeight + margin * 2,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: <Widget>[
            // Soft radial glow behind the portrait.
            Container(
              width: cardWidth * 0.95,
              height: cardWidth * 0.95,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: <Color>[
                    context.palette.electricBlue.withValues(alpha: 0.28),
                    context.palette.electricBlue.withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
            // Gradient-bordered portrait card.
            Container(
              width: cardWidth,
              height: cardHeight,
              padding: EdgeInsets.all(1.5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: <Color>[
                    context.palette.electricBlue.withValues(alpha: 0.85),
                    context.palette.cyan.withValues(alpha: 0.55),
                    context.palette.border.withValues(alpha: 0.6),
                  ],
                ),
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: context.palette.electricBlue.withValues(alpha: 0.22),
                    blurRadius: 60,
                    spreadRadius: -12,
                    offset: Offset(0, 26),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(28.5),
                child: Stack(
                  fit: StackFit.expand,
                  children: <Widget>[
                    Image.asset(
                      PortfolioData.profileImageAsset,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => _AvatarFallback(),
                    ),
                    // Subtle dark-navy wash: tones down the bright royal-blue
                    // studio background so the photo sits inside the palette.
                    Positioned.fill(
                      child: IgnorePointer(
                        child: ColoredBox(
                          color: context.palette.profileOverlay.withValues(
                            alpha: 0.16,
                          ),
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: IgnorePointer(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              // Always fade into the fixed dark navy so the
                              // photo stays clean in light mode too.
                              colors: <Color>[
                                Colors.transparent,
                                context.palette.profileOverlay.withValues(
                                  alpha: 0.72,
                                ),
                              ],
                              stops: <double>[0.55, 1.0],
                            ),
                          ),
                        ),
                      ),
                    ),
                    const Positioned(
                      top: 14,
                      right: 14,
                      child: _FloatingChip(
                        icon: Icons.school_outlined,
                        text: 'ITC Student',
                      ),
                    ),
                    const Positioned(
                      left: 14,
                      right: 14,
                      bottom: 14,
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: _FloatingChip(
                          icon: Icons.location_on_outlined,
                          text: PortfolioData.location,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (!mobile) ...<Widget>[
              const Positioned(
                top: 0,
                left: 0,
                child: _DecorIcon(icon: Icons.hub_outlined),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: _DecorIcon(
                  icon: Icons.shield_outlined,
                  accent: context.palette.cyan,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _AvatarFallback extends StatelessWidget {
  const _AvatarFallback();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: <Color>[context.palette.surfaceHigh, context.palette.surface],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        PortfolioData.name,
        style: context.texts.display.copyWith(
          fontSize: 56,
          color: context.palette.textPrimary,
        ),
      ),
    );
  }
}

class _FloatingChip extends StatelessWidget {
  const _FloatingChip({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: context.palette.background.withValues(alpha: 0.84),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: context.palette.borderStrong.withValues(alpha: 0.75),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(icon, size: 14, color: context.palette.electricBlueLight),
          const SizedBox(width: 6),
          Text(
            text,
            style: context.texts.small.copyWith(
              color: context.palette.textPrimary,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _DecorIcon extends StatelessWidget {
  const _DecorIcon({required this.icon, this.accent});

  final IconData icon;
  final Color? accent;

  @override
  Widget build(BuildContext context) {
    final Color accent = this.accent ?? context.palette.electricBlue;
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: LinearGradient(
          colors: <Color>[context.palette.surfaceHigh, context.palette.surface],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: accent.withValues(alpha: 0.45)),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: context.palette.shadow.withValues(alpha: 0.35),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Icon(icon, size: 22, color: context.palette.electricBlueLight),
    );
  }
}

class _HeroStats extends StatelessWidget {
  const _HeroStats();

  @override
  Widget build(BuildContext context) {
    final bool mobile = MediaQuery.sizeOf(context).width < Breakpoints.mobile;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: mobile ? 18 : 28,
        vertical: mobile ? 20 : 24,
      ),
      decoration: BoxDecoration(
        gradient: context.palette.cardGradient,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.palette.border),
      ),
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final double width = constraints.maxWidth;
          final bool compact = width < 680;

          if (!compact) {
            return Row(
              children: <Widget>[
                for (
                  int i = 0;
                  i < PortfolioData.stats.length;
                  i++
                ) ...<Widget>[
                  if (i > 0)
                    Container(
                      width: 1,
                      height: 46,
                      color: context.palette.border,
                    ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: _StatItem(stat: PortfolioData.stats[i]),
                    ),
                  ),
                ],
              ],
            );
          }

          final double itemWidth = (width - 10) / 2;
          return Wrap(
            spacing: 10,
            runSpacing: 18,
            children: <Widget>[
              for (final HeroStat stat in PortfolioData.stats)
                SizedBox(
                  width: itemWidth,
                  child: _StatItem(stat: stat, compact: true),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({required this.stat, this.compact = false});

  final HeroStat stat;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          stat.value,
          style: context.texts.statValue.copyWith(fontSize: compact ? 24 : 30),
        ),
        const SizedBox(height: 4),
        Text(
          stat.label,
          style: context.texts.small.copyWith(
            color: context.palette.textSecondary,
            fontSize: compact ? 12 : 13,
            height: 1.35,
          ),
        ),
      ],
    );
  }
}

/// Grid + soft glows behind the hero content. Static and cheap to paint.
class _HeroBackdropPainter extends CustomPainter {
  const _HeroBackdropPainter({required this.palette});

  final AppPalette palette;

  @override
  void paint(Canvas canvas, Size size) {
    double step = 56;
    final Paint gridPaint = Paint()
      ..color = palette.gridLine
      ..strokeWidth = 1;

    for (double x = 0; x <= size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y <= size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // Electric blue glow behind the portrait side.
    final Offset glowCenter = Offset(size.width * 0.82, size.height * 0.32);
    final double glowRadius = size.width * 0.42;
    final Paint glowPaint = Paint()
      ..shader = RadialGradient(
        colors: <Color>[
          palette.heroGlowPrimary,
          palette.heroGlowPrimary.withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromCircle(center: glowCenter, radius: glowRadius));
    canvas.drawCircle(glowCenter, glowRadius, glowPaint);

    // Cyan glow near the bottom-left.
    final Offset cyanCenter = Offset(size.width * 0.08, size.height * 0.85);
    final double cyanRadius = size.width * 0.35;
    final Paint cyanPaint = Paint()
      ..shader = RadialGradient(
        colors: <Color>[
          palette.heroGlowCyan,
          palette.heroGlowCyan.withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromCircle(center: cyanCenter, radius: cyanRadius));
    canvas.drawCircle(cyanCenter, cyanRadius, cyanPaint);

    // Faint concentric rings for an engineering / signal motif.
    final bool wide = size.width > 900;
    final Offset ringCenter = Offset(
      size.width * (wide ? 0.76 : 0.5),
      size.height * (wide ? 0.36 : 0.58),
    );
    final double baseRadius = wide ? size.width * 0.25 : size.width * 0.48;
    final Paint ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..color = palette.heroRing;
    canvas.drawCircle(ringCenter, baseRadius, ringPaint);
    canvas.drawCircle(
      ringCenter,
      baseRadius * 1.24,
      ringPaint..color = palette.heroRingFaint,
    );
  }

  @override
  bool shouldRepaint(covariant _HeroBackdropPainter oldDelegate) =>
      oldDelegate.palette != palette;
}
