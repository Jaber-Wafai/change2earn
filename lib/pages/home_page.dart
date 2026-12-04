import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../data/content.dart';
import '../theme.dart';
import '../widgets/shell.dart';
import '../widgets/ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final arabic = isArabic(context);
    final wide = isWide(context);
    final viewport = MediaQuery.sizeOf(context).height;
    return SitePage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PageHero(
            minHeight: math.max(620, viewport * 0.86),
            kicker: arabic ? 'من الاستراتيجية إلى النمو' : 'FROM STRATEGY TO GROWTH',
            title: arabic
                ? 'نحوّل الاستراتيجية إلى نمو ملموس'
                : 'Strategy, turned into growth you can see',
            accent: arabic ? 'نمو ملموس' : 'growth you can see',
            lede: arabic
                ? 'نساعد الشركات على تحويل رؤيتها إلى استراتيجيات واضحة، وبياناتها إلى قرارات ذكية، وجهودها التسويقية والبيعية إلى نمو تجاري مستدام.'
                : 'We help companies turn vision into clear strategy, data into sound decisions, and marketing and sales effort into commercial growth that lasts.',
            actions: Wrap(
              spacing: 28,
              runSpacing: 8,
              children: [
                ArrowLink(
                  label: Ui.explore.t(arabic),
                  onPressed: () => go(context, '/services'),
                  color: C.cyan,
                ),
                ArrowLink(
                  label: Ui.talk.t(arabic),
                  onPressed: () => go(context, '/contact'),
                  color: Colors.white,
                ),
              ],
            ),
          ),
          _Positioning(arabic: arabic, wide: wide),
          _Figures(arabic: arabic, wide: wide),
          _How(arabic: arabic, wide: wide),
          _Practices(arabic: arabic),
          _Models(arabic: arabic, wide: wide),
        ],
      ),
    );
  }
}

class _Positioning extends StatelessWidget {
  const _Positioning({required this.arabic, required this.wide});

  final bool arabic;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final titleSize = wide ? 42.0 : 30.0;
    final copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Kicker(arabic ? 'موقعنا' : 'OUR POSITIONING'),
        const SizedBox(height: 16),
        LightHeadline(
          arabic
              ? 'في الأسواق المتغيرة، لا يكفي منتج جيد أو فريق مبيعات نشط.'
              : 'In a moving market, a good product or an active sales team is not enough.',
          emphasis: arabic ? 'لا يكفي' : 'not enough',
          size: titleSize,
        ),
        const SizedBox(height: 18),
        Text(
          arabic
              ? 'النجاح يحتاج فهمًا دقيقًا للسوق، واستراتيجية واضحة، وتنفيذًا منظمًا، وقياسًا مستمرًا للأداء. نؤمن أن كل قرار تسويقي يجب أن يخدم هدفًا واضحًا، وأن كل نشاط بيعي يجب أن يكون جزءًا من خطة نمو.'
              : 'Success needs a precise reading of the market, a clear strategy, organized execution, and continuous measurement. Every marketing decision should serve a clear goal, and every sales activity should sit inside a plan for growth.',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ],
    );

    final visual = const SizedBox(height: 420, child: _MarkPanel());

    return Band(
      child: wide
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(flex: 5, child: visual),
                const SizedBox(width: 64),
                Expanded(flex: 6, child: copy),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 260, child: _MarkPanel()),
                const SizedBox(height: 32),
                copy,
              ],
            ),
    );
  }
}

class _MarkPanel extends StatelessWidget {
  const _MarkPanel();

  @override
  Widget build(BuildContext context) {
    return const ColoredBox(
      color: C.navy,
      child: CustomPaint(
        painter: _MarkPainter(),
        child: SizedBox.expand(),
      ),
    );
  }
}

class _MarkPainter extends CustomPainter {
  const _MarkPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final glow = Paint()..color = C.blue;
    canvas.drawCircle(
      Offset(size.width * 0.72, size.height * 1.02),
      size.width * 0.72,
      glow,
    );

    final arc = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = const Color(0x33FFFFFF);
    final center = Offset(size.width * 0.5, size.height * 1.15);
    for (var i = 1; i <= 5; i++) {
      canvas.drawCircle(center, size.shortestSide * 0.16 * i, arc);
    }

