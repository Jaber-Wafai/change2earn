import 'package:flutter/material.dart';

import '../data/content.dart';
import '../locale.dart';
import '../theme.dart';
import '../widgets/shell.dart';
import '../widgets/ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final arabic = isArabic(context);
    final wide = isWide(context);
    return SitePage(
      child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Hero(arabic: arabic, wide: wide),
        const SectionGap(height: 28),
        _Belief(arabic: arabic),
        const SectionGap(),
        _Practices(arabic: arabic, wide: wide),
        const SectionGap(),
        _Why(arabic: arabic, wide: wide),
        const SectionGap(),
        _Models(arabic: arabic, wide: wide),
        const SectionGap(),
        _Close(arabic: arabic),
        const SectionGap(height: 72),
      ],
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.arabic, required this.wide});
  final bool arabic;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final titleSize = wide ? 48.0 : 34.0;
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Kicker('FROM STRATEGY TO GROWTH'),
        const SizedBox(height: 16),
        Text(
          arabic
              ? 'نحوّل الاستراتيجية إلى نمو ملموس'
              : 'Strategy, turned into growth you can see',
          style: TextStyle(
            fontFamily: kFont,
            fontSize: titleSize,
            height: 1.35,
            fontWeight: FontWeight.w600,
            color: C.ink,
          ),
        ),
        const SizedBox(height: 18),
        Text(
          arabic
              ? 'نساعد الشركات على تحويل رؤيتها إلى استراتيجيات واضحة، وبياناتها إلى قرارات ذكية، وجهودها التسويقية والبيعية إلى نمو تجاري مستدام.'
              : 'We help companies turn vision into clear strategy, data into sound decisions, and marketing and sales effort into commercial growth that lasts.',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: C.muted),
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            PrimaryButton(
              label: Ui.explore.t(arabic),
              onPressed: () => go(context, '/services'),
            ),
            QuietButton(
              label: Ui.talk.t(arabic),
              onPressed: () => go(context, '/contact'),
            ),
          ],
        ),
      ],
    );

    final panel = const _PracticePanel();

    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFE7EEF6), C.bg],
          stops: [0, 0.72],
        ),
      ),
      child: Frame(
        padding: const EdgeInsets.fromLTRB(24, 64, 24, 36),
        child: wide
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(flex: 6, child: text),
                  const SizedBox(width: 48),
                  Expanded(flex: 5, child: panel),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  text,
                  const SizedBox(height: 32),
                  panel,
                ],
              ),
      ),
    );
  }
}

class _PracticePanel extends StatelessWidget {
  const _PracticePanel();

