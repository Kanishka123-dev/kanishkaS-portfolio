import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/portfolio_data.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.ink,
            Color(0xFF0E1B22),
            Color(0xFF10242A),
          ],
          stops: [0.0, 0.6, 1.0],
        ),
      ),
      child: Stack(
        children: [
          const Positioned(
            top: -80,
            left: -80,
            child: _GlowOrb(
              color: AppColors.teal,
              size: 280,
            ),
          ),
          const Positioned(
            bottom: -100,
            right: -80,
            child: _GlowOrb(
              color: AppColors.signal,
              size: 320,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: context.pagePadding,
              vertical: isMobile ? 64 : 100,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _ExperienceHeading(isMobile: isMobile),
                SizedBox(
                  height: isMobile ? 38 : 56,
                ),
                ...List.generate(
                  PortfolioData.experience.length,
                  (index) {
                    final entry = PortfolioData.experience[index];

                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: index == PortfolioData.experience.length - 1
                            ? 0
                            : 28,
                      ),
                      child: _JobCard(
                        entry: entry,
                        index: index,
                        isLast: index == PortfolioData.experience.length - 1,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/* -----------------------------------------------------------
   EXPERIENCE HEADING
----------------------------------------------------------- */

class _ExperienceHeading extends StatelessWidget {
  final bool isMobile;

  const _ExperienceHeading({
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          // 'ExperienceSection({required: role})',
          '',
          style: AppText.mono.copyWith(
            fontSize: 13,
            color: AppColors.teal,
          ),
        ),
        const SizedBox(height: 14),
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
            'Experience',
            style: AppText.display.copyWith(
              fontSize: isMobile ? 34 : 48,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'A journey of building, learning and growing.',
          style: AppText.body.copyWith(
            color: AppColors.textMuted,
            fontSize: isMobile ? 14 : 16,
          ),
        ),
      ],
    );
  }
}

/* -----------------------------------------------------------
   JOB CARD
----------------------------------------------------------- */

class _JobCard extends StatelessWidget {
  final ExperienceEntry entry;
  final int index;
  final bool isLast;

  const _JobCard({
    required this.entry,
    required this.index,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

    final isPresent = entry.period.toLowerCase().contains('present');

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /* TIMELINE */

        if (!isMobile)
          SizedBox(
            width: 65,
            child: Column(
              children: [
                Container(
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isPresent ? AppColors.signal : AppColors.teal,
                    boxShadow: [
                      BoxShadow(
                        color: (isPresent ? AppColors.signal : AppColors.teal)
                            .withOpacity(0.35),
                        blurRadius: 18,
                        spreadRadius: 3,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.ink,
                      ),
                    ),
                  ),
                ),
                if (!isLast)
                  Container(
                    width: 1,
                    height: 210,
                    margin: const EdgeInsets.only(top: 8),
                    color: Colors.white.withOpacity(0.12),
                  ),
              ],
            ),
          ),

        /* CARD */

        Expanded(
          child: _GlassCard(
            entry: entry,
            index: index,
            isPresent: isPresent,
          ),
        ),
      ],
    );
  }
}

/* -----------------------------------------------------------
   GLASS EXPERIENCE CARD
----------------------------------------------------------- */

class _GlassCard extends StatelessWidget {
  final ExperienceEntry entry;
  final int index;
  final bool isPresent;

  const _GlassCard({
    required this.entry,
    required this.index,
    required this.isPresent,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(
        isMobile ? 20 : 32,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.045),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withOpacity(0.09),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 30,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /* TOP */

          if (isMobile)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _TitleBlock(entry: entry),
                const SizedBox(height: 16),
                _PeriodBadge(
                  period: entry.period,
                  isPresent: isPresent,
                ),
              ],
            )
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _TitleBlock(entry: entry),
                ),
                const SizedBox(width: 20),
                _PeriodBadge(
                  period: entry.period,
                  isPresent: isPresent,
                ),
              ],
            ),
          const SizedBox(height: 24),
          Container(
            height: 1,
            color: Colors.white.withOpacity(0.08),
          ),
          const SizedBox(height: 24),

          /* RESPONSIBILITIES */

          ...List.generate(
            entry.points.length,
            (i) {
              return Padding(
                padding: const EdgeInsets.only(
                  bottom: 14,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(
                        top: 7,
                      ),
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.teal,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        entry.points[i],
                        style: AppText.body.copyWith(
                          color: AppColors.textPrimary.withOpacity(0.78),
                          fontSize: isMobile ? 14 : 14.5,
                          height: 1.6,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

/* -----------------------------------------------------------
   TITLE
----------------------------------------------------------- */

class _TitleBlock extends StatelessWidget {
  final ExperienceEntry entry;

  const _TitleBlock({
    required this.entry,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          entry.role,
          style: AppText.heading.copyWith(
            fontSize: isMobile ? 19 : 23,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 7),
        Row(
          children: [
            Container(
              width: 7,
              height: 7,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.teal,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              entry.company,
              style: AppText.body.copyWith(
                color: AppColors.teal,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/* -----------------------------------------------------------
   PERIOD
----------------------------------------------------------- */

class _PeriodBadge extends StatelessWidget {
  final String period;
  final bool isPresent;

  const _PeriodBadge({
    required this.period,
    required this.isPresent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 13,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: isPresent
            ? AppColors.signal.withOpacity(0.10)
            : Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isPresent
              ? AppColors.signal.withOpacity(0.35)
              : Colors.white.withOpacity(0.10),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isPresent)
            Container(
              width: 7,
              height: 7,
              margin: const EdgeInsets.only(right: 7),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.signal,
              ),
            ),
          Text(
            period,
            style: AppText.mono.copyWith(
              fontSize: 11.5,
              color: isPresent ? AppColors.signal : AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}

/* -----------------------------------------------------------
   GLOW ORB
----------------------------------------------------------- */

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
              color.withOpacity(0.28),
              color.withOpacity(0.0),
            ],
          ),
        ),
      ),
    );
  }
}
