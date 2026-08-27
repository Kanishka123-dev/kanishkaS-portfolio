import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../theme/app_theme.dart';
import '../data/portfolio_data.dart';

class ContactFooter extends StatelessWidget {
  const ContactFooter({super.key});

  Future<void> _launch(String url) async {
    final uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        webOnlyWindowName: '_blank',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

    return Container(
      width: double.infinity,
      color: const Color(0xFF07090C),
      child: Stack(
        children: [
          // Decorative giant text
          Positioned(
            bottom: isMobile ? 80 : 30,
            left: isMobile ? -20 : 30,
            child: IgnorePointer(
              child: Text(
                'HELLO',
                style: TextStyle(
                  fontSize: isMobile ? 110 : 220,
                  fontWeight: FontWeight.w900,
                  height: 1,
                  color: Colors.white.withOpacity(0.025),
                  letterSpacing: -10,
                ),
              ),
            ),
          ),

          // Top-right glow
          const Positioned(
            top: -150,
            right: -120,
            child: _Glow(
              color: AppColors.signal,
              size: 400,
            ),
          ),

          // Bottom-left glow
          const Positioned(
            bottom: -180,
            left: -120,
            child: _Glow(
              color: AppColors.teal,
              size: 420,
            ),
          ),

          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: context.pagePadding,
              vertical: isMobile ? 70 : 120,
            ),
            child: Column(
              children: [
                // Small top label
                Text(
                  'GET IN TOUCH',
                  style: AppText.mono.copyWith(
                    fontSize: 12,
                    letterSpacing: 3,
                    color: AppColors.teal,
                  ),
                ),

                const SizedBox(height: 25),

                // Main heading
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
                    'Let’s create\nsomething amazing.',
                    textAlign: TextAlign.center,
                    style: AppText.display.copyWith(
                      fontSize: isMobile ? 42 : 76,
                      height: 1.05,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                // Description
                ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 600,
                  ),
                  child: Text(
                    'I’m always open to interesting projects, '
                    'creative ideas and new opportunities. '
                    'If you have something in mind, let’s talk.',
                    textAlign: TextAlign.center,
                    style: AppText.body.copyWith(
                      fontSize: isMobile ? 14 : 16,
                      height: 1.7,
                      color: AppColors.textMuted,
                    ),
                  ),
                ),

                const SizedBox(height: 42),

                // Main CTA
                _EmailButton(
                  email: PortfolioData.email,
                  onTap: () {
                    _launch(
                      'mailto:${PortfolioData.email}',
                    );
                  },
                ),

                SizedBox(
                  height: isMobile ? 55 : 75,
                ),

                // Contact cards
                _ContactCards(
                  isMobile: isMobile,
                  onLaunch: _launch,
                ),

                SizedBox(
                  height: isMobile ? 70 : 100,
                ),

                // Bottom footer
                Container(
                  width: double.infinity,
                  height: 1,
                  color: Colors.white.withOpacity(0.08),
                ),

                const SizedBox(height: 25),

                if (isMobile)
                  Column(
                    children: [
                      _Brand(),
                      const SizedBox(height: 15),
                      _Copyright(),
                    ],
                  )
                else
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      _Brand(),
                      _Copyright(),
                    ],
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
   EMAIL BUTTON
=========================================================== */

class _EmailButton extends StatefulWidget {
  final String email;
  final VoidCallback onTap;

  const _EmailButton({
    required this.email,
    required this.onTap,
  });

  @override
  State<_EmailButton> createState() =>
      _EmailButtonState();
}

class _EmailButtonState extends State<_EmailButton> {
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
            milliseconds: 220,
          ),

          padding: const EdgeInsets.symmetric(
            horizontal: 28,
            vertical: 17,
          ),

          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: hover
                  ? [
                      AppColors.teal,
                      AppColors.signal,
                    ]
                  : [
                      AppColors.signal,
                      AppColors.teal,
                    ],
            ),

            borderRadius: BorderRadius.circular(50),

            boxShadow: [
              BoxShadow(
                color: AppColors.signal.withOpacity(
                  hover ? 0.35 : 0.18,
                ),
                blurRadius: hover ? 35 : 20,
              ),
            ],
          ),

          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.mail_outline_rounded,
                size: 19,
                color: Colors.black,
              ),

              const SizedBox(width: 10),

