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
    if (service == null) return const _Missing();

    final arabic = isArabic(context);
    final wide = isWide(context);
    final category = categoryById(service.categoryId);

    return SitePage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PageHero(
            kicker: '${service.number}  ·  ${category.title.t(arabic)}',
            title: service.title.t(arabic),
            lede: service.headline.t(arabic),
          ),
          Band(
            color: Colors.white,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 820),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ArrowLink(
                    label: arabic ? 'كل الخدمات' : 'All services',
                    onPressed: () => go(context, '/services'),
                  ),
                  const SizedBox(height: 28),
                  Text(
                    service.intro.t(arabic),
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 40),
                  LightHeadline(
                    arabic ? 'ماذا نقدم' : 'What we do',
                    size: wide ? 32 : 26,
                  ),
                  const SizedBox(height: 18),
                  BulletList(
                    items: [for (final item in service.offers) item.t(arabic)],
                  ),
                  if (service.method != null) ...[
                    const SizedBox(height: 28),
                    LightHeadline(
                      arabic ? 'كيف نعمل' : 'How we work',
                      size: wide ? 32 : 26,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      service.method!.t(arabic),
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                  const SizedBox(height: 36),
                  LightHeadline(
                    arabic ? 'لمن تناسب' : 'Who it is for',
                    size: wide ? 32 : 26,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    service.audience.t(arabic),
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 36),
                  LightHeadline(
                    arabic ? 'المخرج الأساسي' : 'The main outcome',
                    size: wide ? 32 : 26,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    service.outcome.t(arabic),
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  if (service.note != null) ...[
                    const SizedBox(height: 28),
                    DecoratedBox(
                      decoration: const BoxDecoration(
                        border: BorderDirectional(
                          start: BorderSide(color: C.blue, width: 2),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsetsDirectional.only(start: 16),
                        child: Text(
                          service.note!.t(arabic),
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 48),
                  Text(
                    service.cta.t(arabic),
                    style: TextStyle(
                      fontFamily: kFont,
                      fontSize: wide ? 26 : 22,
                      height: 1.4,
                      color: C.navy,
                    ),
                  ),
                  const SizedBox(height: 18),
                  PrimaryButton(
                    label: Ui.talk.t(arabic),
                    onPressed: () => go(context, '/contact'),
                  ),
                ],
              ),
            ),
          ),
        ],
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PageHero(
            kicker: arabic ? 'الخدمات' : 'SERVICES',
            title: arabic
                ? 'هذه الخدمة غير موجودة.'
                : 'This service is not on the site.',
          ),
          Band(
            child: ArrowLink(
              label: arabic ? 'العودة إلى الخدمات' : 'Back to services',
              onPressed: () => go(context, '/services'),
            ),
          ),
        ],
      ),
    );
  }
}
