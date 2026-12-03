import 'package:flutter/material.dart';

import '../data/content.dart';
import '../theme.dart';
import '../widgets/shell.dart';
import '../widgets/ui.dart';

class ApproachPage extends StatelessWidget {
  const ApproachPage({super.key});

  @override
  Widget build(BuildContext context) {
    final arabic = isArabic(context);
    final wide = isWide(context);
    return SitePage(
      child: Frame(
      padding: const EdgeInsets.fromLTRB(24, 56, 24, 72),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Kicker(arabic ? 'المنهج' : 'APPROACH'),
          const SizedBox(height: 10),
          Text(
            arabic
                ? 'نفهم النموذج أولًا، ثم نركّب الحل'
                : 'We understand the model first, then we shape the work',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: 760,
            child: Text(
              arabic
                  ? 'المصانع والشركات ليست من نوع واحد. لذلك لا تبدأ Change 2 Earn بحزمة جاهزة. نحدد طبيعة الشركة، ونموذج عملها، ومرحلة نضجها، ثم نبني مسارًا يناسبها. يمكن أن يكون المسار خدمة واحدة من الخدمات التسع، أو تركيبًا أوسع يمتد لعدة أشهر.'
                  : 'Plants and companies are not the same kind of business. Change 2 Earn does not start with a ready-made package. We identify the company, its business model, and its stage, then build a path that fits. That path may be one of the nine services, or a wider engagement over several months.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
          const SizedBox(height: 40),
          Text(
            arabic ? 'أربعة نماذج نقرأ الشركة من خلالها' : 'Four models we use to read a company',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            arabic
                ? 'تصنيفات تحليلية لتصميم الخدمة، وليست تصنيفًا رسميًا للقطاع.'
                : 'Analytical categories for designing the work, not an official classification of the industry.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 18),
          _Cards(
            columns: wide ? 2 : 1,
            children: [
              for (final model in businessModels)
                Paper(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${model.code}  ${model.name.t(arabic)}',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        model.nature.t(arabic),
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        model.opportunity.t(arabic),
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 40),
          Paper(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
            child: Text(
              arabic
                  ? 'خطة واحدة. إيقاع تشغيل واحد. مسؤولية مشتركة.'
                  : 'One plan. One operating rhythm. Shared accountability.',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(height: 1.5),
            ),
          ),
          const SizedBox(height: 40),
          Text(
            arabic ? 'مسارات يمكن تركيبها حسب الشركة' : 'Paths that can be shaped to the company',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: 760,
            child: Text(
              arabic
                  ? 'هذه أشكال تعاون أوسع. كل مسار له مخرجات واضحة، ويمكن تقديمه مستقلًا أو ضمن تحول أطول. التفاصيل التنفيذية تُتفق عند تحديد النطاق.'
                  : 'These are wider forms of collaboration. Each path has clear outputs, and can stand alone or sit inside a longer transformation. Execution detail is agreed when the scope is set.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          const SizedBox(height: 18),
          for (final path in engagementPaths) ...[
            _Path(path: path, arabic: arabic),
            const SizedBox(height: 12),
          ],
          const SizedBox(height: 28),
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

class _Path extends StatelessWidget {
  const _Path({required this.path, required this.arabic});
  final PathItem path;
  final bool arabic;

  @override
  Widget build(BuildContext context) {
    return Paper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            path.number,
            style: const TextStyle(
              fontFamily: kFont,
              color: C.accent,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 6),
          Text(path.title.t(arabic), style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 2),
          Text(
            path.englishName.en,
            style: const TextStyle(
              fontFamily: kFont,
              color: C.muted,
              fontSize: 13.5,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 10),
          Text(path.forWhom.t(arabic), style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 8),
          Text(path.result.t(arabic), style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class _Cards extends StatelessWidget {
  const _Cards({required this.columns, required this.children});
  final int columns;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    if (columns == 1) {
      return Column(
        children: [
          for (final child in children) ...[child, const SizedBox(height: 12)],
        ],
      );
    }
    return LayoutBuilder(
      builder: (context, constraints) {
        const gap = 12.0;
        final width = (constraints.maxWidth - gap) / 2;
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
