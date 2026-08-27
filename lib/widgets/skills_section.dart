import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/portfolio_data.dart';

/// Skill item used in the toolbox.
class _StackItem {
  final String label;
  final String mark;
  final IconData? icon;
  final Color color;

  const _StackItem(
    this.label,
    this.mark,
    this.color, {
    this.icon,
  });
}

const List<_StackItem> _stack = [
  _StackItem(
    'Flutter',
    'Fl',
    Color(0xFF02569B),
    icon: Icons.flutter_dash,
  ),
  _StackItem(
    'Dart',
    'Dt',
    Color(0xFF0175C2),
  ),
  _StackItem(
    'Java',
    'Jv',
    Color(0xFFE76F00),
  ),
  _StackItem(
    'Provider',
    'St',
    Color(0xFF5FE1C9),
  ),
  _StackItem(
    'UI / UX',
    'UX',
    Color(0xFFD6409F),
  ),
  _StackItem(
    'REST API',
    '',
    Color(0xFF3DA1D8),
    icon: Icons.api,
  ),
  _StackItem(
    'Firebase',
    '',
    Color(0xFFFFA000),
    icon: Icons.local_fire_department,
  ),
  _StackItem(
    'Figma',
    'Fg',
    Color(0xFFA259FF),
  ),
  _StackItem(
    'Android Studio',
    '',
    Color(0xFF3DDC84),
    icon: Icons.android,
  ),
  _StackItem(
    'VS Code',
    '',
    Color(0xFF007ACC),
    icon: Icons.code,
  ),
  _StackItem(
    'Git & GitHub',
    'Git',
    Color(0xFFF05033),
  ),
  _StackItem(
    'Mobile Dev',
    '',
    Color(0xFF6C7BFF),
    icon: Icons.smartphone,
  ),
];

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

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
          stops: [0.0, 0.55, 1.0],
        ),
      ),
      child: Stack(
        children: [
          /* TOP GLOW */

          const Positioned(
            top: -100,
            right: -80,
            child: _GlowOrb(
              color: AppColors.signal,
              size: 320,
            ),
          ),

          /* BOTTOM GLOW */

          const Positioned(
            bottom: -100,
            left: -80,
            child: _GlowOrb(
              color: AppColors.teal,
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
                _SkillsHeading(
                  isMobile: isMobile,
                ),
                SizedBox(
                  height: isMobile ? 38 : 55,
                ),
                _SkillsGrid(
                  isMobile: isMobile,
                ),
                SizedBox(
                  height: isMobile ? 50 : 70,
                ),
                _WorkingStyle(
                  isMobile: isMobile,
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
   HEADING
=========================================================== */

class _SkillsHeading extends StatelessWidget {
  final bool isMobile;

  const _SkillsHeading({
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          // 'SkillsSection({required this.stack})',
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
            'What I do',
            style: AppText.display.copyWith(
              fontSize: isMobile ? 34 : 48,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 12),
        ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 650,
          ),
          child: Text(
            PortfolioData.skillsIntro,
            style: AppText.body.copyWith(
              color: AppColors.textPrimary.withOpacity(0.72),
              fontSize: isMobile ? 14.5 : 16,
              height: 1.7,
            ),
          ),
        ),
      ],
    );
  }
}

/* ===========================================================
   SKILLS GRID
=========================================================== */

class _SkillsGrid extends StatelessWidget {
  final bool isMobile;

  const _SkillsGrid({
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    final crossAxisCount = isMobile
        ? 2
        : context.isDesktop
            ? 4
            : 3;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _stack.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: isMobile ? 12 : 18,
        mainAxisSpacing: isMobile ? 12 : 18,
        childAspectRatio: isMobile ? 1.05 : 1.15,
      ),
      itemBuilder: (context, index) {
        return _SkillCard(
          item: _stack[index],
        );
      },
    );
  }
}

/* ===========================================================
   SKILL CARD
=========================================================== */

class _SkillCard extends StatefulWidget {
  final _StackItem item;

  const _SkillCard({
    required this.item,
  });

  @override
  State<_SkillCard> createState() => _SkillCardState();
}

class _SkillCardState extends State<_SkillCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final isMobile = context.isMobile;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) {
        setState(() {
          _hover = true;
        });
      },
      onExit: (_) {
        setState(() {
          _hover = false;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(
          milliseconds: 220,
        ),
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(
          0,
          _hover ? -7 : 0,
          0,
        ),
        decoration: BoxDecoration(
          color: _hover
              ? Colors.white.withOpacity(0.075)
              : Colors.white.withOpacity(0.045),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: _hover
                ? item.color.withOpacity(0.45)
                : Colors.white.withOpacity(0.09),
          ),
          boxShadow: _hover
              ? [
                  BoxShadow(
                    color: item.color.withOpacity(0.15),
                    blurRadius: 28,
                    spreadRadius: 1,
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.10),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
        ),
        padding: EdgeInsets.all(
          isMobile ? 16 : 20,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            /* ICON */

            AnimatedContainer(
              duration: const Duration(
                milliseconds: 220,
              ),
              width: isMobile ? 52 : 60,
              height: isMobile ? 52 : 60,
              decoration: BoxDecoration(
                color: item.color.withOpacity(
                  _hover ? 0.22 : 0.13,
                ),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: item.color.withOpacity(
                    _hover ? 0.35 : 0.15,
                  ),
                ),
              ),
              alignment: Alignment.center,
              child: item.icon != null
                  ? Icon(
                      item.icon,
                      color: item.color,
                      size: isMobile ? 25 : 28,
                    )
                  : Text(
                      item.mark,
                      style: AppText.mono.copyWith(
                        color: item.color,
                        fontWeight: FontWeight.w800,
                        fontSize: isMobile ? 14 : 16,
                      ),
                    ),
            ),
            const SizedBox(height: 14),

            /* NAME */

            Text(
              item.label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppText.mono.copyWith(
                fontSize: isMobile ? 10.5 : 11.5,
                color: AppColors.textPrimary,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 8),

            /* SMALL INDICATOR */

            AnimatedContainer(
              duration: const Duration(
                milliseconds: 220,
              ),
              width: _hover ? 30 : 18,
              height: 2,
              decoration: BoxDecoration(
                color: item.color,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* ===========================================================
   WORKING STYLE
=========================================================== */

class _WorkingStyle extends StatelessWidget {
  final bool isMobile;

  const _WorkingStyle({
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 5,
              height: 20,
              decoration: BoxDecoration(
                color: AppColors.signal,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              'WORKING STYLE',
              style: AppText.mono.copyWith(
                fontSize: 12,
                color: AppColors.textMuted,
                letterSpacing: 1.4,
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: PortfolioData.softSkills
              .map(
                (skill) => _SoftSkillChip(
                  label: skill,
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}

/* ===========================================================
   SOFT SKILL CHIP
=========================================================== */

class _SoftSkillChip extends StatefulWidget {
  final String label;

  const _SoftSkillChip({
    required this.label,
  });

  @override
  State<_SoftSkillChip> createState() => _SoftSkillChipState();
}

class _SoftSkillChipState extends State<_SoftSkillChip> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        setState(() {
          _hover = true;
        });
      },
      onExit: (_) {
        setState(() {
          _hover = false;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(
          milliseconds: 180,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: _hover
              ? AppColors.teal.withOpacity(0.10)
              : Colors.white.withOpacity(0.04),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _hover
                ? AppColors.teal.withOpacity(0.35)
                : Colors.white.withOpacity(0.09),
          ),
        ),
        child: Text(
          widget.label,
          style: AppText.mono.copyWith(
            color: _hover ? AppColors.teal : AppColors.textPrimary,
            fontSize: 12,
          ),
        ),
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
              color.withOpacity(0.0),
            ],
          ),
        ),
      ),
    );
  }
}
