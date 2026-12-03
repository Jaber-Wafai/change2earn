import 'package:flutter/material.dart';

import '../data/content.dart';
import '../locale.dart';
import '../theme.dart';
import 'ui.dart';

class SiteShell extends StatefulWidget {
  const SiteShell({super.key, required this.path, required this.child});

  final String path;
  final Widget child;

  @override
  State<SiteShell> createState() => _SiteShellState();
}

class _SiteShellState extends State<SiteShell> {
  bool _menu = false;

  @override
  void didUpdateWidget(SiteShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.path != widget.path) {
      _menu = false;
    }
  }

  bool _active(String item) {
    if (item == '/') return widget.path == '/';
    return widget.path == item || widget.path.startsWith('$item/');
  }

  @override
  Widget build(BuildContext context) {
    final arabic = isArabic(context);
    final compact = MediaQuery.sizeOf(context).width < 880;

    return Scaffold(
      backgroundColor: C.bg,
      body: Column(
        children: [
          _Nav(
            arabic: arabic,
            compact: compact,
            menuOpen: _menu,
            active: _active,
            onToggle: () => setState(() => _menu = !_menu),
            onNavigate: (path) {
              setState(() => _menu = false);
              go(context, path);
            },
          ),
          if (compact && _menu)
            _MobileMenu(
              arabic: arabic,
              active: _active,
              onNavigate: (path) {
                setState(() => _menu = false);
                go(context, path);
              },
            ),
          Expanded(child: widget.child),
        ],
      ),
    );
  }
}

class SitePage extends StatelessWidget {
  const SitePage({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      child: SingleChildScrollView(
        primary: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            child,
            _Footer(
              arabic: isArabic(context),
              onNavigate: (path) => go(context, path),
            ),
          ],
        ),
      ),
    );
  }
}

class _Nav extends StatelessWidget {
  const _Nav({
    required this.arabic,
    required this.compact,
    required this.menuOpen,
    required this.active,
    required this.onToggle,
    required this.onNavigate,
  });

  final bool arabic;
  final bool compact;
  final bool menuOpen;
  final bool Function(String item) active;
  final VoidCallback onToggle;
  final ValueChanged<String> onNavigate;

  @override
  Widget build(BuildContext context) {
    final items = <(String, Bi)>[
      ('/', Ui.home),
      ('/services', Ui.services),
      ('/approach', Ui.approach),
      ('/about', Ui.about),
    ];

    return Material(
      color: const Color(0xF7F7F9FC),
      child: DecoratedBox(
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: C.line)),
        ),
        child: Frame(
          child: SizedBox(
            height: 74,
            child: Row(
              children: [
                InkWell(
                  onTap: () => onNavigate('/'),
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          'assets/brand/mark.png',
                          height: 36,
                          filterQuality: FilterQuality.high,
                        ),
                        if (!compact) ...[
                          const SizedBox(width: 10),
                          const Text(
                            'CHANGE 2 EARN',
                            style: TextStyle(
                              fontFamily: kFont,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.6,
                              color: C.ink,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                const Spacer(),
                if (!compact)
                  for (final item in items)
                    _NavLink(
                      label: item.$2.t(arabic),
                      selected: active(item.$1),
                      onTap: () => onNavigate(item.$1),
                    ),
                if (!compact) const SizedBox(width: 8),
                const _LangSwitch(),
                if (!compact) ...[
                  const SizedBox(width: 12),
                  PrimaryButton(
                    label: Ui.talk.t(arabic),
                    onPressed: () => onNavigate('/contact'),
                  ),
                ],
                if (compact)
                  IconButton(
                    onPressed: onToggle,
                    icon: Icon(menuOpen ? Icons.close : Icons.menu),
                    color: C.ink,
                    tooltip: arabic ? 'القائمة' : 'Menu',
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  const _NavLink({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(
          foregroundColor: selected ? C.accentDeep : C.ink,
          backgroundColor: selected ? C.wash : Colors.transparent,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          textStyle: const TextStyle(
            fontFamily: kFont,
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
        child: Text(label),
      ),
    );
  }
}

class _LangSwitch extends StatelessWidget {
  const _LangSwitch();

  @override
  Widget build(BuildContext context) {
    final controller = LocaleScope.of(context);
    return Row(
      children: [
        _LangChip(
          label: 'عربي',
          selected: controller.arabic,
          onTap: () => controller.useArabic(true),
        ),
        _LangChip(
          label: 'EN',
          selected: !controller.arabic,
          onTap: () => controller.useArabic(false),
        ),
      ],
    );
  }
}

class _LangChip extends StatelessWidget {
  const _LangChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: kFont,
            fontSize: 13,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
            color: selected ? C.ink : C.muted,
          ),
        ),
      ),
    );
  }
}

class _MobileMenu extends StatelessWidget {
  const _MobileMenu({
    required this.arabic,
    required this.active,
    required this.onNavigate,
  });

  final bool arabic;
  final bool Function(String item) active;
  final ValueChanged<String> onNavigate;

  @override
  Widget build(BuildContext context) {
    final items = <(String, Bi)>[
      ('/', Ui.home),
      ('/services', Ui.services),
      ('/approach', Ui.approach),
      ('/about', Ui.about),
      ('/contact', Ui.contact),
    ];
    return Material(
      color: C.paper,
      child: Frame(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final item in items)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton(
                  onPressed: () => onNavigate(item.$1),
                  child: Text(
                    item.$2.t(arabic),
                    style: TextStyle(
                      fontFamily: kFont,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: active(item.$1) ? C.accentDeep : C.ink,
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

class _Footer extends StatelessWidget {
  const _Footer({required this.arabic, required this.onNavigate});

  final bool arabic;
  final ValueChanged<String> onNavigate;

  @override
  Widget build(BuildContext context) {
    final links = <(String, Bi)>[
      ('/services', Ui.services),
      ('/approach', Ui.approach),
      ('/about', Ui.about),
      ('/contact', Ui.contact),
    ];
    return ColoredBox(
      color: C.footer,
      child: Frame(
        padding: const EdgeInsets.fromLTRB(24, 48, 24, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'CHANGE 2 EARN',
              style: TextStyle(
                fontFamily: kFont,
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.6,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              Ui.brandLine.t(arabic),
              style: const TextStyle(
                fontFamily: kFont,
                color: C.footerMuted,
                fontSize: 15,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 22),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                for (final link in links)
                  TextButton(
                    onPressed: () => onNavigate(link.$1),
                    style: TextButton.styleFrom(foregroundColor: Colors.white),
                    child: Text(
                      link.$2.t(arabic),
                      style: const TextStyle(
                        fontFamily: kFont,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 22),
            Text(
              '${ContactInfo.place.t(arabic)}  ·  ${ltr(ContactInfo.phoneDisplay)}  ·  ${ltr(ContactInfo.email)}',
              style: const TextStyle(
                fontFamily: kFont,
                color: C.footerMuted,
                fontSize: 13.5,
                height: 1.7,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              arabic
                  ? '© ${DateTime.now().year} Change 2 Earn'
                  : '© ${DateTime.now().year} Change 2 Earn',
              style: const TextStyle(
                fontFamily: kFont,
                color: C.footerMuted,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
