import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class NavBar extends StatelessWidget implements PreferredSizeWidget {
  final List<String> items;
  final void Function(int index) onSelect;
  const NavBar({super.key, required this.items, required this.onSelect});

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    return Container(
      color: AppColors.ink.withOpacity(0.92),
      padding: EdgeInsets.symmetric(horizontal: context.pagePadding),
      alignment: Alignment.center,
      child: Row(
        children: [
          Text(
            'K.',
            style: AppText.heading.copyWith(fontSize: 20, color: AppColors.signal),
          ),
          const Spacer(),
          if (!isMobile)
            Row(
              children: List.generate(items.length, (i) {
                return Padding(
                  padding: const EdgeInsets.only(left: 28),
                  child: _NavItem(
                    label: items[i],
                    onTap: () => onSelect(i),
                  ),
                );
              }),
            )
          else
            PopupMenuButton<int>(
              color: AppColors.panel,
              icon: const Icon(Icons.menu, color: AppColors.textPrimary),
              onSelected: onSelect,
              itemBuilder: (context) => List.generate(
                items.length,
                (i) => PopupMenuItem(
                  value: i,
                  child: Text(
                    items[i],
                    style: AppText.mono.copyWith(color: AppColors.textPrimary, fontSize: 13),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _NavItem extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  const _NavItem({required this.label, required this.onTap});

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: Text(
          '${widget.label}()',
          style: AppText.mono.copyWith(
            fontSize: 13,
            color: _hover ? AppColors.teal : AppColors.textMuted,
          ),
        ),
      ),
    );
  }
}
