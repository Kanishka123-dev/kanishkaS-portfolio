import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:kanishka_portfolio/utils/resume_download.dart';
import 'package:url_launcher/url_launcher.dart';

import '../theme/app_theme.dart';
import '../data/portfolio_data.dart';

class HeroSection extends StatefulWidget {
  final VoidCallback onViewWork;

  const HeroSection({
    super.key,
    required this.onViewWork,
  });

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  static const String _fullCode = 'final developer = "Kanishka S";';

  String _typed = '';
  Timer? _timer;

  late final AnimationController _floatController;

  @override
  void initState() {
    super.initState();

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);

    SchedulerBinding.instance.addPostFrameCallback(
      (_) => _startTyping(),
    );
  }

  void _startTyping() {
    int i = 0;

    _timer = Timer.periodic(
      const Duration(milliseconds: 45),
      (timer) {
        if (!mounted) return;

        if (i >= _fullCode.length) {
          timer.cancel();
          return;
        }

        setState(() {
          _typed = _fullCode.substring(0, i + 1);
        });

        i++;
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

    return Container(
      width: double.infinity,
      constraints: BoxConstraints(
        minHeight: isMobile ? 720 : 760,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.ink,
            Color(0xFF09151B),
            Color(0xFF0D2025),
          ],
        ),
      ),
      child: Stack(
        children: [
          // Background glow
          const Positioned(
            top: -180,
            right: -120,
            child: _GlowOrb(
              color: AppColors.signal,
              size: 450,
            ),
          ),

          const Positioned(
            bottom: -180,
            left: -120,
            child: _GlowOrb(
              color: AppColors.teal,
              size: 450,
            ),
          ),

          // Huge background number
          Positioned(
            right: isMobile ? -20 : 50,
            top: isMobile ? 80 : 100,
            child: IgnorePointer(
              child: Text(
                '01',
                style: TextStyle(
                  fontSize: isMobile ? 180 : 320,
                  fontWeight: FontWeight.w900,
                  height: 1,
                  color: Colors.white.withOpacity(0.025),
                ),
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: context.pagePadding,
              vertical: isMobile ? 70 : 100,
            ),
            child: isMobile
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _HeroIntro(
                        isMobile: true,
                        onViewWork: widget.onViewWork,
                        typedCode: _typed,
                      ),
                      const SizedBox(height: 55),
                      _DeveloperCard(
                        controller: _floatController,
                        isMobile: true,
                      ),
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        flex: 6,
                        child: _HeroIntro(
                          isMobile: false,
                          onViewWork: widget.onViewWork,
                          typedCode: _typed,
                        ),
                      ),
                      const SizedBox(width: 70),
                      Expanded(
                        flex: 5,
                        child: _DeveloperCard(
                          controller: _floatController,
                          isMobile: false,
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

/* ===========================================================
   HERO INTRO
=========================================================== */

class _HeroIntro extends StatelessWidget {
  final bool isMobile;
  final VoidCallback onViewWork;
  final String typedCode;

  const _HeroIntro({
    required this.isMobile,
    required this.onViewWork,
    required this.typedCode,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Small badge
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 13,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            color: AppColors.teal.withOpacity(0.08),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: AppColors.teal.withOpacity(0.25),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 7,
                height: 7,
                decoration: const BoxDecoration(
                  color: AppColors.signal,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'FLUTTER DEVELOPER',
                style: AppText.mono.copyWith(
                  fontSize: 10,
                  letterSpacing: 1.3,
                  color: AppColors.teal,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 28),

        // Greeting
        Text(
          'Hello, I’m',
          style: AppText.body.copyWith(
            fontSize: isMobile ? 18 : 22,
            color: AppColors.textMuted,
          ),
        ),

        const SizedBox(height: 4),

        // Name
        ShaderMask(
          shaderCallback: (bounds) {
            return const LinearGradient(
              colors: [
                AppColors.signal,
                Colors.white,
                AppColors.teal,
              ],
            ).createShader(bounds);
          },
          child: Text(
            PortfolioData.name,
            style: AppText.display.copyWith(
              fontSize: isMobile ? 52 : 70,
              height: 1,
              color: Colors.white,
            ),
          ),
        ),

        const SizedBox(height: 18),

        // Role
        Text(
          PortfolioData.role,
          style: AppText.mono.copyWith(
            fontSize: isMobile ? 16 : 19,
            color: AppColors.teal,
            letterSpacing: 0.5,
          ),
        ),

        const SizedBox(height: 24),

        // Tagline
        ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 570,
          ),
          child: Text(
            PortfolioData.tagline,
            style: AppText.body.copyWith(
              fontSize: isMobile ? 15 : 17,
              height: 1.7,
              color: AppColors.textPrimary.withOpacity(0.70),
            ),
          ),
        ),

        const SizedBox(height: 28),

        // Mini code line
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 12,
          ),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.22),
            borderRadius: BorderRadius.circular(9),
            border: Border.all(
              color: Colors.white.withOpacity(0.07),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '> ',
                style: AppText.mono.copyWith(
                  color: AppColors.signal,
                  fontSize: 13,
                ),
              ),
              Flexible(
                child: Text(
                  typedCode,
                  style: AppText.mono.copyWith(
                    color: AppColors.textPrimary,
                    fontSize: 13,
                  ),
                ),
              ),
              Container(
                width: 6,
                height: 15,
                margin: const EdgeInsets.only(
                  left: 3,
                ),
                color: AppColors.signal,
              ),
            ],
          ),
        ),

        const SizedBox(height: 34),

        // Buttons
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _HeroButton(
              label: 'EXPLORE MY WORK',
              icon: Icons.arrow_forward_rounded,
              filled: true,
              onTap: onViewWork,
            ),
            _HeroButton(
              label: 'CONTACT ME',
              icon: Icons.mail_outline_rounded,
              filled: false,
              onTap: () {
                launchUrl(
                  Uri.parse(
                    'mailto:${PortfolioData.email}',
                  ),
                );
              },
            ),
            _HeroButton(
              label: 'DOWNLOAD RESUME',
              icon: Icons.download_rounded,
              filled: false,
              onTap: downloadResume,
            ),
          ],
        ),
      ],
    );
  }
}

