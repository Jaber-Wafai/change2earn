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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PageHero(
            kicker: arabic ? 'المنهج' : 'APPROACH',
            title: arabic
                ? 'نفهم النموذج أولًا، ثم نركّب الحل.'
                : 'We understand the model first, then we shape the work.',
            accent: arabic ? 'نركّب الحل' : 'shape the work',
            lede: arabic
                ? 'المصانع والشركات ليست من نوع واحد. لذلك لا تبدأ Change 2 Earn بحزمة جاهزة. نحدد طبيعة الشركة، ونموذج عملها، ومرحلة نضجها، ثم نبني مسارًا يناسبها.'
                : 'Plants and companies are not the same kind of business. Change 2 Earn does not start with a ready-made package. We identify the company, its business model, and its stage, then build a path that fits.',
          ),
          Band(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Kicker(arabic ? 'أربعة نماذج' : 'FOUR MODELS'),
                const SizedBox(height: 16),
                LightHeadline(
                  arabic
                      ? 'نقرأ الشركة من خلال نموذج عملها.'
                      : 'We read a company through its business model.',
                  emphasis: arabic ? 'نموذج عملها' : 'business model',
                  size: wide ? 40 : 30,
                ),
                const SizedBox(height: 10),
                Text(
                  arabic
                      ? 'تصنيفات تحليلية لتصميم الخدمة، وليست تصنيفًا رسميًا للقطاع.'
                      : 'Analytical categories for designing the work, not an official classification of the industry.',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 28),
                for (final model in businessModels) ...[
                  const Divider(height: 1, thickness: 1, color: C.line),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 22),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 52,
                          child: Text(
                            model.code,
                            style: const TextStyle(
                              fontFamily: kFont,
                              color: C.blue,
                              fontSize: 16,
                              height: 1.45,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                model.name.t(arabic),
                                style: TextStyle(
                                  fontFamily: kFont,
                                  fontSize: wide ? 26 : 20,
                                  height: 1.35,
                                  color: C.navy,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                model.nature.t(arabic),
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                model.opportunity.t(arabic),
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const Divider(height: 1, thickness: 1, color: C.line),
              ],
            ),
          ),
          Band(
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  arabic
                      ? 'خطة واحدة. إيقاع تشغيل واحد. مسؤولية مشتركة.'
                      : 'One plan. One operating rhythm. Shared accountability.',
                  style: TextStyle(
                    fontFamily: kFont,
                    fontSize: wide ? 36 : 26,
                    height: 1.35,
                    color: C.navy,
                  ),
                ),
                const SizedBox(height: 28),
                Kicker(arabic ? 'مسارات التعاون' : 'ENGAGEMENT PATHS'),
                const SizedBox(height: 16),
                LightHeadline(
                  arabic
                      ? 'مسارات يمكن تركيبها حسب الشركة.'
                      : 'Paths that can be shaped to the company.',
                  size: wide ? 34 : 26,
                ),
                const SizedBox(height: 10),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 760),
                  child: Text(
                    arabic
                        ? 'هذه أشكال تعاون أوسع. كل مسار له مخرجات واضحة، ويمكن تقديمه مستقلًا أو ضمن تحول أطول. التفاصيل التنفيذية تُتفق عند تحديد النطاق. يمكن أن يكون المسار خدمة واحدة من الخدمات التسع، أو تركيبًا يمتد لعدة أشهر.'
                        : 'These are wider forms of collaboration. Each path has clear outputs, and can stand alone or sit inside a longer transformation. Execution detail is agreed when the scope is set. The path may be one of the nine services, or a wider engagement over several months.',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
                const SizedBox(height: 28),
                FoldList(
                  entries: [
                    for (final path in engagementPaths)
                      FoldEntry(
                        number: path.number,
                        title: path.title.t(arabic),
                        body: [
                          path.englishName.en,
                          path.forWhom.t(arabic),
                          path.result.t(arabic),
                        ].join('\n\n'),
                      ),
                  ],
                ),
                const SizedBox(height: 28),
                ArrowLink(
                  label: Ui.talk.t(arabic),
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
