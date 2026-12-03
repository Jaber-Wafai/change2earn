import 'package:flutter/material.dart';

import '../widgets/shell.dart';
import '../widgets/ui.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final arabic = isArabic(context);
    return SitePage(
      child: Frame(
      maxWidth: 820,
      padding: const EdgeInsets.fromLTRB(24, 56, 24, 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Kicker('CHANGE 2 EARN'),
          const SizedBox(height: 10),
          Text(
            arabic ? 'وكالة استشارات وتسويق ونمو تجاري' : 'A consultancy for strategy, marketing, and commercial growth',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 18),
          Text(
            arabic
                ? 'Change 2 Earn وكالة متخصصة في دعم الشركات لتطوير منتجاتها، وتعزيز حضورها في الأسواق، ورفع كفاءة فرق المبيعات، وبناء استراتيجيات تسويقية قائمة على فهم السوق والبيانات.'
                : 'Change 2 Earn supports companies as they develop products, strengthen their presence in the market, raise the capability of sales teams, and build marketing strategy from market understanding and data.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 18),
          Text(
            arabic
                ? 'نعمل مع شركات الأدوية والمكمّلات والسياق التجاري المحيط بها: من استراتيجية المنتج والعلامة، إلى الميدان، إلى هيكل المكتب العلمي وفريق المبيعات، إلى السياسات والحملات.'
                : 'We work with pharmaceutical and supplement companies, and the commercial context around them: from product and brand strategy, to the field, to the scientific office and the sales force, to policies and campaigns.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 36),
          Text(
            arabic ? 'ما الذي يميّز العمل' : 'What distinguishes the work',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 14),
          _Points(arabic: arabic),
          const SizedBox(height: 28),
          Text(
            arabic
                ? 'Change 2 Earn — استراتيجية أوضح، أداء أقوى، وفرص أكبر للنمو.'
                : 'Change 2 Earn — clearer strategy, stronger performance, and a wider chance to grow.',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(height: 1.6),
          ),
          const SizedBox(height: 22),
          PrimaryButton(
            label: arabic ? 'ناقش احتياج شركتك' : 'Discuss what your company needs',
            onPressed: () => go(context, '/contact'),
          ),
        ],
      ),
      ),
    );
  }
}

class _Points extends StatelessWidget {
  const _Points({required this.arabic});
  final bool arabic;

  @override
  Widget build(BuildContext context) {
    final items = arabic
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
    return BulletList(items: items);
  }
}
