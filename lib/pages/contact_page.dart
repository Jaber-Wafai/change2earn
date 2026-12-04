import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/content.dart';
import '../theme.dart';
import '../widgets/shell.dart';
import '../widgets/ui.dart';

class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  final _name = TextEditingController();
  final _company = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _message = TextEditingController();
  String _service = 'general';
  String? _notice;

  @override
  void dispose() {
    _name.dispose();
    _company.dispose();
    _phone.dispose();
    _email.dispose();
    _message.dispose();
    super.dispose();
  }

  Future<void> _open(Uri uri) async {
    final ok = await launchUrl(uri, webOnlyWindowName: '_blank');
    if (!ok && mounted) {
      setState(() {
        _notice = isArabic(context)
            ? 'تعذر فتح الرابط من المتصفح. يمكنكم استخدام الرقم أو البريد الظاهرين في الصفحة.'
            : 'The link could not be opened. Please use the phone number or email on this page.';
      });
    }
  }

  Future<void> _whatsapp() async {
    final arabic = isArabic(context);
    if (_name.text.trim().isEmpty || _message.text.trim().isEmpty) {
      setState(() {
        _notice = arabic
            ? 'الاسم والرسالة مطلوبان قبل فتح واتساب.'
            : 'Name and message are needed before WhatsApp opens.';
      });
      return;
    }
    final serviceLabel = _service == 'general'
        ? (arabic ? 'لم تُحدد بعد' : 'Not chosen yet')
        : serviceBySlug(_service)?.title.t(arabic) ?? _service;
    final text = [
      arabic
          ? 'مرحبًا، أود مناقشة تعاون مع Change 2 Earn.'
          : 'Hello, I would like to discuss working with Change 2 Earn.',
      '${arabic ? 'الاسم' : 'Name'}: ${_name.text.trim()}',
      if (_company.text.trim().isNotEmpty)
        '${arabic ? 'الشركة' : 'Company'}: ${_company.text.trim()}',
      if (_phone.text.trim().isNotEmpty)
        '${arabic ? 'الهاتف' : 'Phone'}: ${_phone.text.trim()}',
      if (_email.text.trim().isNotEmpty)
        '${arabic ? 'البريد' : 'Email'}: ${_email.text.trim()}',
      '${arabic ? 'الخدمة' : 'Service'}: $serviceLabel',
      _message.text.trim(),
    ].join('\n');
    setState(() {
      _notice = arabic
          ? 'تم تجهيز الرسالة في واتساب. إذا لم تُفتح نافذة، اكتبوا مباشرة على الرقم.'
          : 'The message is ready in WhatsApp. If no window opens, write to the number directly.';
    });
    await _open(
      Uri.parse(
        'https://wa.me/${ContactInfo.whatsapp}?text=${Uri.encodeComponent(text)}',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final arabic = isArabic(context);
    final wide = isWide(context);
    final info = _Info(arabic: arabic, onOpen: _open);
    final form = _Form(
      arabic: arabic,
      name: _name,
      company: _company,
      phone: _phone,
      email: _email,
      message: _message,
      service: _service,
      notice: _notice,
      onService: (value) => setState(() => _service = value ?? 'general'),
      onWhatsapp: _whatsapp,
      onEmail: () => _open(Uri.parse('mailto:${ContactInfo.email}')),
    );

    return SitePage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PageHero(
            kicker: arabic ? 'تواصل' : 'CONTACT',
            title: arabic ? 'ناقش احتياج شركتك.' : 'Discuss what your company needs.',
            accent: arabic ? 'شركتك' : 'your company',
            lede: arabic
                ? 'اكتبوا باختصار عن الشركة وما الذي تريدون تحسينه. الرسالة تُفتح في واتساب، ولا تُخزَّن على هذا الموقع.'
                : 'Write briefly about the company and what you want to improve. The message opens in WhatsApp. This site does not store it.',
          ),
          Band(
            child: wide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 4, child: info),
                      const SizedBox(width: 48),
                      Expanded(flex: 6, child: form),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      info,
                      const SizedBox(height: 36),
                      form,
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _Info extends StatelessWidget {
  const _Info({required this.arabic, required this.onOpen});

  final bool arabic;
  final Future<void> Function(Uri uri) onOpen;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          arabic ? 'بيانات التواصل' : 'Contact details',
          style: const TextStyle(
            fontFamily: kFont,
            fontSize: 28,
            height: 1.3,
            color: C.navy,
          ),
        ),
        const SizedBox(height: 22),
        _Line(
          label: arabic ? 'الهاتف' : 'Phone',
          value: ltr(ContactInfo.phoneDisplay),
          onTap: () => onOpen(Uri.parse('tel:${ContactInfo.phoneTel}')),
        ),
        _Line(
          label: arabic ? 'البريد' : 'Email',
          value: ltr(ContactInfo.email),
          onTap: () => onOpen(Uri.parse('mailto:${ContactInfo.email}')),
        ),
        _Line(
          label: arabic ? 'المكان' : 'Place',
          value: ContactInfo.place.t(arabic),
        ),
        _Line(
          label: arabic ? 'الوقت' : 'Hours',
          value: ContactInfo.hours.t(arabic),
        ),
      ],
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.label, required this.value, this.onTap});

  final String label;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final body = Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontFamily: kFont,
              fontSize: 13,
              color: C.muted,
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontFamily: kFont,
              fontSize: 18,
              height: 1.5,
              color: onTap == null ? C.navy : C.blue,
            ),
          ),
        ],
      ),
    );
    if (onTap == null) return body;
    return InkWell(onTap: onTap, child: body);
  }
}

