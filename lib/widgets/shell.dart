import 'package:flutter/material.dart';

import '../data/content.dart';
import '../locale.dart';
import '../theme.dart';
import 'ui.dart';

class ShellScope extends InheritedWidget {
  const ShellScope({
    super.key,
    required this.setScrolled,
    required super.child,
  });

  final ValueChanged<bool> setScrolled;

  static ShellScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<ShellScope>();
    assert(scope != null, 'ShellScope is missing');
    return scope!;
  }

  @override
  bool updateShouldNotify(ShellScope oldWidget) => false;
}

class SiteShell extends StatefulWidget {
  const SiteShell({super.key, required this.path, required this.child});

  final String path;
  final Widget child;

  @override
  State<SiteShell> createState() => _SiteShellState();
}

class _SiteShellState extends State<SiteShell> {
  bool _menu = false;
  bool _scrolled = false;

  @override
  void didUpdateWidget(SiteShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.path != widget.path) {
      _menu = false;
      _scrolled = false;
    }
  }

  void _setScrolled(bool value) {
    if (_scrolled == value) return;
    setState(() => _scrolled = value);
  }

  bool _active(String item) {
    if (item == '/') return widget.path == '/';
    return widget.path == item || widget.path.startsWith('$item/');
  }

  @override
  Widget build(BuildContext context) {
    final arabic = isArabic(context);
    final wide = MediaQuery.sizeOf(context).width >= 1080;
    final onDark = !_scrolled && !_menu;

    return ShellScope(
      setScrolled: _setScrolled,
      child: Scaffold(
        backgroundColor: C.ice,
        body: Stack(
          children: [
            Positioned.fill(child: widget.child),
            if (_menu)
              Positioned(
                top: headerHeight(context),
                left: 0,
                right: 0,
                bottom: 0,
                child: _Menu(
                  arabic: arabic,
                  active: _active,
                  onNavigate: (path) {
                    setState(() => _menu = false);
                    go(context, path);
                  },
                ),
              ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: _Nav(
                arabic: arabic,
                wide: wide,
                onDark: onDark,
                menuOpen: _menu,
                active: _active,
                onToggle: () => setState(() => _menu = !_menu),
                onNavigate: (path) {
                  setState(() => _menu = false);
                  go(context, path);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SitePage extends StatefulWidget {
  const SitePage({super.key, required this.child});

  final Widget child;

  @override
  State<SitePage> createState() => _SitePageState();
}

class _SitePageState extends State<SitePage> {
  final ScrollController _controller = ScrollController();

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onScroll);
  }

  @override
  void dispose() {
    _controller.removeListener(_onScroll);
    _controller.dispose();
    super.dispose();
  }

  void _onScroll() {
    ShellScope.of(context).setScrolled(_controller.offset > 8);
  }

  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      controller: _controller,
      child: SingleChildScrollView(
        controller: _controller,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            widget.child,
            _Footer(arabic: isArabic(context)),
          ],
        ),
      ),
    );
  }
}

class _Nav extends StatelessWidget {
  const _Nav({
    required this.arabic,
    required this.wide,
    required this.onDark,
    required this.menuOpen,
    required this.active,
    required this.onToggle,
    required this.onNavigate,
  });

  final bool arabic;
  final bool wide;
  final bool onDark;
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
      ('/contact', Ui.contact),
    ];
    final color = onDark ? Colors.white : C.navy;
    final showWord = MediaQuery.sizeOf(context).width >= 560;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      color: onDark ? Colors.transparent : Colors.white,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: onDark ? Colors.transparent : C.line,
            ),
          ),
        ),
        child: SizedBox(
          height: headerHeight(context),
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              18,
              MediaQuery.paddingOf(context).top,
              22,
              0,
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: onToggle,
                  icon: Icon(menuOpen ? Icons.close : Icons.menu),
                  color: color,
                  tooltip: arabic ? 'القائمة' : 'Menu',
                ),
                InkWell(
                  onTap: () => onNavigate('/'),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      BrandMark(onDark: onDark, height: 32),
                      if (showWord) ...[
                        const SizedBox(width: 10),
                        Text(
                          'Change 2 Earn',
                          maxLines: 1,
                          softWrap: false,
                          style: TextStyle(
                            fontFamily: kFont,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: color,
                            height: 1.1,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const Spacer(),
                if (wide)
                  for (final item in items)
                    _NavLink(
                      label: item.$2.t(arabic),
                      selected: active(item.$1),
                      onDark: onDark,
                      onTap: () => onNavigate(item.$1),
                    ),
                if (wide) const SizedBox(width: 8),
                _LangSwitch(onDark: onDark),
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
    required this.onDark,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool onDark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected
        ? (onDark ? C.cyan : C.blue)
        : (onDark ? Colors.white : C.navy);
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        foregroundColor: color,
        backgroundColor: Colors.transparent,
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        shape: const RoundedRectangleBorder(),
        textStyle: const TextStyle(
          fontFamily: kFont,
          fontSize: 15.5,
          fontWeight: FontWeight.w400,
        ),
      ),
      child: Text(label),
    );
  }
}