    canvas.save();
    canvas.translate(size.width * 0.48, size.height * 0.46);
    for (var ring = 0; ring < 4; ring++) {
      final count = 5 + ring * 2;
      final radius = 26.0 + ring * 34;
      for (var i = 0; i < count; i++) {
        final angle = (i / count) * math.pi * 2 - 1.15;
        canvas.save();
        canvas.translate(
          math.cos(angle) * radius,
          math.sin(angle) * radius * 0.7,
        );
        canvas.rotate(math.pi / 4);
        final paint = Paint()
          ..color = Color.lerp(
            const Color(0xFF9EBEFF),
            C.cyan,
            ring / 3,
          )!.withValues(alpha: 0.9);
        canvas.drawRect(
          Rect.fromCenter(center: Offset.zero, width: 14, height: 14),
          paint,
        );
        canvas.restore();
      }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _Figures extends StatelessWidget {
  const _Figures({required this.arabic, required this.wide});

  final bool arabic;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final items = <(String, String)>[
      (
        services.length.toString().padLeft(2, '0'),
        arabic ? 'خدمات' : 'Services',
      ),
      (
        categories.length.toString().padLeft(2, '0'),
        arabic ? 'مجالات عمل' : 'Areas of work',
      ),
      (
        engagementPaths.length.toString().padLeft(2, '0'),
        arabic ? 'مسارات تعاون' : 'Engagement paths',
      ),
    ];

    final intro = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          arabic ? 'نطاق العمل' : 'Scope of the work',
          style: TextStyle(
            fontFamily: kFont,
            color: Colors.white,
            fontSize: wide ? 40 : 30,
            height: 1.25,
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          arabic
              ? 'خدمات محددة، مجالات مترابطة، ومسارات تُركَّب حسب الشركة. النطاق يُتفق مع كل عميل.'
              : 'Defined services, connected areas, and paths shaped to the company. The scope is agreed with each client.',
          style: TextStyle(
            fontFamily: kFont,
            color: Colors.white.withValues(alpha: 0.9),
            fontSize: 16,
            height: 1.65,
          ),
        ),
      ],
    );

    final figures = wide
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < items.length; i++)
                Expanded(
                  child: _Figure(
                    value: items[i].$1,
                    label: items[i].$2,
                    lined: i > 0,
                  ),
                ),
            ],
          )
        : Column(
            children: [
              for (final item in items)
                _Figure(value: item.$1, label: item.$2, lined: false),
            ],
          );

    return ColoredBox(
      color: C.blue,
      child: Frame(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 72),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            intro,
            const SizedBox(height: 48),
            figures,
          ],
        ),
      ),
    );
  }
}

class _Figure extends StatelessWidget {
  const _Figure({
    required this.value,
    required this.label,
    required this.lined,
  });

  final String value;
  final String label;
  final bool lined;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        border: BorderDirectional(
          start: lined
              ? BorderSide(color: Colors.white.withValues(alpha: 0.35))
              : BorderSide.none,
        ),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.only(
          start: lined ? 28 : 0,
          end: 16,
          bottom: 18,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: const TextStyle(
                fontFamily: kFont,
                color: Colors.white,
                fontSize: 64,
                height: 1,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              label,
              style: TextStyle(
                fontFamily: kFont,
                color: Colors.white.withValues(alpha: 0.9),
                fontSize: 15,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _How extends StatelessWidget {
  const _How({required this.arabic, required this.wide});

  final bool arabic;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final points = [
      arabic
          ? 'فهم علمي وتجاري لقطاع الأدوية والرعاية الصحية.'
          : 'A scientific and commercial reading of pharmaceuticals and healthcare.',
      arabic
          ? 'الجمع بين التسويق وإدارة المنتجات وتحليل المبيعات.'
          : 'Marketing, product management, and sales analysis in one view.',
      arabic
          ? 'التركيز على الأداء التجاري، لا على المظهر التسويقي وحده.'
          : 'Attention on commercial performance, not on the look of marketing alone.',
      arabic
          ? 'حلول عملية تناسب طبيعة السوق واحتياج كل شركة.'
          : 'Practical solutions fitted to the market and to each company.',
    ];

    return Band(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Kicker(arabic ? 'كيف نعمل' : 'HOW WE WORK'),
          const SizedBox(height: 16),
          SizedBox(
            width: 860,
            child: LightHeadline(
              arabic
                  ? 'ننظر إلى العمل من السوق والمنتج والتسويق والمبيعات معًا.'
                  : 'We look at the business across market, product, marketing, and sales.',
              emphasis: arabic
                  ? 'السوق والمنتج والتسويق والمبيعات'
                  : 'market, product, marketing, and sales',
              size: wide ? 40 : 30,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: 740,
            child: Text(
              arabic
                  ? 'لا نكتفي بتحديد ما يجب فعله. نساعد على فهم السبب، واختيار المسار، وتحديد مؤشرات القياس، وتطوير القرار بناءً على البيانات والنتائج.'
                  : 'We do not stop at what should be done. We help explain why, choose the path, set the measures, and improve decisions from data and results.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
          const SizedBox(height: 36),
          NumberedLines(lines: points),
        ],
      ),
    );
  }
}

class _Practices extends StatelessWidget {
  const _Practices({required this.arabic});

  final bool arabic;

  @override
  Widget build(BuildContext context) {
    final wide = isWide(context);
    return Band(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Kicker(arabic ? 'الخدمات' : 'SERVICES'),
          const SizedBox(height: 16),
          LightHeadline(
            arabic
                ? 'من التخطيط إلى الأداء، ومن الفرصة إلى النتيجة.'
                : 'From planning to performance, and from opportunity to result.',
            emphasis: arabic ? 'النتيجة' : 'result',
            size: wide ? 40 : 30,
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: 680,
            child: Text(
              arabic
                  ? 'أربعة مجالات مترابطة. كل خدمة لها صفحة توضح ما نقدمه، ولمن تناسبه، وما الذي يخرج به العميل.'
                  : 'Four connected areas. Each service has its own page: what we do, who it is for, and what the client leaves with.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
          const SizedBox(height: 28),
          for (final category in categories)
            _AreaRow(category: category, arabic: arabic),
          const SizedBox(height: 8),
          ArrowLink(
            label: Ui.allServices.t(arabic),
            onPressed: () => go(context, '/services'),
          ),
        ],
      ),
    );
  }
}

class _AreaRow extends StatelessWidget {
  const _AreaRow({required this.category, required this.arabic});

  final Category category;
  final bool arabic;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => go(context, '/services'),
      child: Container(
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: C.line)),
        ),
        padding: const EdgeInsets.symmetric(vertical: 22),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 52,
              child: Text(
                category.number,
                style: const TextStyle(
                  fontFamily: kFont,
                  color: C.blue,
                  fontSize: 16,
                  height: 1.5,
                ),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.title.t(arabic),
                    style: TextStyle(
                      fontFamily: kFont,
                      fontSize: MediaQuery.sizeOf(context).width < 720 ? 20 : 26,
                      height: 1.35,
                      color: C.navy,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    category.summary.t(arabic),
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Icon(
              Icons.arrow_forward,
              color: C.blue,
              size: 20,
              textDirection: Directionality.of(context),
            ),
          ],
        ),
      ),
    );
  }
}

