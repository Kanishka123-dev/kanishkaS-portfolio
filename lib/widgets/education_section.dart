import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../data/portfolio_data.dart';

class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            AppColors.ink,
            Color(0xFF0E1B22),
            Color(0xFF10242A),
          ],
          stops: [0.0, 0.55, 1.0],
        ),
      ),
      child: Stack(
        children: [
          // Top teal glow
          const Positioned(
            top: -90,
            right: -70,
            child: _GlowOrb(
              color: AppColors.teal,
              size: 300,
            ),
          ),

          // Bottom signal glow
          const Positioned(
            bottom: -100,
            left: -80,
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
                _EducationHeading(isMobile: isMobile),

                SizedBox(
                  height: isMobile ? 38 : 56,
                ),

                ...List.generate(
                  PortfolioData.education.length,
                  (index) {
                    final education =
                        PortfolioData.education[index];

                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: index ==
                                PortfolioData.education.length - 1
                            ? 0
                            : 28,
                      ),
                      child: _EducationCard(
                        education: education,
                        index: index,
                        isLast: index ==
                            PortfolioData.education.length - 1,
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
   HEADING
----------------------------------------------------------- */

class _EducationHeading extends StatelessWidget {
  final bool isMobile;

  const _EducationHeading({
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          // 'EducationSection({required: timeline})',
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
            'Education',
            style: AppText.display.copyWith(
              fontSize: isMobile ? 34 : 48,
              color: Colors.white,
            ),
          ),
        ),

        const SizedBox(height: 10),

        Text(
          'Where curiosity turned into knowledge.',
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
   EDUCATION CARD
----------------------------------------------------------- */

class _EducationCard extends StatelessWidget {
  final dynamic education;
  final int index;
  final bool isLast;

  const _EducationCard({
    required this.education,
    required this.index,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /* TIMELINE */

        SizedBox(
          width: isMobile ? 38 : 65,
          child: Column(
            children: [
              Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.signal,
                  boxShadow: [
                    BoxShadow(
                      color:
                          AppColors.signal.withOpacity(0.35),
                      blurRadius: 18,
                      spreadRadius: 3,
                    ),
                  ],
                ),
                child: const Center(
                  child: Icon(
                    Icons.school_rounded,
                    size: 10,
                    color: AppColors.ink,
                  ),
                ),
              ),

              if (!isLast)
                Container(
                  width: 1,
                  height: 150,
                  margin: const EdgeInsets.only(top: 8),
                  color: Colors.white.withOpacity(0.12),
                ),
            ],
          ),
        ),

        /* CARD */

        Expanded(
          child: Container(
            padding: EdgeInsets.all(
              isMobile ? 20 : 30,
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
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                /* YEAR */

                if (education.period.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.teal.withOpacity(0.10),
                      borderRadius:
                          BorderRadius.circular(20),
                      border: Border.all(
                        color:
                            AppColors.teal.withOpacity(0.25),
                      ),
                    ),
                    child: Text(
                      education.period,
                      style: AppText.mono.copyWith(
                        fontSize: 11.5,
                        color: AppColors.teal,
                      ),
                    ),
                  ),

                const SizedBox(height: 18),

                /* DEGREE */

                Text(
                  education.title,
                  style: AppText.heading.copyWith(
                    fontSize: isMobile ? 19 : 23,
                    color: AppColors.textPrimary,
                  ),
                ),

                const SizedBox(height: 8),

                /* INSTITUTION */

                Row(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.account_balance_outlined,
                      size: 17,
                      color: AppColors.signal,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        education.institution,
                        style: AppText.body.copyWith(
                          color: AppColors.textPrimary
                              .withOpacity(0.72),
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 22),

                Container(
                  height: 1,
                  color: Colors.white.withOpacity(0.08),
                ),

                const SizedBox(height: 18),

                Row(
                  children: [
                    const Icon(
                      Icons.auto_awesome_outlined,
                      size: 15,
                      color: AppColors.teal,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Learning • Growing • Building',
                      style: AppText.mono.copyWith(
                        fontSize: 11.5,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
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
              color.withOpacity(0.25),
              color.withOpacity(0.0),
            ],
          ),
        ),
      ),
    );
  }
}