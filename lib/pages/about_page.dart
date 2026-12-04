import 'package:flutter/material.dart';

import '../theme.dart';
import '../widgets/shell.dart';
import '../widgets/ui.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final arabic = isArabic(context);
    final wide = isWide(context);
    final points = arabic
        ? const [
            'فهم علمي وتجاري لقطاع الأدوية والرعاية الصحية.',
            'الجمع بين التسويق وإدارة المنتجات وتحليل المبيعات.',
            'التركيز على الأداء التجاري، لا على المظهر وحده.',
            'حلول عملية تتناسب مع السوق ومع كل شركة على حدة.',
          ]
        : const [
            'A scientific and commercial understanding of pharmaceuticals and healthcare.',
            'Marketing, product management, and sales analysis held together.',
            'A focus on commercial performance, not on appearance alone.',
            'Practical solutions fitted to the market and to each company.',
          ];

    return SitePage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PageHero(
            kicker: arabic ? 'من نحن' : 'WHO WE ARE',
            title: arabic
                ? 'وكالة استشارات وتسويق ونمو تجاري.'
                : 'A consultancy for strategy, marketing, and commercial growth.',
            accent: arabic ? 'نمو تجاري' : 'commercial growth',
          ),
          Band(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LightHeadline(
                  arabic
                      ? 'نعمل مع شركات الأدوية والمكمّلات، من المنتج إلى الميدان.'
                      : 'We work with pharmaceutical and supplement companies, from the product to the field.',
                  emphasis: arabic ? 'من المنتج إلى الميدان' : 'from the product to the field',
                  size: wide ? 40 : 30,
                ),
                const SizedBox(height: 20),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 760),
                  child: Text(
                    arabic
                        ? 'Change 2 Earn وكالة متخصصة في دعم الشركات لتطوير منتجاتها، وتعزيز حضورها في الأسواق، ورفع كفاءة فرق المبيعات، وبناء استراتيجيات تسويقية قائمة على فهم السوق والبيانات.'
                        : 'Change 2 Earn supports companies as they develop products, strengthen their presence in the market, raise the capability of sales teams, and build marketing strategy from market understanding and data.',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
                const SizedBox(height: 16),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 760),
                  child: Text(
                    arabic
                        ? 'من استراتيجية المنتج والعلامة، إلى الميدان، إلى هيكل المكتب العلمي وفريق المبيعات، إلى السياسات والحملات.'
                        : 'From product and brand strategy, to the field, to the scientific office and the sales force, to policies and campaigns.',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
                const SizedBox(height: 48),
                Kicker(arabic ? 'ما الذي يميّز العمل' : 'WHAT DISTINGUISHES THE WORK'),
                const SizedBox(height: 18),
                NumberedLines(lines: points),
                const SizedBox(height: 36),
                Text(
                  arabic
                      ? 'Change 2 Earn — استراتيجية أوضح، أداء أقوى، وفرص أكبر للنمو.'
                      : 'Change 2 Earn — clearer strategy, stronger performance, and a wider chance to grow.',
                  style: TextStyle(
                    fontFamily: kFont,
                    fontSize: wide ? 28 : 22,
                    height: 1.4,
                    color: C.navy,
                  ),
                ),
                const SizedBox(height: 18),
                ArrowLink(
                  label: arabic ? 'ناقش احتياج شركتك' : 'Discuss what your company needs',
                  onPressed: () => go(context, '/contact'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