class _Models extends StatelessWidget {
  const _Models({required this.arabic, required this.wide});

  final bool arabic;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    return Band(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Kicker(arabic ? 'نقطة البداية' : 'WHERE WE START'),
          const SizedBox(height: 16),
          LightHeadline(
            arabic
                ? 'لا نبيع حزمة واحدة لكل الشركات.'
                : 'We do not sell one package to every company.',
            size: wide ? 40 : 30,
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: 740,
            child: Text(
              arabic
                  ? 'نبدأ بفهم نموذج العمل ومرحلة النضج، ثم نبني الحل المناسب. هذه أربع صور تحليلية تساعدنا على التصميم، وليست تصنيفًا رسميًا للقطاع.'
                  : 'We start by understanding the business model and how mature the company is, then we design what fits. These four pictures are an analytical aid, not an official industry classification.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
          const SizedBox(height: 28),
          _ModelGrid(arabic: arabic, wide: wide),
          const SizedBox(height: 8),
          ArrowLink(
            label: Ui.readApproach.t(arabic),
            onPressed: () => go(context, '/approach'),
          ),
        ],
      ),
    );
  }
}

class _ModelGrid extends StatelessWidget {
  const _ModelGrid({required this.arabic, required this.wide});

  final bool arabic;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final cards = [
      for (final model in businessModels)
        _ModelTile(model: model, arabic: arabic),
    ];
    if (!wide) {
      return Column(
        children: [
          for (final card in cards) ...[
            card,
            const Divider(height: 1, thickness: 1, color: C.line),
          ],
        ],
      );
    }
    return Column(
      children: [
        const Divider(height: 1, thickness: 1, color: C.line),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: cards[0]),
            const SizedBox(width: 32),
            Expanded(child: cards[1]),
          ],
        ),
        const Divider(height: 1, thickness: 1, color: C.line),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: cards[2]),
            const SizedBox(width: 32),
            Expanded(child: cards[3]),
          ],
        ),
        const Divider(height: 1, thickness: 1, color: C.line),
      ],
    );
  }
}

class _ModelTile extends StatelessWidget {
  const _ModelTile({required this.model, required this.arabic});

  final ModelCard model;
  final bool arabic;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            model.code,
            style: const TextStyle(
              fontFamily: kFont,
              color: C.blue,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            model.name.t(arabic),
            style: const TextStyle(
              fontFamily: kFont,
              fontSize: 22,
              height: 1.35,
              color: C.navy,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            model.nature.t(arabic),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
