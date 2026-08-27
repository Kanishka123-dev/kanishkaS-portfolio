import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/portfolio_data.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = context.isDesktop;
    final isMobile = context.isMobile;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.ink,
            Color(0xFF0D1B21),
            Color(0xFF10252A),
          ],
        ),
      ),
      child: Stack(
        children: [
          // Background glow
          const Positioned(
            top: -100,
            right: -80,
            child: _GlowOrb(
              color: AppColors.signal,
              size: 300,
            ),
          ),

          const Positioned(
            bottom: -100,
            left: -80,
            child: _GlowOrb(
              color: AppColors.teal,
              size: 280,
            ),
          ),

          // Background number
          Positioned(
            right: isMobile ? -15 : 50,
            top: isMobile ? 40 : 70,
            child: IgnorePointer(
              child: Text(
                '02',
                style: TextStyle(
                  fontSize: isMobile ? 160 : 300,
                  fontWeight: FontWeight.w900,
                  height: 1,
                  color: Colors.white.withOpacity(0.018),
                ),
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: context.pagePadding,
              vertical: isMobile ? 65 : 100,
            ),
            child: isDesktop
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 4,
                        child: _AboutIntro(
                          isMobile: false,
                        ),
                      ),

                      const SizedBox(width: 70),

                      Expanded(
                        flex: 6,
                        child: _AboutContent(
                          isMobile: false,
                        ),
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _AboutIntro(
                        isMobile: true,
                      ),

                      const SizedBox(height: 40),

                      _AboutContent(
                        isMobile: true,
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
   LEFT — INTRO
=========================================================== */

class _AboutIntro extends StatelessWidget {
  final bool isMobile;

  const _AboutIntro({
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Text(
        //   '01 / ABOUT',
        //   style: AppText.mono.copyWith(
        //     fontSize: 11,
        //     letterSpacing: 1.5,
        //     color: AppColors.teal,
        //   ),
        // ),

        const SizedBox(height: 16),

        ShaderMask(
          shaderCallback: (bounds) {
            return const LinearGradient(
              colors: [
                AppColors.signal,
                AppColors.teal,
              ],
            ).createShader(bounds);
          },
          child: Text(
            'About Me',
            style: AppText.display.copyWith(
              fontSize: isMobile ? 40 : 54,
              height: 1,
              color: Colors.white,
            ),
          ),
        ),

        const SizedBox(height: 25),

        Text(
          'Flutter Developer',
          style: AppText.mono.copyWith(
            fontSize: 15,
            letterSpacing: 0.5,
            color: AppColors.teal,
          ),
        ),

        const SizedBox(height: 18),

        Text(
          'I build clean, practical and responsive applications that turn ideas into real products.',
          style: AppText.body.copyWith(
            fontSize: isMobile ? 15 : 17,
            height: 1.7,
            color: AppColors.textPrimary.withOpacity(0.72),
          ),
        ),

        const SizedBox(height: 30),

        // Small experience highlight
        Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: AppColors.signal.withOpacity(0.08),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: AppColors.signal.withOpacity(0.15),
                ),
              ),
              child: const Icon(
                Icons.rocket_launch_outlined,
                size: 20,
                color: AppColors.signal,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Text(
                'Focused on real-world mobile application development.',
                style: AppText.mono.copyWith(
                  fontSize: 11.5,
                  height: 1.5,
                  color: AppColors.textMuted,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 32),

        Text(
          'CORE STACK',
          style: AppText.mono.copyWith(
            fontSize: 10,
            letterSpacing: 1.4,
            color: AppColors.textMuted,
          ),
        ),

        const SizedBox(height: 12),

        Wrap(
          spacing: 7,
          runSpacing: 7,
          children: const [
            _SkillChip('Flutter'),
            _SkillChip('Dart'),
            _SkillChip('Firebase'),
            _SkillChip('REST API'),
            _SkillChip('Git'),
          ],
        ),
      ],
    );
  }
}

/* ===========================================================
   RIGHT — CONTENT
=========================================================== */

class _AboutContent extends StatelessWidget {
  final bool isMobile;

  const _AboutContent({
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(
        isMobile ? 22 : 30,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.045),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withOpacity(0.09),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'WHO I AM',
            style: AppText.mono.copyWith(
              fontSize: 10,
              letterSpacing: 1.5,
              color: AppColors.teal,
            ),
          ),

          const SizedBox(height: 15),

          Text(
            PortfolioData.about,
            style: AppText.body.copyWith(
              fontSize: isMobile ? 15 : 16,
              height: 1.75,
              color: AppColors.textPrimary.withOpacity(0.80),
            ),
          ),

          const SizedBox(height: 25),

          Container(
            height: 1,
            color: Colors.white.withOpacity(0.08),
          ),

          const SizedBox(height: 24),

          Text(
            'WHAT I BRING',
            style: AppText.mono.copyWith(
              fontSize: 10,
              letterSpacing: 1.5,
              color: AppColors.teal,
            ),
          ),

          const SizedBox(height: 16),

          _InfoRow(
            icon: Icons.phone_android_rounded,
            title: 'Mobile Development',
            text: 'Flutter apps with clean and responsive UI.',
          ),

          const SizedBox(height: 14),

          _InfoRow(
            icon: Icons.api_rounded,
            title: 'API Integration',
            text: 'REST APIs, data handling and backend integration.',
          ),

          const SizedBox(height: 14),

          _InfoRow(
            icon: Icons.bug_report_outlined,
            title: 'Problem Solving',
            text: 'Debugging, improving and maintaining applications.',
          ),

          const SizedBox(height: 14),

          _InfoRow(
            icon: Icons.devices_outlined,
            title: 'Cross Platform',
            text: 'Building experiences for mobile and web.',
          ),

          const SizedBox(height: 26),

          // Bottom information
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _ContactChip(
                icon: Icons.location_on_outlined,
                text: PortfolioData.location,
              ),
              _ContactChip(
                icon: Icons.school_outlined,
                text: 'B.E. CSE • 2025',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/* ===========================================================
   INFO ROW
=========================================================== */

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String text;

  const _InfoRow({
    required this.icon,
    required this.title,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 19,
          color: AppColors.signal,
        ),

        const SizedBox(width: 13),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppText.mono.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),

              const SizedBox(height: 3),

              Text(
                text,
                style: AppText.body.copyWith(
                  fontSize: 12.5,
                  height: 1.4,
                  color: AppColors.textMuted,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/* ===========================================================
   SKILL CHIP
=========================================================== */

class _SkillChip extends StatelessWidget {
  final String text;

  const _SkillChip(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: Colors.white.withOpacity(0.08),
        ),
      ),
      child: Text(
        text,
        style: AppText.mono.copyWith(
          fontSize: 10,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }
}

/* ===========================================================
   CONTACT CHIP
=========================================================== */

class _ContactChip extends StatelessWidget {
  final IconData icon;
  final String text;

  const _ContactChip({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 9,
      ),
      decoration: BoxDecoration(
        color: AppColors.teal.withOpacity(0.06),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.teal.withOpacity(0.12),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 15,
            color: AppColors.teal,
          ),

          const SizedBox(width: 7),

          Text(
            text,
            style: AppText.mono.copyWith(
              fontSize: 10.5,
              color: AppColors.textPrimary,
            ),
          ),
        ],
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
              color.withOpacity(0.25),
              color.withOpacity(0),
            ],
          ),
        ),
      ),
    );
  }
}