/* ===========================================================
   DEVELOPER CARD
=========================================================== */

class _DeveloperCard extends StatelessWidget {
  final AnimationController controller;
  final bool isMobile;

  const _DeveloperCard({
    required this.controller,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final offset = controller.value * 8;

        return Transform.translate(
          offset: Offset(
            0,
            offset,
          ),
          child: child,
        );
      },
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(
          maxWidth: 470,
        ),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.045),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: Colors.white.withOpacity(0.10),
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.teal.withOpacity(0.08),
              blurRadius: 50,
              spreadRadius: 5,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Card header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    _WindowDot(
                      color: const Color(0xFFFF5F57),
                    ),
                    const SizedBox(width: 6),
                    _WindowDot(
                      color: const Color(0xFFFEBC2E),
                    ),
                    const SizedBox(width: 6),
                    _WindowDot(
                      color: const Color(0xFF28C840),
                    ),
                  ],
                ),
                Text(
                  'developer.dart',
                  style: AppText.mono.copyWith(
                    fontSize: 10,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 26),

            // Avatar
            Center(
              child: Container(
                width: isMobile ? 130 : 155,
                height: isMobile ? 130 : 155,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.signal,
                      AppColors.teal,
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.signal.withOpacity(0.20),
                      blurRadius: 35,
                    ),
                  ],
                ),
                child: Center(
                  child: Container(
                    width: isMobile ? 122 : 147,
                    height: isMobile ? 122 : 147,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.ink,
                    ),
                    child: const Icon(
                      Icons.code_rounded,
                      size: 58,
                      color: AppColors.teal,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            Center(
              child: Text(
                PortfolioData.name,
                style: AppText.heading.copyWith(
                  fontSize: 23,
                ),
              ),
            ),

            const SizedBox(height: 5),

            Center(
              child: Text(
                'MOBILE APP DEVELOPER',
                style: AppText.mono.copyWith(
                  fontSize: 10,
                  letterSpacing: 1.5,
                  color: AppColors.teal,
                ),
              ),
            ),

            const SizedBox(height: 28),

            Container(
              height: 1,
              color: Colors.white.withOpacity(0.08),
            ),

            const SizedBox(height: 22),

            // Tech stack
            Text(
              'CURRENT STACK',
              style: AppText.mono.copyWith(
                fontSize: 10,
                letterSpacing: 1.5,
                color: AppColors.textMuted,
              ),
            ),

            const SizedBox(height: 14),

            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: const [
                _TechChip('Flutter'),
                _TechChip('Dart'),
                _TechChip('Firebase'),
                _TechChip('REST API'),
                _TechChip('Git'),
              ],
            ),

            const SizedBox(height: 24),

            // Status
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.signal,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'Available for opportunities',
                  style: AppText.mono.copyWith(
                    fontSize: 11,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/* ===========================================================
   HERO BUTTON
=========================================================== */

class _HeroButton extends StatefulWidget {
  final String label;
  final IconData icon;
  final bool filled;
  final VoidCallback onTap;

  const _HeroButton({
    required this.label,
    required this.icon,
    required this.filled,
    required this.onTap,
  });

  @override
  State<_HeroButton> createState() => _HeroButtonState();
}

class _HeroButtonState extends State<_HeroButton> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) {
        setState(() => hover = true);
      },
      onExit: (_) {
        setState(() => hover = false);
      },
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(
            milliseconds: 180,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 15,
          ),
          decoration: BoxDecoration(
            color: widget.filled ? AppColors.signal : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: widget.filled
                  ? AppColors.signal
                  : hover
                      ? AppColors.teal
                      : Colors.white.withOpacity(0.12),
            ),
            boxShadow: widget.filled && hover
                ? [
                    BoxShadow(
                      color: AppColors.signal.withOpacity(0.25),
                      blurRadius: 25,
                    ),
                  ]
                : [],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: AppText.mono.copyWith(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                  color: widget.filled
                      ? AppColors.ink
                      : hover
                          ? AppColors.teal
                          : AppColors.textPrimary,
                ),
              ),
              const SizedBox(width: 9),
              Icon(
                widget.icon,
                size: 16,
                color: widget.filled
                    ? AppColors.ink
                    : hover
                        ? AppColors.teal
                        : AppColors.textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* ===========================================================
   TECH CHIP
=========================================================== */

class _TechChip extends StatelessWidget {
  final String label;

  const _TechChip(this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 11,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.045),
        borderRadius: BorderRadius.circular(7),
        border: Border.all(
          color: Colors.white.withOpacity(0.08),
        ),
      ),
      child: Text(
        label,
        style: AppText.mono.copyWith(
          fontSize: 10,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }
}

/* ===========================================================
   WINDOW DOT
=========================================================== */

class _WindowDot extends StatelessWidget {
  final Color color;

  const _WindowDot({
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}

/* ===========================================================
   GLOW ORB
=========================================================== */

class _GlowOrb extends StatelessWidget {
  final Color color;
  final double size;

  const _GlowOrb({
    required this.color,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              color.withOpacity(0.18),
              color.withOpacity(0),
            ],
          ),
        ),
      ),
    );
  }
}
