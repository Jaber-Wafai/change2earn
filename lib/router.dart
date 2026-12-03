import 'package:go_router/go_router.dart';

import 'pages/about_page.dart';
import 'pages/approach_page.dart';
import 'pages/contact_page.dart';
import 'pages/home_page.dart';
import 'pages/service_page.dart';
import 'pages/services_page.dart';
import 'widgets/shell.dart';

final GoRouter appRouter = GoRouter(
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return SiteShell(path: state.uri.path, child: child);
      },
      routes: [
        GoRoute(path: '/', builder: (context, state) => const HomePage()),
        GoRoute(
          path: '/services',
          builder: (context, state) => const ServicesPage(),
        ),
        GoRoute(
          path: '/services/:slug',
          builder: (context, state) =>
              ServicePage(slug: state.pathParameters['slug'] ?? ''),
        ),
        GoRoute(
          path: '/approach',
          builder: (context, state) => const ApproachPage(),
        ),
        GoRoute(path: '/about', builder: (context, state) => const AboutPage()),
        GoRoute(
          path: '/contact',
          builder: (context, state) => const ContactPage(),
        ),
      ],
    ),
  ],
);
