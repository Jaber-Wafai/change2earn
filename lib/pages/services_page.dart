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
    return SitePage(
      child: Frame(
      padding: const EdgeInsets.fromLTRB(24, 56, 24, 72),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Kicker(arabic ? 'الخدمات' : 'SERVICES'),
          const SizedBox(height: 10),
          Text(
            arabic ? 'تسع خدمات، في أربعة مجالات' : 'Nine services, in four areas',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: 720,
            child: Text(
              arabic
                  ? 'العنوان والوصف هنا مختصران. التفاصيل، والمخرج، وحدود النطاق، في صفحة كل خدمة.'
                  : 'Titles here stay short. The detail, the outcome, and the limits of scope live on each service page.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          const SizedBox(height: 36),
          for (final category in categories) ...[
            _Group(category: category, arabic: arabic),
            const SizedBox(height: 28),
          ],
        ],
      ),
      ),
    );
  }
}

class _Group extends StatelessWidget {
  const _Group({required this.category, required this.arabic});
  final Category category;
  final bool arabic;

  @override
  Widget build(BuildContext context) {
    final items = services.where((s) => s.categoryId == category.id);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          category.title.t(arabic),
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 6),
        Text(category.summary.t(arabic), style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 14),
        for (final service in items)
          _Row(service: service, arabic: arabic),
      ],
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.service, required this.arabic});
  final Service service;
  final bool arabic;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: C.paper,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () => go(context, '/services/${service.slug}'),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: C.line),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 36,
                  child: Text(
                    service.number,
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
                        service.title.t(arabic),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        service.headline.t(arabic),
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Icon(
                    Directionality.of(context) == TextDirection.rtl
                        ? Icons.arrow_back
                        : Icons.arrow_forward,
                    size: 18,
                    color: C.accentDeep,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
