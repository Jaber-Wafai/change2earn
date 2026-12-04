import 'package:flutter/material.dart';

import '../data/content.dart';
import '../theme.dart';
import '../widgets/shell.dart';
import '../widgets/ui.dart';

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final arabic = isArabic(context);
    final wide = isWide(context);
    return SitePage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PageHero(
            kicker: arabic ? 'الخدمات' : 'SERVICES',
            title: arabic
                ? 'تسع خدمات، في أربعة مجالات.'
                : 'Nine services, in four areas.',
            accent: arabic ? 'أربعة مجالات' : 'four areas',
            lede: arabic
                ? 'العنوان والوصف هنا مختصران. التفاصيل، والمخرج، وحدود النطاق، في صفحة كل خدمة.'
                : 'Titles here stay short. The detail, the outcome, and the limits of scope live on each service page.',
          ),
          Band(
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final category in categories) ...[
                  Text(
                    category.number,
                    style: const TextStyle(
                      fontFamily: kFont,
                      color: C.blue,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 8),
                  LightHeadline(
                    category.title.t(arabic),
                    size: wide ? 34 : 26,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    category.summary.t(arabic),
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 8),
                  for (final service in services.where(
                    (item) => item.categoryId == category.id,
                  ))
                    _ServiceRow(service: service, arabic: arabic),
                  const SizedBox(height: 48),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ServiceRow extends StatelessWidget {
  const _ServiceRow({required this.service, required this.arabic});

  final Service service;
  final bool arabic;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => go(context, '/services/${service.slug}'),
      child: Container(
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: C.line)),
        ),
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 52,
              child: Text(
                service.number,
                style: const TextStyle(
                  fontFamily: kFont,
                  color: C.blue,
                  fontSize: 15,
                  height: 1.5,
                ),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    service.title.t(arabic),
                    style: TextStyle(
                      fontFamily: kFont,
                      fontSize: MediaQuery.sizeOf(context).width < 720 ? 18 : 22,
                      height: 1.35,
                      color: C.navy,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    service.headline.t(arabic),
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Icon(
              Icons.arrow_forward,
              size: 18,
              color: C.blue,
              textDirection: Directionality.of(context),
            ),
          ],
        ),
      ),
    );
  }
}
