import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../locale.dart';
import '../theme.dart';

double headerHeight(BuildContext context) =>
    MediaQuery.paddingOf(context).top + 76;

bool isWide(BuildContext context) => MediaQuery.sizeOf(context).width >= 980;

bool isArabic(BuildContext context) => LocaleScope.of(context).arabic;

void go(BuildContext context, String path) => context.go(path);

class Frame extends StatelessWidget {
  const Frame({
    super.key,
    required this.child,
    this.maxWidth = 1180,
    this.padding = const EdgeInsets.symmetric(horizontal: 28),
  });

  final Widget child;
  final double maxWidth;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: child,
        ),
      ),
    );
  }
}

class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.onDark = false, this.height = 34});

  final bool onDark;
  final double height;

  @override
  Widget build(BuildContext context) {
    final image = Image.asset(
      'assets/brand/mark.png',
      height: height,
      filterQuality: FilterQuality.high,
    );
    if (!onDark) return image;
    return ColorFiltered(
      colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
      child: image,
    );
  }
}

class Kicker extends StatelessWidget {
  const Kicker(this.text, {super.key, this.onDark = false});

  final String text;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final latin = RegExp('[A-Za-z]').hasMatch(text);
    return Text(
      text,
      style: TextStyle(
        fontFamily: kFont,
        fontSize: 13,
        fontWeight: FontWeight.w500,
        height: 1.4,
        letterSpacing: latin ? 1.6 : 0,
        color: onDark ? Colors.white : C.navy,
      ),
    );
  }
}

class LightHeadline extends StatelessWidget {
  const LightHeadline(
    this.text, {
    super.key,
    this.emphasis,
    this.size = 40,
  });

  final String text;
  final String? emphasis;
  final double size;

  @override
  Widget build(BuildContext context) {
    final base = TextStyle(
      fontFamily: kFont,
      fontSize: size,
      height: 1.28,
      fontWeight: FontWeight.w400,
      color: C.navy,
    );
    final mark = emphasis;
    if (mark == null || mark.isEmpty || !text.contains(mark)) {
      return Text(text, style: base);
    }
    final index = text.indexOf(mark);
    return Text.rich(
      TextSpan(
        style: base,
        children: [
          TextSpan(text: text.substring(0, index)),
          TextSpan(text: mark, style: const TextStyle(color: C.blue)),
          TextSpan(text: text.substring(index + mark.length)),
        ],
      ),
    );
  }
}

class PageHero extends StatelessWidget {
  const PageHero({
    super.key,
    required this.kicker,
    required this.title,
    this.accent,
    this.lede,
    this.actions,
    this.minHeight = 480,
  });

  final String kicker;
  final String title;
  final String? accent;
  final String? lede;
  final Widget? actions;
  final double minHeight;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final large = minHeight >= 560;
    final titleSize = large
        ? (width >= 1100 ? 64.0 : width >= 720 ? 46.0 : 34.0)
        : (width >= 1100 ? 48.0 : width >= 720 ? 38.0 : 30.0);

    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(0, 1.05),
          radius: 1.25,
          colors: [C.blue, C.navy],
        ),
      ),
      child: CustomPaint(
        painter: const _ArcPainter(),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: minHeight),
          child: Padding(
            padding: EdgeInsets.fromLTRB(0, headerHeight(context) + 28, 0, 64),
            child: Frame(
              child: Align(
                alignment: AlignmentDirectional.bottomStart,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 960),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Kicker(kicker, onDark: true),
                      const SizedBox(height: 18),
                      _AccentLine(
                        text: title,
                        accent: accent,
                        size: titleSize,
                        color: Colors.white,
                        accentColor: C.cyan,
                      ),
                      if (lede != null) ...[
                        const SizedBox(height: 22),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 680),
                          child: Text(
                            lede!,
                            style: TextStyle(
                              fontFamily: kFont,
                              fontSize: width < 720 ? 16 : 18,
                              height: 1.65,
                              color: Colors.white.withValues(alpha: 0.88),
                            ),
                          ),
                        ),
                      ],
                      if (actions != null) ...[
                        const SizedBox(height: 28),
                        actions!,
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AccentLine extends StatelessWidget {
  const _AccentLine({
    required this.text,
    required this.size,
    required this.color,
    required this.accentColor,
    this.accent,
  });

  final String text;
  final String? accent;
  final double size;
  final Color color;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final base = TextStyle(
      fontFamily: kFont,
      fontSize: size,
      height: 1.18,
      fontWeight: FontWeight.w400,
      color: color,
    );
    final mark = accent;
    if (mark == null || mark.isEmpty || !text.contains(mark)) {
      return Text(text, style: base);
    }
    final index = text.indexOf(mark);
    return Text.rich(
      TextSpan(
        style: base,
        children: [
          TextSpan(text: text.substring(0, index)),
          TextSpan(text: mark, style: TextStyle(color: accentColor)),
          TextSpan(text: text.substring(index + mark.length)),
        ],
      ),
    );
  }
}