              Text(
                'SAY HELLO',
                style: AppText.mono.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: Colors.black,
                  letterSpacing: 1,
                ),
              ),

              const SizedBox(width: 12),

              AnimatedSlide(
                duration: const Duration(
                  milliseconds: 200,
                ),
                offset: hover
                    ? const Offset(0.2, 0)
                    : Offset.zero,
                child: const Icon(
                  Icons.arrow_forward_rounded,
                  size: 18,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* ===========================================================
   CONTACT CARDS
=========================================================== */

class _ContactCards extends StatelessWidget {
  final bool isMobile;
  final Future<void> Function(String url) onLaunch;

  const _ContactCards({
    required this.isMobile,
    required this.onLaunch,
  });

  @override
  Widget build(BuildContext context) {
    final cards = [
      _ContactInfo(
        icon: Icons.mail_outline_rounded,
        title: 'EMAIL',
        value: PortfolioData.email,
        url: 'mailto:${PortfolioData.email}',
      ),

      _ContactInfo(
        icon: Icons.phone_outlined,
        title: 'PHONE',
        value: PortfolioData.phone,
        url:
            'tel:${PortfolioData.phone.replaceAll(' ', '')}',
      ),

      _ContactInfo(
        icon: Icons.link_rounded,
        title: 'LINKEDIN',
        value: 'Connect with me',
        url: PortfolioData.linkedin,
      ),

      // _ContactInfo(
      //   icon: Icons.code_rounded,
      //   title: 'GITHUB',
      //   value: 'View my projects',
      //   url: PortfolioData.github,
      // ),
    ];

    return ConstrainedBox(
      constraints: const BoxConstraints(
        maxWidth: 900,
      ),
      child: Wrap(
        spacing: 16,
        runSpacing: 16,
        alignment: WrapAlignment.center,
        children: cards.map((card) {
          return _ContactCard(
            info: card,
            width: isMobile ? double.infinity : 420,
            onTap: () => onLaunch(card.url),
          );
        }).toList(),
      ),
    );
  }
}

/* ===========================================================
   CONTACT DATA
=========================================================== */

class _ContactInfo {
  final IconData icon;
  final String title;
  final String value;
  final String url;

  const _ContactInfo({
    required this.icon,
    required this.title,
    required this.value,
    required this.url,
  });
}

/* ===========================================================
   CONTACT CARD
=========================================================== */

class _ContactCard extends StatefulWidget {
  final _ContactInfo info;
  final double width;
  final VoidCallback onTap;

  const _ContactCard({
    required this.info,
    required this.width,
    required this.onTap,
  });

  @override
  State<_ContactCard> createState() =>
      _ContactCardState();
}

class _ContactCardState extends State<_ContactCard> {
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
            milliseconds: 200,
          ),

          width: widget.width,

          padding: const EdgeInsets.all(22),

          transform: Matrix4.translationValues(
            0,
            hover ? -6 : 0,
            0,
          ),

          decoration: BoxDecoration(
            color: hover
                ? Colors.white.withOpacity(0.065)
                : Colors.white.withOpacity(0.025),

            borderRadius: BorderRadius.circular(18),

            border: Border.all(
              color: hover
                  ? AppColors.teal.withOpacity(0.5)
                  : Colors.white.withOpacity(0.08),
            ),
          ),

          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,

                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color:
                      AppColors.teal.withOpacity(0.10),
                ),

                child: Icon(
                  widget.info.icon,
                  size: 21,
                  color: AppColors.teal,
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.info.title,
                      style: AppText.mono.copyWith(
                        fontSize: 10,
                        letterSpacing: 1.5,
                        color: AppColors.textMuted,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      widget.info.value,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.body.copyWith(
                        fontSize: 14,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),

              AnimatedSlide(
                duration: const Duration(
                  milliseconds: 180,
                ),
                offset: hover
                    ? const Offset(0.15, 0)
                    : Offset.zero,
                child: Icon(
                  Icons.arrow_outward_rounded,
                  size: 18,
                  color: hover
                      ? AppColors.signal
                      : AppColors.textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* ===========================================================
   BRAND
=========================================================== */

class _Brand extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 32,
          height: 32,

          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(9),
            gradient: const LinearGradient(
              colors: [
                AppColors.signal,
                AppColors.teal,
              ],
            ),
          ),

          child: const Icon(
            Icons.code_rounded,
            size: 17,
            color: Colors.black,
          ),
        ),

        const SizedBox(width: 10),

        Text(
          'KANISHKA',
          style: AppText.mono.copyWith(
            fontSize: 12,
            letterSpacing: 2,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}

/* ===========================================================
   COPYRIGHT
=========================================================== */

class _Copyright extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Text(
      '© 2026 Kanishka • Built with Flutter',
      style: AppText.mono.copyWith(
        fontSize: 11,
        color: AppColors.textMuted,
      ),
    );
  }
}

/* ===========================================================
   GLOW
=========================================================== */

class _Glow extends StatelessWidget {
  final Color color;
  final double size;

  const _Glow({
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