class _Form extends StatelessWidget {
  const _Form({
    required this.arabic,
    required this.name,
    required this.company,
    required this.phone,
    required this.email,
    required this.message,
    required this.service,
    required this.notice,
    required this.onService,
    required this.onWhatsapp,
    required this.onEmail,
  });

  final bool arabic;
  final TextEditingController name;
  final TextEditingController company;
  final TextEditingController phone;
  final TextEditingController email;
  final TextEditingController message;
  final String service;
  final String? notice;
  final ValueChanged<String?> onService;
  final VoidCallback onWhatsapp;
  final VoidCallback onEmail;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: name,
          decoration: InputDecoration(labelText: arabic ? 'الاسم' : 'Name'),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: company,
          decoration: InputDecoration(labelText: arabic ? 'الشركة' : 'Company'),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: phone,
          keyboardType: TextInputType.phone,
          decoration: InputDecoration(labelText: arabic ? 'الهاتف' : 'Phone'),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: email,
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(labelText: arabic ? 'البريد' : 'Email'),
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          initialValue: service,
          isExpanded: true,
          decoration: InputDecoration(labelText: arabic ? 'الخدمة' : 'Service'),
          items: [
            DropdownMenuItem(
              value: 'general',
              child: Text(arabic ? 'لم أحدد بعد' : 'Not sure yet'),
            ),
            for (final item in services)
              DropdownMenuItem(
                value: item.slug,
                child: Text(
                  item.title.t(arabic),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
          ],
          onChanged: onService,
        ),
        const SizedBox(height: 12),
        TextField(
          controller: message,
          minLines: 5,
          maxLines: 8,
          decoration: InputDecoration(
            labelText: arabic ? 'ماذا تريدون مناقشته؟' : 'What would you like to discuss?',
            alignLabelWithHint: true,
          ),
        ),
        const SizedBox(height: 18),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            PrimaryButton(
              label: arabic ? 'أرسل عبر واتساب' : 'Send via WhatsApp',
              onPressed: onWhatsapp,
            ),
            QuietButton(
              label: arabic ? 'راسلنا بالبريد' : 'Email us',
              onPressed: onEmail,
            ),
          ],
        ),
        if (notice != null) ...[
          const SizedBox(height: 14),
          Text(notice!, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ],
    );
  }
}