class _ArcPainter extends CustomPainter {
  const _ArcPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1
      ..color = const Color(0x2EFFFFFF);
    final center = Offset(size.width * 0.62, size.height * 1.18);
    for (var i = 1; i <= 6; i++) {
      canvas.drawCircle(center, size.shortestSide * 0.18 * i, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class ArrowLink extends StatelessWidget {
  const ArrowLink({
    super.key,
    required this.label,
    required this.onPressed,
    this.color = C.blue,
    this.size = 16,
  });

  final String label;
  final VoidCallback onPressed;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                fontFamily: kFont,
                fontSize: size,
                fontWeight: FontWeight.w500,
                color: color,
                height: 1.3,
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              Icons.arrow_forward,
              size: size + 2,
              color: color,
              textDirection: Directionality.of(context),
            ),
          ],
        ),
      ),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: C.blue,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 18),
        shape: const RoundedRectangleBorder(),
        textStyle: const TextStyle(
          fontFamily: kFont,
          fontSize: 15,
          fontWeight: FontWeight.w500,
          height: 1.2,
        ),
      ),
      child: Text(label),
    );
  }
}

class QuietButton extends StatelessWidget {
  const QuietButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: C.navy,
        side: const BorderSide(color: C.navy),
        padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 18),
        shape: const RoundedRectangleBorder(),
        textStyle: const TextStyle(
          fontFamily: kFont,
          fontSize: 15,
          fontWeight: FontWeight.w500,
          height: 1.2,
        ),
      ),
      child: Text(label),
    );
  }
}

class TextLink extends StatelessWidget {
  const TextLink({super.key, required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ArrowLink(label: label, onPressed: onPressed);
  }
}

class Band extends StatelessWidget {
  const Band({
    super.key,
    required this.child,
    this.color = C.ice,
    this.padding = const EdgeInsets.symmetric(horizontal: 28, vertical: 88),
  });

  final Widget child;
  final Color color;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: color,
      child: Frame(padding: padding, child: child),
    );
  }
}

class Paper extends StatelessWidget {
  const Paper({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
  });

  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border.fromBorderSide(BorderSide(color: C.line)),
      ),
      child: Padding(padding: padding, child: child),
    );
  }
}

class BulletList extends StatelessWidget {
  const BulletList({super.key, required this.items});

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final item in items) ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.only(top: 12),
                width: 18,
                height: 1.5,
                color: C.blue,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(item, style: Theme.of(context).textTheme.bodyLarge),
              ),
            ],
          ),
          const SizedBox(height: 14),
        ],
      ],
    );
  }
}

class NumberedLines extends StatelessWidget {
  const NumberedLines({super.key, required this.lines});

  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context).width < 720 ? 18.0 : 24.0;
    return Column(
      children: [
        for (var i = 0; i < lines.length; i++) ...[
          const Divider(height: 1, thickness: 1, color: C.line),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 22),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 52,
                  child: Text(
                    (i + 1).toString().padLeft(2, '0'),
                    style: const TextStyle(
                      fontFamily: kFont,
                      fontSize: 16,
                      height: 1.5,
                      color: C.blue,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    lines[i],
                    style: TextStyle(
                      fontFamily: kFont,
                      fontSize: size,
                      height: 1.45,
                      color: C.navy,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        const Divider(height: 1, thickness: 1, color: C.line),
      ],
    );
  }
}

class FoldEntry {
  const FoldEntry({
    required this.number,
    required this.title,
    required this.body,
  });

  final String number;
  final String title;
  final String body;
}

class FoldList extends StatefulWidget {
  const FoldList({super.key, required this.entries});

  final List<FoldEntry> entries;

  @override
  State<FoldList> createState() => _FoldListState();
}

class _FoldListState extends State<FoldList> {
  int? _open;

  @override
  Widget build(BuildContext context) {
    final titleSize = MediaQuery.sizeOf(context).width < 720 ? 20.0 : 28.0;
    return Column(
      children: [
        for (var i = 0; i < widget.entries.length; i++) ...[
          const Divider(height: 1, thickness: 1, color: C.line),
          InkWell(
            onTap: () => setState(() => _open = _open == i ? null : i),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 52,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            widget.entries[i].number,
                            style: const TextStyle(
                              fontFamily: kFont,
                              fontSize: 16,
                              color: C.blue,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          widget.entries[i].title,
                          style: TextStyle(
                            fontFamily: kFont,
                            fontSize: titleSize,
                            height: 1.35,
                            color: C.navy,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Icon(
                        _open == i ? Icons.remove : Icons.add,
                        color: C.blue,
                        size: 22,
                      ),
                    ],
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 200),
                    alignment: AlignmentDirectional.topStart,
                    curve: Curves.easeOut,
                    child: _open == i
                        ? Padding(
                            padding: const EdgeInsetsDirectional.only(
                              start: 52,
                              top: 14,
                            ),
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 760),
                              child: Text(
                                widget.entries[i].body,
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                            ),
                          )
                        : const SizedBox(width: double.infinity),
                  ),
                ],
              ),
            ),
          ),
        ],
        const Divider(height: 1, thickness: 1, color: C.line),
      ],
    );
  }
}
