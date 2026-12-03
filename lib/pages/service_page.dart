import 'package:flutter/material.dart';

import '../data/content.dart';
import '../theme.dart';
import '../widgets/shell.dart';
import '../widgets/ui.dart';

class ServicePage extends StatelessWidget {
  const ServicePage({super.key, required this.slug});
  final String slug;

  @override
  Widget build(BuildContext context) {
    final service = serviceBySlug(slug);
    if (service == null) {
      return const _Missing();
    }
    final arabic = isArabic(context);
    final category = categoryById(service.categoryId);
    final wide = isWide(context);

    final article = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextButton(
          onPressed: () => go(context, '/services'),
          style: TextButton.styleFrom(
            foregroundColor: C.accentDeep,
            padding: EdgeInsets.zero,
            textStyle: const TextStyle(
              fontFamily: kFont,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
          child: Text(arabic ? 'كل الخدمات' : 'All services'),
        ),
        const SizedBox(height: 12),
        Text(
          '${service.number}  ·  ${category.title.t(arabic)}',
          style: const TextStyle(
            fontFamily: kFont,
            color: C.accentDeep,
            fontWeight: FontWeight.w600,
            fontSize: 13.5,
          ),
        ),
        const SizedBox(height: 12),
        Text(service.title.t(arabic), style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 14),
        Text(
          service.headline.t(arabic),
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w500,
            color: C.ink,
            height: 1.55,
          ),
        ),
        const SizedBox(height: 22),
        Text(service.intro.t(arabic), style: Theme.of(context).textTheme.bodyLarge),
        const SizedBox(height: 32),
        Text(
          arabic ? 'ماذا نقدم' : 'What we do',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 14),
        BulletList(items: [for (final item in service.offers) item.t(arabic)]),
        if (service.method != null) ...[
          const SizedBox(height: 12),
          Text(
            arabic ? 'كيف نعمل' : 'How we work',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 10),
          Text(service.method!.t(arabic), style: Theme.of(context).textTheme.bodyLarge),
        ],
        const SizedBox(height: 28),
        Text(
          arabic ? 'لمن تناسب' : 'Who it is for',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 10),
        Text(service.audience.t(arabic), style: Theme.of(context).textTheme.bodyLarge),
        const SizedBox(height: 28),
        Text(
          arabic ? 'المخرج الأساسي' : 'The main outcome',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 10),
        Text(service.outcome.t(arabic), style: Theme.of(context).textTheme.bodyLarge),
        if (service.note != null) ...[
          const SizedBox(height: 22),
          Paper(
            padding: const EdgeInsets.all(18),
            child: Text(
              service.note!.t(arabic),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ],
    );

    final aside = Paper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            arabic ? 'الخطوة التالية' : 'Next step',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 10),
          Text(service.cta.t(arabic), style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 18),
          PrimaryButton(
            label: Ui.talk.t(arabic),
            onPressed: () => go(context, '/contact'),
          ),
        ],
      ),
    );

    return SitePage(
      child: Frame(
      padding: const EdgeInsets.fromLTRB(24, 48, 24, 72),
      child: wide
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 7, child: article),
                const SizedBox(width: 36),
                Expanded(flex: 3, child: aside),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                article,
                const SizedBox(height: 24),
                aside,
              ],
            ),
      ),
    );
  }
}

class _Missing extends StatelessWidget {
  const _Missing();

  @override
  Widget build(BuildContext context) {
    final arabic = isArabic(context);
    return SitePage(
      child: Frame(
      padding: const EdgeInsets.fromLTRB(24, 80, 24, 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            arabic ? 'هذه الخدمة غير موجودة.' : 'This service is not on the site.',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 12),
          TextLink(
            label: arabic ? 'العودة إلى الخدمات' : 'Back to services',
            onPressed: () => go(context, '/services'),
          ),
        ],
      ),
      ),
    );
  }
}