class _LangSwitch extends StatelessWidget {
  const _LangSwitch({required this.onDark});

  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final controller = LocaleScope.of(context);
    final idle = onDark ? Colors.white.withValues(alpha: 0.72) : C.muted;
    final active = onDark ? C.cyan : C.blue;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _LangText(
          label: 'عربي',
          color: controller.arabic ? active : idle,
          onTap: () => controller.useArabic(true),
        ),
        Container(
          width: 1,
          height: 14,
          margin: const EdgeInsets.symmetric(horizontal: 8),
          color: onDark ? Colors.white54 : C.line,
        ),
        _LangText(
          label: 'EN',
          color: controller.arabic ? idle : active,
          onTap: () => controller.useArabic(false),
        ),
      ],
    );
  }
}

class _LangText extends StatelessWidget {
  const _LangText({
    required this.label,
    required this.color,
    required this.onTap,
  });

  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 8),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: kFont,
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: color,
          ),
        ),
      ),
    );
  }
}

class _Menu extends StatelessWidget {
  const _Menu({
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
    return ColoredBox(
      color: Colors.white,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(28, 12, 28, 40),
        children: [
          for (final item in items)
            InkWell(
              onTap: () => onNavigate(item.$1),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  item.$2.t(arabic),
                  style: TextStyle(
                    fontFamily: kFont,
                    fontSize: 32,
                    height: 1.25,
                    fontWeight: FontWeight.w400,
                    color: active(item.$1) ? C.blue : C.navy,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer({required this.arabic});

  final bool arabic;

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 800;
    final tiles = [
      _CtaTile(
        title: arabic ? 'الخدمات' : 'Services',
        body: arabic
            ? 'تسع خدمات في أربعة مجالات. التفاصيل، والمخرج، وحدود النطاق في صفحة كل خدمة.'
            : 'Nine services in four areas. The detail, the outcome, and the limits of scope live on each service page.',
        action: Ui.allServices.t(arabic),
        onTap: () => go(context, '/services'),
      ),
      _CtaTile(
        title: arabic ? 'تواصل' : 'Contact',
        body: arabic
            ? 'مشروع أو سؤال؟ اكتبوا باختصار عن الشركة وما الذي تريدون تحسينه.'
            : 'A project or a question? Write briefly about the company and what you want to improve.',
        action: Ui.talk.t(arabic),
        onTap: () => go(context, '/contact'),
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ColoredBox(
          color: Colors.white,
          child: Frame(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: wide
                ? IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(child: tiles[0]),
                        const ColoredBox(
                          color: C.line,
                          child: SizedBox(width: 1),
                        ),
                        Expanded(child: tiles[1]),
                      ],
                    ),
                  )
                : Column(
                    children: [
                      tiles[0],
                      const Divider(height: 1, thickness: 1, color: C.line),
                      tiles[1],
                    ],
                  ),
          ),
        ),
        ColoredBox(
          color: C.navy,
          child: Frame(
            padding: EdgeInsets.fromLTRB(
              28,
              56,
              28,
              28 + MediaQuery.paddingOf(context).bottom,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const BrandMark(onDark: true, height: 36),
                const SizedBox(height: 16),
                const Text(
                  'Change 2 Earn',
                  style: TextStyle(
                    fontFamily: kFont,
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  Ui.brandLine.t(arabic),
                  style: const TextStyle(
                    fontFamily: kFont,
                    color: C.footerMuted,
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 28),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    for (final link in <(String, Bi)>[
                      ('/services', Ui.services),
                      ('/approach', Ui.approach),
                      ('/about', Ui.about),
                      ('/contact', Ui.contact),
                    ])
                      TextButton(
                        onPressed: () => go(context, link.$1),
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 0,
                            vertical: 8,
                          ),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Padding(
                          padding: const EdgeInsetsDirectional.only(end: 18),
                          child: Text(
                            link.$2.t(arabic),
                            style: const TextStyle(
                              fontFamily: kFont,
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 28),
                Wrap(
                  spacing: 18,
                  runSpacing: 8,
                  children: [
                    Text(
                      ContactInfo.place.t(arabic),
                      style: const TextStyle(
                        fontFamily: kFont,
                        color: C.footerMuted,
                        fontSize: 14,
                        height: 1.6,
                      ),
                    ),
                    Text(
                      ltr(ContactInfo.phoneDisplay),
                      style: const TextStyle(
                        fontFamily: kFont,
                        color: C.footerMuted,
                        fontSize: 14,
                        height: 1.6,
                      ),
                    ),
                    Text(
                      ltr(ContactInfo.email),
                      style: const TextStyle(
                        fontFamily: kFont,
                        color: C.footerMuted,
                        fontSize: 14,
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                Text(
                  '© ${DateTime.now().year} Change 2 Earn',
                  style: const TextStyle(
                    fontFamily: kFont,
                    color: C.footerMuted,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _CtaTile extends StatelessWidget {
  const _CtaTile({
    required this.title,
    required this.body,
    required this.action,
    required this.onTap,
  });

  final String title;
  final String body;
  final String action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontFamily: kFont,
              fontSize: 32,
              height: 1.25,
              fontWeight: FontWeight.w400,
              color: C.navy,
            ),
          ),
          const SizedBox(height: 12),
          Text(body, style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 18),
          ArrowLink(label: action, onPressed: onTap),
        ],
      ),
    );
  }
}