  @override
  Widget build(BuildContext context) {
    final arabic = isArabic(context);
    return Paper(
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset('assets/brand/mark.png', height: 42),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  arabic ? 'مجالات العمل' : 'Areas of work',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          for (final category in categories) ...[
            const Divider(height: 22),
            InkWell(
              onTap: () => go(context, '/services'),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 32,
                      child: Text(
                        category.number,
                        style: const TextStyle(
                          fontFamily: kFont,
                          color: C.accent,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            category.title.t(arabic),
                            style: const TextStyle(
                              fontFamily: kFont,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              height: 1.45,
                              color: C.ink,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            category.summary.t(arabic),
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

class _Belief extends StatelessWidget {
  const _Belief({required this.arabic});
  final bool arabic;

  @override
  Widget build(BuildContext context) {
    return Frame(
      maxWidth: 820,
      child: Text(
        arabic
            ? 'في الأسواق المتغيرة، لا يكفي منتج جيد أو فريق مبيعات نشط. النجاح يحتاج فهمًا دقيقًا للسوق، واستراتيجية واضحة، وتنفيذًا منظمًا، وقياسًا مستمرًا للأداء. نؤمن أن كل قرار تسويقي يجب أن يخدم هدفًا واضحًا، وأن كل نشاط بيعي يجب أن يكون جزءًا من خطة نمو.'
            : 'In a moving market, a good product or an active sales team is not enough. Success needs a precise reading of the market, a clear strategy, organized execution, and continuous measurement. Every marketing decision should serve a clear goal, and every sales activity should sit inside a plan for growth.',
        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
          fontWeight: FontWeight.w500,
          height: 1.6,
          color: C.ink,
        ),
      ),
    );
  }
}

class _Practices extends StatelessWidget {
  const _Practices({required this.arabic, required this.wide});
  final bool arabic;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    return Frame(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Kicker(arabic ? 'الخدمات' : 'SERVICES'),
          const SizedBox(height: 10),
          Text(
            arabic
                ? 'من التخطيط إلى الأداء، ومن الفرصة إلى النتيجة'
                : 'From planning to performance, and from opportunity to result',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: 680,
            child: Text(
              arabic
                  ? 'أربع مجالات مترابطة. كل خدمة لها صفحة توضح ما نقدمه، ولمن تناسبه، وما الذي يخرج به العميل.'
                  : 'Four connected areas. Each service has its own page: what we do, who it is for, and what the client leaves with.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          const SizedBox(height: 28),
          _Grid(
            count: wide ? 2 : 1,
            children: [
              for (final category in categories)
                _CategoryCard(category: category, arabic: arabic),
            ],
          ),
          const SizedBox(height: 8),
          TextLink(
            label: Ui.allServices.t(arabic),
            onPressed: () => go(context, '/services'),
          ),
        ],
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.category, required this.arabic});
  final Category category;
  final bool arabic;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => go(context, '/services'),
      borderRadius: BorderRadius.circular(16),
      child: Paper(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              category.number,
              style: const TextStyle(
                fontFamily: kFont,
                color: C.accent,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              category.title.t(arabic),
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              category.summary.t(arabic),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}

class _Why extends StatelessWidget {
  const _Why({required this.arabic, required this.wide});
  final bool arabic;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final points = [
      Bi(
        'فهم علمي وتجاري لقطاع الأدوية والرعاية الصحية.',
        'A scientific and commercial reading of pharmaceuticals and healthcare.',
      ),
      Bi(
        'الجمع بين التسويق وإدارة المنتجات وتحليل المبيعات.',
        'Marketing, product management, and sales analysis in one view.',
      ),
      Bi(
        'التركيز على الأداء التجاري، لا على المظهر التسويقي وحده.',
        'Attention on commercial performance, not on the look of marketing alone.',
      ),
      Bi(
        'حلول عملية تناسب طبيعة السوق واحتياج كل شركة.',
        'Practical solutions fitted to the market and to each company.',
      ),
    ];
    return Frame(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Kicker(arabic ? 'لماذا Change 2 Earn' : 'WHY CHANGE 2 EARN'),
          const SizedBox(height: 10),
          Text(
            arabic
                ? 'ننظر إلى العمل من السوق والمنتج والتسويق والمبيعات معًا'
                : 'We look at the business across market, product, marketing, and sales',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: 740,
            child: Text(
              arabic
                  ? 'لا نكتفي بتحديد ما يجب فعله. نساعد على فهم السبب، واختيار المسار، وتحديد مؤشرات القياس، وتطوير القرار بناءً على البيانات والنتائج.'
                  : 'We do not stop at what should be done. We help explain why, choose the path, set the measures, and improve decisions from data and results.',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: C.muted),
            ),
          ),
          const SizedBox(height: 28),
          _Grid(
            count: wide ? 2 : 1,
            children: [
              for (var i = 0; i < points.length; i++)
                Paper(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '0${i + 1}',
                        style: const TextStyle(
                          fontFamily: kFont,
                          color: C.accent,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          points[i].t(arabic),
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                            height: 1.6,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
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
    return ColoredBox(
      color: C.paper,
      child: Frame(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 72),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Kicker(arabic ? 'نقطة البداية' : 'WHERE WE START'),
            const SizedBox(height: 10),
            Text(
              arabic
                  ? 'لا نبيع حزمة واحدة لكل الشركات'
                  : 'We do not sell one package to every company',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: 740,
              child: Text(
                arabic
                    ? 'نبدأ بفهم نموذج العمل ومرحلة النضج، ثم نبني الحل المناسب. هذه أربع صور تحليلية تساعدنا على التصميم، وليست تصنيفًا رسميًا للقطاع.'
                    : 'We start by understanding the business model and how mature the company is, then we design what fits. These four pictures are an analytical aid, not an official industry classification.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            const SizedBox(height: 28),
            _Grid(
              count: wide ? 2 : 1,
              children: [
                for (final model in businessModels)
                  DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: C.line),
                      color: C.bg,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            model.code,
                            style: const TextStyle(
                              fontFamily: kFont,
                              color: C.accent,
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            model.name.t(arabic),
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            model.nature.t(arabic),
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            TextLink(
              label: Ui.readApproach.t(arabic),
              onPressed: () => go(context, '/approach'),
            ),
          ],
        ),
      ),
    );
  }
}

class _Close extends StatelessWidget {
  const _Close({required this.arabic});
  final bool arabic;

  @override
  Widget build(BuildContext context) {
    return Frame(
      child: Paper(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 36),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              arabic ? 'لنبدأ رحلة النمو معًا' : 'Let us start the growth conversation',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: 720,
              child: Text(
                arabic
                    ? 'سواء كنت تستعد لإطلاق منتج، أو لتوسيع حصتك، أو لتحسين أداء فريق المبيعات، نساعدك على تحديد الفرصة وبناء المسار.'
                    : 'Whether you are preparing a launch, widening your share, or improving the sales team, we help you name the opportunity and build the path.',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: C.muted),
              ),
            ),
            const SizedBox(height: 22),
            PrimaryButton(
              label: Ui.talk.t(arabic),
              onPressed: () => go(context, '/contact'),
            ),
          ],
        ),
      ),
    );
  }
}

class _Grid extends StatelessWidget {
  const _Grid({required this.count, required this.children});
  final int count;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    if (count == 1) {
      return Column(
        children: [
          for (final child in children) ...[
            child,
            const SizedBox(height: 14),
          ],
        ],
      );
    }
    return LayoutBuilder(
      builder: (context, constraints) {
        const gap = 14.0;
        final width = (constraints.maxWidth - gap * (count - 1)) / count;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final child in children) SizedBox(width: width, child: child),
          ],
        );
      },
    );
  }
}
