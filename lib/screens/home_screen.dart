import 'package:flutter/scheduler.dart' show SchedulerBinding, SchedulerPhase;
import 'package:material_ui/material_ui.dart';

import '../core/responsive/breakpoints.dart';
import '../core/theme/app_colors.dart';
import '../core/utils/link_launcher.dart';
import '../core/utils/resume_opener.dart';
import '../data/portfolio_data.dart';
import '../models/nav_item.dart';
import '../sections/about_section.dart';
import '../sections/contact_section.dart';
import '../sections/education_section.dart';
import '../sections/experience_section.dart';
import '../sections/hero_section.dart';
import '../sections/projects_section.dart';
import '../sections/site_footer.dart';
import '../sections/skills_section.dart';
import '../sections/training_section.dart';
import '../widgets/reveal.dart';
import '../widgets/site_nav_bar.dart';

/// Single scrolling page that hosts every portfolio section.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<double> _scrollOffset = ValueNotifier<double>(0);
  final ValueNotifier<double> _scrollProgress = ValueNotifier<double>(0);

  final Map<String, GlobalKey> _sectionKeys = <String, GlobalKey>{
    for (final NavItem item in PortfolioData.navItems) item.id: GlobalKey(),
  };

  String _activeSection = 'home';
  bool _showBackToTop = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _scrollOffset.dispose();
    _scrollProgress.dispose();
    super.dispose();
  }

  void _onScroll() {
    final double offset = _scrollController.offset;
    _scrollOffset.value = offset;

    final double maxExtent = _scrollController.position.maxScrollExtent;
    _scrollProgress.value = maxExtent <= 0
        ? 0
        : (offset / maxExtent).clamp(0.0, 1.0);

    // setState is only allowed outside the build/layout phase.
    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _updateActiveState());
    } else {
      _updateActiveState();
    }
  }

  void _updateActiveState() {
    if (!mounted) return;
    final double offset = _scrollController.offset;
    final bool showFab = offset > 520;

    String active = 'home';
    for (final NavItem item in PortfolioData.navItems) {
      if (item.id == 'home') continue;
      final BuildContext? sectionContext = _sectionKeys[item.id]?.currentContext;
      if (sectionContext == null) continue;
      final RenderObject? renderObject = sectionContext.findRenderObject();
      if (renderObject is! RenderBox || !renderObject.hasSize) continue;
      final double top = renderObject.localToGlobal(Offset.zero).dy;
      if (top <= kNavBarHeight + 160) active = item.id;
    }

    if (showFab != _showBackToTop || active != _activeSection) {
      setState(() {
        _showBackToTop = showFab;
        _activeSection = active;
      });
    }
  }

  void _animateTo(double target) {
    if (!_scrollController.hasClients) return;
    _scrollController.animateTo(
      target,
      duration: Duration(milliseconds: 750),
      curve: Curves.easeInOutCubic,
    );
  }

  void _scrollToSection(String id) {
    if (!_scrollController.hasClients) return;
    if (id == 'home') {
      _animateTo(0);
      return;
    }

    final BuildContext? targetContext = _sectionKeys[id]?.currentContext;
    if (targetContext == null) return;

    final RenderObject? targetObject = targetContext.findRenderObject();
    final ScrollableState? scrollable = Scrollable.maybeOf(targetContext);
    final RenderObject? viewportObject = scrollable?.context.findRenderObject();

    if (targetObject is! RenderBox ||
        viewportObject is! RenderBox ||
        !targetObject.hasSize) {
      return;
    }

    final double inViewport = viewportObject
        .globalToLocal(targetObject.localToGlobal(Offset.zero))
        .dy;
    final double maxExtent = _scrollController.position.maxScrollExtent;
    final double target =
        (_scrollController.offset + inViewport - kNavBarHeight - 8)
            .clamp(0.0, maxExtent)
            .toDouble();

    _animateTo(target);
  }

  void _scrollToTop() => _animateTo(0);

  Future<void> _handleDownloadCv() async {
    final bool opened = await ResumeOpener.open(
      assetPath: PortfolioData.resumeAsset,
      fileName: PortfolioData.resumeFileName,
    );
    if (!opened && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not open the CV right now. Please try again.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _openGithub() {
    LinkLauncher.open(context, PortfolioData.githubUrl);
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final bool mobile = width < Breakpoints.mobile;

    return Scaffold(
      endDrawer: Drawer(
        width: 320,
        child: SiteNavDrawer(
          activeId: _activeSection,
          onNavigate: _scrollToSection,
          onDownloadCv: _handleDownloadCv,
        ),
      ),
      body: ScrollScope(
        offset: _scrollOffset,
        child: Stack(
          children: <Widget>[
            SingleChildScrollView(
              controller: _scrollController,
              child: SelectionArea(
                child: Column(
                  children: <Widget>[
                    HeroSection(
                      key: _sectionKeys['home'],
                      onViewProjects: () => _scrollToSection('projects'),
                      onDownloadCv: _handleDownloadCv,
                      onContact: () => _scrollToSection('contact'),
                    ),
                    AboutSection(key: _sectionKeys['about']),
                    EducationSection(key: _sectionKeys['education']),
                    TrainingSection(key: _sectionKeys['training']),
                    SkillsSection(key: _sectionKeys['skills']),
                    ExperienceSection(key: _sectionKeys['experience']),
                    ProjectsSection(
                      key: _sectionKeys['projects'],
                      onVisitGithub: _openGithub,
                      onContact: () => _scrollToSection('contact'),
                    ),
                    ContactSection(
                      key: _sectionKeys['contact'],
                      onDownloadCv: _handleDownloadCv,
                    ),
                    SiteFooter(
                      onNavigate: _scrollToSection,
                      onBackToTop: _scrollToTop,
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: SiteNavBar(
                activeId: _activeSection,
                onNavigate: _scrollToSection,
                onDownloadCv: _handleDownloadCv,
                scrollProgress: _scrollProgress,
              ),
            ),
            Positioned(
              right: mobile ? 16 : 28,
              bottom: mobile ? 16 : 28,
              child: AnimatedOpacity(
                opacity: _showBackToTop ? 1 : 0,
                duration: Duration(milliseconds: 200),
                child: AnimatedScale(
                  scale: _showBackToTop ? 1 : 0.85,
                  duration: Duration(milliseconds: 200),
                  curve: Curves.easeOut,
                  child: IgnorePointer(
                    ignoring: !_showBackToTop,
                    child: _BackToTopFab(onTap: _scrollToTop),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BackToTopFab extends StatefulWidget {
  const _BackToTopFab({required this.onTap});

  final VoidCallback onTap;

  @override
  State<_BackToTopFab> createState() => _BackToTopFabState();
}

class _BackToTopFabState extends State<_BackToTopFab> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'Back to top',
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: Semantics(
          button: true,
          label: 'Back to top',
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.onTap,
            child: AnimatedContainer(
              duration: Duration(milliseconds: 160),
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: context.palette.accentGradient,
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: context.palette.electricBlue.withValues(
                      alpha: _hovered ? 0.55 : 0.35,
                    ),
                    blurRadius: _hovered ? 24 : 16,
                    offset: Offset(0, _hovered ? 8 : 6),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: Icon(
                Icons.arrow_upward_rounded,
                size: 22,
                color: context.palette.background,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
