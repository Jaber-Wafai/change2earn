import '../locale.dart';

String ltr(String value) => '\u2066$value\u2069';

class ContactInfo {
  static const phoneDisplay = '+90 538 988 82 34';
  static const phoneTel = '+905389888234';
  static const whatsapp = '905389888234';
  static const email = 'saad@alwafai.com';
  static const hours = Bi(
    'الاثنين–الجمعة \u206609:00–19:00\u2069، السبت–الأحد \u206610:00–14:00\u2069',
    'Monday–Friday \u206609:00–19:00\u2069, Saturday–Sunday \u206610:00–14:00\u2069',
  );
  static const place = Bi('غازي عنتاب، تركيا', 'Gaziantep, Turkey');
}

class Ui {
  static const home = Bi('الرئيسية', 'Home');
  static const services = Bi('الخدمات', 'Services');
  static const approach = Bi('المنهج', 'Approach');
  static const about = Bi('من نحن', 'About');
  static const contact = Bi('تواصل', 'Contact');
  static const talk = Bi('تواصل معنا', 'Talk with us');
  static const explore = Bi('استكشف الخدمات', 'Explore the services');
  static const discover = Bi('اكتشف الخدمة', 'View the service');
  static const allServices = Bi('كل الخدمات', 'All services');
  static const readApproach = Bi('كيف نبدأ العمل', 'How an engagement starts');
  static const brandLine = Bi(
    'من الاستراتيجية إلى النمو.',
    'From Strategy to Growth.',
  );
}

class Category {
  final String id;
  final String number;
  final Bi title;
  final Bi summary;
  const Category(this.id, this.number, this.title, this.summary);
}

const categories = <Category>[
  Category(
    'product',
    '01',
    Bi(
      'استراتيجيات المنتجات وبناء العلامات',
      'Product strategy and brand',
    ),
    Bi(
      'استراتيجية التسويق للمنتج، والتموضع، والهوية التي يفهمها السوق.',
      'Product marketing strategy, positioning, and a brand the market can understand.',
    ),
  ),
  Category(
    'field',
    '02',
    Bi('تطوير فرق الدعاية والمبيعات', 'Field force development'),
    Bi(
      'تدريب المندوبين، الاختيار بمعايير واضحة، والكوتشينغ في الميدان.',
      'Representative training, structured selection, and coaching in the field.',
    ),
  ),
  Category(
    'organization',
    '03',
    Bi('التنظيم التجاري وإعادة الهيكلة', 'Commercial organization'),
    Bi(
      'أدوار أوضح للمكتب العلمي ولفرق المبيعات، وربط أفضل مع أهداف الشركة.',
      'Clearer roles for the scientific office and the sales force, aligned with company goals.',
    ),
  ),
  Category(
    'performance',
    '04',
    Bi('استراتيجيات المبيعات والأداء', 'Sales strategy and performance'),
    Bi(
      'مهارات البيع، والسياسات، والحملات المرتبطة بأولويات العمل.',
      'Selling skills, policies, and campaigns tied to business priorities.',
    ),
  ),
];

class Service {
  final String slug;
  final String categoryId;
  final String number;
  final Bi title;
  final Bi headline;
  final Bi intro;
  final List<Bi> offers;
  final Bi? method;
  final Bi audience;
  final Bi outcome;
  final Bi cta;
  final Bi? note;

  const Service({
    required this.slug,
    required this.categoryId,
    required this.number,
    required this.title,
    required this.headline,
    required this.intro,
    required this.offers,
    this.method,
    required this.audience,
    required this.outcome,
    required this.cta,
    this.note,
  });
}

Category categoryById(String id) => categories.firstWhere((c) => c.id == id);

Service? serviceBySlug(String slug) {
  for (final service in services) {
    if (service.slug == slug) return service;
  }
  return null;
}

const services = <Service>[
  Service(
    slug: 'product-marketing',
    categoryId: 'product',
    number: '01',
    title: Bi(
      'استراتيجية التسويق وتطوير المنتجات',
      'Product marketing strategy',
    ),
    headline: Bi(
      'حوّل منتجك من فرصة في السوق إلى خطة نمو واضحة.',
      'Turn a product opportunity into a clear plan for growth.',
    ),
    intro: Bi(
      'نجاح المنتج لا يعتمد على جودته وحدها، بل على مدى فهم السوق، ووضوح موقعه التنافسي، ودقة استهداف الجمهور، وفعالية الأنشطة التسويقية والبيعية الداعمة له. نساعد شركات الأدوية والمكمّلات الغذائية على بناء استراتيجية متكاملة، من تحليل السوق والمنافسين إلى الرسائل والخطط ومؤشرات الأداء.',
      'A product does not succeed on quality alone. It needs a clear reading of the market, a distinct competitive place, precise audience choices, and marketing and sales activity that supports it. We help pharmaceutical and food-supplement companies build that strategy, from market and competitor analysis through to messages, plans, and performance measures.',
    ),
    offers: [
      Bi(
        'تحليل السوق والمنافسين والمنتجات البديلة.',
        'Analysis of the market, competitors, and alternatives.',
      ),
      Bi(
        'تحديد الشرائح المستهدفة والفرص التجارية.',
        'Target segments and commercial opportunities.',
      ),
      Bi(
        'تطوير التموضع التنافسي والقيمة المميزة للمنتج.',
        'Competitive positioning and a distinct product value.',
      ),
      Bi(
        'تحديد الرسائل التسويقية والعلمية الأساسية.',
        'Core marketing and scientific messages.',
      ),
      Bi(
        'إعداد الخطة التسويقية والأنشطة المقترحة.',
        'A marketing plan and the activities that support it.',
      ),
      Bi(
        'تحديد الأهداف ومؤشرات الأداء وآليات المتابعة.',
        'Goals, performance measures, and a way to follow them.',
      ),
      Bi(
        'دعم إطلاق منتج جديد أو إعادة تنشيط منتج قائم.',
        'Support for a launch, or for reviving an existing product.',
      ),
    ],
    audience: Bi(
      'للشركات التي تستعد لإطلاق منتج جديد، أو تسعى إلى زيادة انتشار منتج قائم، أو تواجه تحديات في نمو المبيعات، أو ترغب في مراجعة استراتيجيتها التسويقية والتنافسية.',
      'For companies preparing a launch, seeking wider reach for an existing product, facing slow sales growth, or reviewing their marketing and competitive strategy.',
    ),
    outcome: Bi(
      'استراتيجية تسويقية واضحة: تحليل للسوق، وتموضع للمنتج، وخطة أنشطة، وأهداف ومؤشرات قابلة للمتابعة.',
      'A clear marketing strategy: market analysis, product positioning, an activity plan, and goals and measures that can be followed.',
    ),
    cta: Bi(
      'هل تخطط لإطلاق منتج جديد أو تطوير أداء منتج قائم؟ دعنا نناقش فرص النمو المتاحة له.',
      'Planning a launch, or a stronger path for a product you already have? Let us look at the growth available to it.',
    ),
  ),
  Service(
    slug: 'branding',
    categoryId: 'product',
    number: '02',
    title: Bi(
      'بناء العلامة التجارية وتطوير هويتها',
      'Brand strategy and identity',
    ),
    headline: Bi(
      'ابنِ علامة يعرفها السوق، ويفهم قيمتها، ويتذكر ما يميزها.',
      'Build a brand the market recognizes, understands, and remembers.',
    ),
    intro: Bi(
      'العلامة التجارية ليست مجرد شعار أو ألوان. إنها الصورة التي تتكوّن لدى الجمهور عن الشركة، والقيمة التي تمثلها، والطريقة التي تميّزها عن منافسيها. نساعد على بناء أساس استراتيجي متماسك: الهوية، والمكانة، والرسائل، ثم تحويلها إلى توجه يمكن تطبيقه في التواصل والمواد.',
      'A brand is not a logo or a set of colors. It is the picture people form of the company, the value it stands for, and the way it is distinct from competitors. We build a coherent strategic base — identity, place, and messages — and turn it into a direction that can be used in communication and materials.',
    ),
    offers: [
      Bi(
        'دراسة وضع العلامة والسوق والمنافسين.',
        'A reading of the brand, the market, and competitors.',
      ),
      Bi(
        'تحديد الرؤية والرسالة والقيم والشخصية.',
        'Vision, mission, values, and personality.',
      ),
      Bi(
        'صياغة القيمة المقترحة والرسائل الأساسية.',
        'The value proposition and the core messages.',
      ),
      Bi(
        'تحديد استراتيجية التموضع والتميّز.',
        'Positioning and a clear basis for distinction.',
      ),
      Bi(
        'تطوير اللغة التسويقية للعلامة.',
        'The verbal identity and the language of the brand.',
      ),
      Bi(
        'إعداد موجز للهوية البصرية والتنسيق مع المصممين عند الحاجة.',
        'A visual brief, and coordination with designers when the project includes it.',
      ),
      Bi(
        'إرشادات تحافظ على اتساق العلامة في نقاط التواصل.',
        'Guidance that keeps the brand consistent wherever it appears.',
      ),
    ],
    audience: Bi(
      'للشركات الجديدة، والشركات التي تعيد بناء صورتها، والعلامات التي تتشابه مع المنافسين، أو تستعد لدخول سوق جديد أو إطلاق مجموعة منتجات.',
      'For new companies, companies rebuilding their image, brands that look too much like competitors, and teams entering a new market or launching a range.',
    ),
    outcome: Bi(
      'استراتيجية علامة واضحة: هويتها، وموقعها التنافسي، ورسائلها، مع موجز إبداعي يوجّه الهوية البصرية حين تكون ضمن نطاق المشروع.',
      'A clear brand strategy: identity, competitive place, and messages, with a creative brief that guides visual identity when that is in scope.',
    ),
    cta: Bi(
      'علامتك تستحق أن تعكس القيمة الحقيقية التي تقدمها. لنبنِ معًا أساسًا واضحًا لهويتها.',
      'Your brand should reflect the value you actually deliver. Let us build a clear foundation for it.',
    ),
  ),
  Service(
    slug: 'medical-rep-training',
    categoryId: 'field',
    number: '03',
    title: Bi('تدريب مندوبي الدعاية الطبية', 'Medical representative training'),
    headline: Bi(
      'مندوب أكثر كفاءة. تواصل علمي أفضل. أداء ميداني أكثر احترافية.',
      'A more capable representative. Clearer scientific dialogue. More professional field work.',
    ),
    intro: Bi(
      'يمثّل مندوب الدعاية الطبية حلقة مهمة بين الشركة ومقدمي الرعاية الصحية. النجاح في هذا الدور يجمع المعرفة العلمية، ومهارات التواصل، وفهم احتياجات العميل، والقدرة على إدارة الزيارة الطبية. نصمم برامج تركز على ما يحتاجه المندوب في يومه، لا على المعلومات العامة.',
      'The medical representative is a critical link between the company and healthcare professionals. The role needs scientific knowledge, communication skill, an understanding of the customer, and the ability to run a medical visit well. Programs are built around the work of the day, not generic content.',
    ),
    offers: [
      Bi(
        'تقييم الاحتياجات التدريبية ومستوى المهارات.',
        'Assessment of training needs and current skill.',
      ),
      Bi(
        'التخطيط للزيارات وإدارة الوقت.',
        'Visit planning and time management.',
      ),
      Bi(
        'التواصل والعرض العلمي.',
        'Communication and scientific presentation.',
      ),
      Bi(
        'تنظيم الزيارة الطبية وإدارة الحوار المهني.',
        'Structure of the medical visit and the professional conversation.',
      ),
      Bi(
        'التعامل مع الأسئلة والاعتراضات بصورة مهنية.',
        'Handling questions and objections with care.',
      ),
      Bi(
        'بناء العلاقات المهنية والمتابعة.',
        'Professional relationships and follow-up.',
      ),
      Bi(
        'تخطيط المناطق والأولويات وفق طبيعة الدور.',
        'Territory planning and priorities, matched to the role.',
      ),
      Bi(
        'تقييم التعلم وتوصيات للتطوير المستمر.',
        'Learning assessment and recommendations for what comes next.',
      ),
    ],
    method: Bi(
      'نبدأ بفهم احتياجات الفريق، ثم نصمم محتوى يناسب مستوى المشاركين وطبيعة المنتجات والسوق، مع تمارين عملية ومحاكاة ودراسة حالات حين تكون ملائمة.',
      'We start from the needs of the team, then design content for the level of the participants and the nature of the products and the market, with practice, simulation, and cases when they fit.',
    ),
    audience: Bi(
      'لفرق الدعاية الطبية التي تحتاج إلى رفع كفاءة الزيارة، ووضوح العرض العلمي، واتساق الأداء في الميدان.',
      'For medical representative teams that need a stronger visit, a clearer scientific conversation, and more consistent field performance.',
    ),
    outcome: Bi(
      'برنامج تدريبي منظم: أهداف تعليمية، وتطبيقات عملية، وتقييم للمهارات، وتوصيات للتطوير.',
      'A structured program: learning goals, practical application, a skill assessment, and development recommendations.',
    ),
    cta: Bi(
      'استثمر في تطوير فريقك الطبي، وامنحه المهارات التي تمثل منتجاتك بكفاءة.',
      'Invest in the medical team, and give them the skills to represent your products well.',
    ),
    note: Bi(
      'تُقدَّم المعلومات العلمية والتسويقية بما يتوافق مع الأدلة المعتمدة والمواد المصرح بها والأنظمة المحلية ذات الصلة.',
      'Scientific and promotional content follows approved evidence, authorized materials, and the relevant local rules.',
    ),
  ),
  Service(
    slug: 'medical-rep-selection',
    categoryId: 'field',
    number: '04',
    title: Bi(
      'اختيار وتقييم فرق الدعاية الطبية',
      'Selection of medical representatives',
    ),
    headline: Bi(
      'الاختيار الصحيح يبدأ بمعايير واضحة، لا بالانطباعات وحدها.',
      'Sound hiring starts with clear criteria, not impression alone.',
    ),
    intro: Bi(
      'يؤثر اختيار المندوبين في جودة التمثيل العلمي، وكفاءة التغطية، وقدرة الفريق على تحقيق الأهداف. نساعد على تنظيم الاختيار: الكفاءات المطلوبة، ومعايير التقييم، وأدوات تجعل قرار التوظيف أكثر موضوعية.',
      'Who you hire shapes scientific representation, coverage, and the team’s ability to reach its goals. We help organize selection: the competencies required, the criteria for judgment, and tools that make the hiring decision more objective.',
    ),
    offers: [
      Bi(
        'تحديد الكفاءات والمتطلبات الأساسية للوظيفة.',
        'The competencies and basic requirements of the role.',
      ),
      Bi(
        'إعداد معايير تقييم مرتبطة بطبيعة الدور.',
        'Assessment criteria tied to the work itself.',
      ),
      Bi(
        'مراجعة السير الذاتية وفرز المرشحين وفق المعايير المتفق عليها.',
        'CV review and screening against agreed criteria.',
      ),
      Bi(
        'مقابلات مهنية وتقييم الكفاءات عند التعاقد على ذلك.',
        'Professional interviews and competency assessment, when contracted.',
      ),
      Bi(
        'تقييم التواصل والعرض وحل المشكلات.',
        'Assessment of communication, presentation, and problem solving.',
      ),
      Bi(
        'محاكاة لزيارة طبية أو موقف بيعي عند ملاءمتها.',
        'A simulated medical visit or selling situation, when it fits.',
      ),
      Bi(
        'ملخصات تقييم وتوصيات، ومقارنة بين المرشحين بمعايير موحدة.',
        'Assessment summaries, recommendations, and a like-for-like comparison.',
      ),
    ],
    audience: Bi(
      'للشركات التي تؤسس فريق دعاية، أو توسّع تغطيتها، أو تستبدل بعض الأعضاء، أو تريد رفع جودة التوظيف.',
      'For companies building a new field team, extending coverage, replacing people, or raising the quality of hiring.',
    ),
    outcome: Bi(
      'عملية اختيار منظمة، ومعايير واضحة، ونتائج تساعد الإدارة على قرار التوظيف.',
      'An organized selection process, clear criteria, and results management can use to decide.',
    ),
    cta: Bi(
      'ابنِ الفريق على أساس الكفاءة والملاءمة، وابدأ الاختيار بمعايير واضحة.',
      'Build the team on fit and capability, and start selection with criteria that are explicit.',
    ),
    note: Bi(
      'يمكن أن يبدأ النطاق من الفرز والتقييم وصولًا إلى دعم القرار النهائي. لا تشمل الخدمة ضمان توظيف مرشح معين أو توفير عدد محدد من المرشحين ما لم يُتفق على ذلك تعاقديًا.',
      'Scope can run from screening and assessment through to support for the final decision. The service does not guarantee a particular hire, or a set number of candidates, unless that is agreed in the contract.',
    ),
  ),
  Service(
    slug: 'field-coaching',
    categoryId: 'field',
    number: '05',
    title: Bi(
      'الكوتشينغ الميداني والزيارات المشتركة',
      'Field coaching and double visits',
    ),
    headline: Bi(
      'طوّر الأداء في الميدان، حيث تظهر التفاصيل التي تصنع الفرق.',
      'Develop performance in the field, where the details decide the result.',
    ),
    intro: Bi(
      'لا يكفي تقييم المندوب من التقارير والأرقام. الملاحظة المباشرة تكشف أسلوب العمل، ونقاط القوة، وفرص التطوير. ننفذ زيارات مشتركة ونساعد المدير والمندوب على تحويل الملاحظة إلى خطوة عملية.',
      'Reports and numbers are not enough to judge a representative. Direct observation shows how the work is done, where the strength is, and where development is possible. Joint visits turn that observation into a practical next step for the manager and the representative.',
    ),
    offers: [
      Bi(
        'زيارات ميدانية مشتركة وفق خطة متفق عليها.',
        'Joint field visits against an agreed plan.',
      ),
      Bi(
        'ملاحظة التخطيط للزيارة وإدارة الحوار والعرض العلمي.',
        'Observation of visit planning, dialogue, and scientific presentation.',
      ),
      Bi(
        'تقييم نقاط القوة وفرص التحسين بمعايير واضحة.',
        'Strengths and improvements, judged against clear criteria.',
      ),
      Bi(
        'تغذية راجعة بعد الزيارة، وخطط تطوير فردية.',
        'Feedback after the visit, and an individual development plan.',
      ),
      Bi(
        'تدريب مديري الفرق على التوجيه والكوتشينغ.',
        'Coaching skills for first-line managers.',
      ),
      Bi(
        'متابعة تطور المهارات والالتزام بخطط التحسين.',
        'Follow-up on skill and on the improvement plan.',
      ),
      Bi(
        'تقارير دورية عن الملاحظات والاتجاهات العامة للفريق.',
        'Periodic reports on observations and team-wide patterns.',
      ),
    ],
    method: Bi(
      'نركز على التطوير لا على التفتيش، وعلى ملاحظات قابلة للتطبيق. ونساعد الإدارة على التمييز بين فجوة المهارة، والتحدي التنظيمي، والعوامل الأخرى التي تؤثر في الأداء.',
      'The emphasis is development, not inspection, and feedback that can be used. We also help management separate a skill gap from an organizational problem and from other factors that affect performance.',
    ),
    audience: Bi(
      'للشركات التي تريد تطوير الأداء الميداني بشكل مستمر، لا عبر دورة تدريبية تنتهي بانتهاء اليوم.',
      'For companies that want field performance to improve continuously, not only on the day of a training course.',
    ),
    outcome: Bi(
      'تقييم ميداني منظم، وتغذية راجعة عملية، وخطة تطوير ومتابعة بحسب نطاق البرنامج.',
      'A structured field assessment, practical feedback, and a development and follow-up plan within the agreed scope.',
    ),
    cta: Bi(
      'اجعل تطوير الفريق عملية مستمرة، لا نشاطًا يحدث مرة واحدة.',
      'Make development of the team a continuing practice, not a one-time event.',
    ),
    note: Bi(
      'يُحدد عدد الزيارات ومدتها ومواقعها وآلية التقارير مسبقًا، مع الاتفاق على متطلبات السفر والمصاريف الميدانية عند وجودها.',
      'The number, duration, and locations of visits, and the reporting method, are agreed in advance, including travel and field costs when they apply.',
    ),
  ),
  Service(
    slug: 'scientific-office',
    categoryId: 'organization',
    number: '06',
    title: Bi('إعادة هيكلة المكاتب العلمية', 'Scientific office restructuring'),
    headline: Bi(
      'مكتب علمي أكثر تنظيمًا، وأدوار أوضح، وتنسيق أفضل مع أهداف الشركة.',
      'A scientific office with clearer roles, cleaner coordination, and a closer link to company goals.',
    ),
    intro: Bi(
      'يحتاج المكتب العلمي إلى هيكل واضح، وتوزيع مناسب للمسؤوليات، وآليات تضمن التنسيق والالتزام بالمتطلبات العلمية والتنظيمية. نقيّم الوضع الحالي، ونحدد الفجوات، ونقترح نموذج عمل يناسب حجم الشركة وأهدافها.',
      'A scientific office needs a clear structure, a sensible split of responsibility, and routines that keep coordination and scientific and regulatory duties intact. We assess the current state, name the gaps, and propose a working model that fits the size and aims of the company.',
    ),
    offers: [
      Bi(
        'مراجعة الهيكل التنظيمي والأدوار والمسؤوليات.',
        'Review of structure, roles, and responsibilities.',
      ),
      Bi(
        'تحليل سير العمل والتنسيق بين الأقسام.',
        'How work flows, and how departments coordinate.',
      ),
      Bi(
        'تحديد التداخلات والفجوات في المسؤوليات.',
        'Overlaps and gaps in responsibility.',
      ),
      Bi(
        'مراجعة آليات التواصل والتقارير والمتابعة.',
        'Communication, reporting, and follow-up.',
      ),
      Bi(
        'تقييم الاحتياجات التنظيمية من منظور تشغيلي.',
        'Organizational needs, seen from day-to-day operations.',
      ),
      Bi(
        'اقتراح توزيع للمهام وخطوط الإشراف.',
        'A proposed split of tasks and lines of supervision.',
      ),
      Bi(
        'توصيات لتحسين الإجراءات والتنسيق مع الأقسام الأخرى.',
        'Recommendations for procedures and for coordination with other departments.',
      ),
      Bi(
        'مؤشرات وآليات متابعة تناسب طبيعة العمل.',
        'Measures and follow-up suited to the work.',
      ),
    ],
    method: Bi(
      'نعتمد على دراسة الوضع الحالي، ومراجعة الوثائق المتاحة، والمقابلات مع المعنيين، ثم تشخيص وتوصيات تناسب طبيعة المؤسسة.',
      'The work rests on the current state, the documents available, and conversations with the people involved, then a diagnosis and recommendations fitted to the institution.',
    ),
    audience: Bi(
      'للمكاتب العلمية التي تواجه تداخلًا في الأدوار، أو ضعفًا في التنسيق، أو سير عمل لا يخدم أهداف الشركة.',
      'For scientific offices where roles overlap, coordination is weak, or the way of working no longer serves the company’s goals.',
    ),
    outcome: Bi(
      'تقييم للوضع التنظيمي والتشغيلي، وهيكل مقترح، وتوضيح للأدوار، وتوصيات لتحسين سير العمل.',
      'An assessment of the organization and the operation, a proposed structure, clarified roles, and recommendations for how work should move.',
    ),
    cta: Bi(
      'إذا كان المكتب العلمي يواجه صعوبة في توزيع الأدوار أو التنسيق، فلنبدأ بتقييم الوضع الحالي.',
      'If roles, coordination, or the flow of work are strained, start with a clear reading of the current office.',
    ),
    note: Bi(
      'يُنفذ المشروع ضمن نطاق متفق عليه، مع مراعاة القوانين والمتطلبات التنظيمية والمهنية في القطاع الصحي. المقترح ليس بديلًا عن الاستشارة القانونية أو التنظيمية المتخصصة عند الحاجة.',
      'The project stays within an agreed scope and respects the laws and the professional and regulatory requirements of healthcare. The proposal is not a substitute for specialist legal or regulatory advice when that is needed.',
    ),
  ),
  Service(
    slug: 'sales-restructuring',
    categoryId: 'organization',
    number: '07',
    title: Bi('إعادة هيكلة فرق المبيعات', 'Sales team restructuring'),
    headline: Bi(
      'هيكل بيعي يتناسب مع السوق، والأهداف، وإمكانات الشركة.',
      'A sales structure that fits the market, the goals, and what the company can carry.',
    ),
    intro: Bi(
      'فجوة المبيعات ليست دائمًا جهد الفريق. قد تأتي من توزيع المناطق، أو حجم التغطية، أو غموض المسؤوليات، أو مستويات الإشراف، أو آليات المتابعة. نقيّم الهيكل ونقترح تنظيمًا يدعم التغطية ووضوح الدور وإدارة الأداء.',
      'A sales gap is not always the effort of the team. It can come from territories, coverage, unclear responsibility, supervision, or follow-up. We assess the structure and propose an organization that supports coverage, role clarity, and performance management.',
    ),
    offers: [
      Bi(
        'تحليل الهيكل الحالي لفرق المبيعات.',
        'Analysis of the current sales structure.',
      ),
      Bi(
        'مراجعة توزيع المناطق والعملاء والمسؤوليات.',
        'Territories, customers, and responsibilities.',
      ),
      Bi(
        'تقييم مستويات الإشراف وآليات التواصل.',
        'Spans of supervision and how communication works.',
      ),
      Bi(
        'مراجعة اتساق الهيكل مع الأهداف التجارية.',
        'Whether the structure still matches commercial goals.',
      ),
      Bi(
        'تحديد الفجوات التنظيمية والتداخل في الأدوار.',
        'Organizational gaps and overlapping roles.',
      ),
      Bi(
        'خيارات لإعادة توزيع المسؤوليات أو تطوير الهيكل.',
        'Options for redistributing responsibility or developing the structure.',
      ),
      Bi(
        'مراجعة مؤشرات الأداء والمتابعة الإدارية.',
        'Performance measures and management follow-up.',
      ),
      Bi(
        'توصيات للتنسيق بين المبيعات والتسويق والإدارة.',
        'Recommendations for coordination between sales, marketing, and management.',
      ),
    ],
    audience: Bi(
      'للشركات التي تتوسع في أسواق جديدة، أو تعيد توزيع مناطقها، أو تواجه صعوبة في إدارة الفرق، أو تريد مواءمة الهيكل مع أهداف النمو.',
      'For companies entering new markets, redrawing territories, struggling to manage teams, or aligning structure with growth goals.',
    ),
    outcome: Bi(
      'تشخيص للهيكل الحالي، وتحليل للفجوات، وخيارات تنظيمية، وتوصيات لتطوير إدارة الفريق.',
      'A diagnosis of the current structure, the gaps, organizational options, and recommendations for managing the team.',
    ),
    cta: Bi(
      'تأكد أن هيكل الفريق يدعم أهدافك البيعية، ولا يعيق الوصول إليها.',
      'Make sure the structure of the team supports the sales goals, rather than standing in their way.',
    ),
    note: Bi(
      'تُبنى التوصيات على البيانات المتاحة وحجم الشركة وطبيعة السوق. لا تتضمن الخدمة تنفيذ التوظيف أو إنهاء العقود أو إدارة شؤون الموظفين إلا باتفاق مستقل.',
      'Recommendations are built on the data available, the size of the company, and the market. Hiring, ending contracts, and employee administration are not included unless agreed separately.',
    ),
  ),
  Service(
    slug: 'sales-training',
    categoryId: 'performance',
    number: '08',
    title: Bi('تدريب وتطوير فرق المبيعات', 'Sales team training'),
    headline: Bi(
      'ارفع كفاءة الفريق بمهارات عملية مرتبطة بواقع السوق.',
      'Raise the capability of the team with skills tied to the market they work in.',
    ),
    intro: Bi(
      'الأداء البيعي يحتاج أكثر من معرفة المنتج. يعتمد على فهم العميل، وإدارة الحوار، والاعتراضات، والتفاوض، والمتابعة، وتنظيم الوقت. نصمم البرنامج وفق نشاط الشركة واحتياج فريقها، مع التركيز على ما يمكن تطبيقه مباشرة.',
      'Selling well takes more than product knowledge. It depends on understanding the customer, running the conversation, handling objections, negotiating, following up, and organizing time. The program follows the company’s business and the team’s needs, and concentrates on what can be used immediately.',
    ),
    offers: [
      Bi('تقييم الاحتياجات التدريبية للفريق.', 'Assessment of the team’s training needs.'),
      Bi(
        'البيع الاستشاري وفهم احتياجات العملاء.',
        'Consultative selling and reading customer needs.',
      ),
      Bi(
        'التواصل والعرض والإقناع المهني.',
        'Communication, presentation, and professional persuasion.',
      ),
      Bi(
        'التعامل مع الاعتراضات والمواقف البيعية.',
        'Objections and real selling situations.',
      ),
      Bi(
        'التفاوض وبناء العلاقات المهنية.',
        'Negotiation and professional relationships.',
      ),
      Bi(
        'إدارة الوقت وتخطيط الزيارات والأولويات.',
        'Time, visit planning, and priorities.',
      ),
      Bi(
        'إدارة الحسابات ومتابعة الفرص.',
        'Account management and opportunity follow-up.',
      ),
      Bi(
        'مهارات الإشراف والتوجيه لمديري المبيعات.',
        'Supervision and coaching for sales managers.',
      ),
      Bi(
        'تقييم التدريب وتوصيات للتطوير.',
        'Evaluation of the training and recommendations afterward.',
      ),
    ],
    method: Bi(
      'نحدد أهداف التدريب من احتياج الشركة، ثم نختار المحتوى والتمارين لمستوى الفريق وطبيعة نشاطه. يمكن أن يكون العمل ورشة، أو برنامجًا متتابعًا، حسب الاتفاق.',
      'Training goals come from the company’s needs. Content and exercises then match the level of the team and the nature of the business. The form can be a workshop or a sequence of sessions, as agreed.',
    ),
    audience: Bi(
      'لفرق المبيعات ومديريها الذين يحتاجون مهارات قابلة للاستخدام في السوق الذي يعملون فيه.',
      'For sales teams and their managers who need skills they can use in the market they actually work in.',
    ),
    outcome: Bi(
      'برنامج منظم، ومواد متفق عليها، وتمارين عملية، وآلية لتقييم التعلم والتوصية بالخطوة التالية.',
      'A structured program, agreed materials, practical exercises, and a way to assess learning and recommend the next step.',
    ),
    cta: Bi(
      'طوّر مهارات الفريق، وامنحه أدوات يتعامل بها مع السوق بثقة.',
      'Develop the team’s skill, and give people tools they can trust in the market.',
    ),
  ),
  Service(
    slug: 'sales-policies',
    categoryId: 'performance',
    number: '09',
    title: Bi('السياسات البيعية والحملات', 'Sales policies and campaigns'),
    headline: Bi(
      'أهداف بيعية واضحة، وحوافز مدروسة، وحملات مرتبطة بأولويات العمل.',
      'Clear sales goals, considered incentives, and campaigns tied to business priorities.',
    ),
    intro: Bi(
      'السياسة البيعية والحملة الجيدة تحتاجان إلى هدف واضح، ومعايير عادلة، ومتابعة يمكن قياسها. التصميم الجيد لا ينظر إلى حجم المبيعات وحده. يراعي الربحية، والتغطية، وتوفر المنتجات، وطبيعة السوق، وسلوك العملاء.',
      'A useful sales policy or campaign needs a clear goal, fair criteria, and follow-up that can be measured. Good design does not look at sales volume alone. It also considers profit, coverage, product availability, the market, and how customers behave.',
    ),
    offers: [
      Bi(
        'مراجعة السياسات البيعية الحالية وفرص تحسينها.',
        'Review of current sales policies and where they can improve.',
      ),
      Bi(
        'المساهمة في تحديد الأهداف والمعايير البيعية.',
        'Contribution to sales goals and the criteria behind them.',
      ),
      Bi(
        'تصميم أطر الحوافز والمكافآت وفق المؤشرات المتفق عليها.',
        'Incentive and reward frames built on agreed measures.',
      ),
      Bi(
        'حملات تنشيط للمنتجات أو المناطق أو القنوات المستهدفة.',
        'Activation campaigns for products, territories, or channels.',
      ),
      Bi(
        'شروط المشاركة وآليات احتساب النتائج.',
        'Terms of participation and how results are calculated.',
      ),
      Bi(
        'مؤشرات الأداء وآليات المتابعة والتقييم.',
        'Performance measures and the rhythm of review.',
      ),
      Bi(
        'تحليل نتائج الحملات وتوصيات للتحسين.',
        'Analysis of campaign results and recommendations.',
      ),
      Bi(
        'تنسيق بين المبيعات والتسويق والتوزيع.',
        'Coordination across sales, marketing, and distribution.',
      ),
    ],
    method: Bi(
      'نبدأ بالهدف التجاري، ثم نراجع البيانات والعوامل المؤثرة، ونصمم آلية تناسب الموارد والمدة والقواعد المعتمدة لدى الشركة.',
      'We start with the commercial goal, review the data and the factors that move results, and design a mechanism that fits the resources, the duration, and the company’s own rules.',
    ),
    audience: Bi(
      'للشركات التي تطلق حملة بيعية، أو تعيد تصميم الحوافز، أو تريد ربط النشاط البيعي بأولوية تجارية واضحة.',
      'For companies launching a sales campaign, redesigning incentives, or tying selling activity to a clear commercial priority.',
    ),
    outcome: Bi(
      'سياسة أو تصميم حملة موثق: الأهداف، والمعايير، والشروط، وآلية القياس والمتابعة، ضمن نطاق المشروع.',
      'A documented policy or campaign design: goals, criteria, conditions, and the way results are measured and followed, within the project scope.',
    ),
    cta: Bi(
      'إذا كنت تخطط لحملة أو لنظام حوافز، فلنصمّم آلية واضحة تخدم الهدف ويمكن قياسها.',
      'If a campaign or an incentive system is on the table, let us design a mechanism that serves the goal and can be measured.',
    ),
    note: Bi(
      'تخضع الحملات والسياسات للموافقات الداخلية والأنظمة المحلية. لا تشمل ميزانيات الحوافز أو الخصومات أو المواد الترويجية أو التكاليف التشغيلية إلا إذا اتُّفق عليها صراحة.',
      'Campaigns and policies remain subject to internal approval and local rules. Incentive budgets, discounts, promotional materials, and operating costs are included only when they are explicitly agreed.',
    ),
  ),
];

class ModelCard {
  final String code;
  final Bi name;
  final Bi nature;
  final Bi opportunity;
  const ModelCard(this.code, this.name, this.nature, this.opportunity);
}

const businessModels = <ModelCard>[
  ModelCard(
    '01',
    Bi('تصنيع لصالح الغير', 'White label and contract manufacturing'),
    Bi(
      'مصنع ينتج لصالح شركات أخرى، أو تحت أسماء يحددها العميل.',
      'A plant that manufactures for other companies, or under names the client defines.',
    ),
    Bi(
      'تطوير قدرة التصنيع التعاقدي، والتفاوض، والتميز التشغيلي، واستقطاب العملاء.',
      'Stronger contract manufacturing, negotiation, operational distinction, and client acquisition.',
    ),
  ),
  ModelCard(
    '02',
    Bi('مالك العلامة', 'Brand owner'),
    Bi(
      'شركة تمتلك علامات تجارية وتدير محفظة منتجات.',
      'A company that owns brands and manages a portfolio of products.',
    ),
    Bi(
      'إدارة العلامات، والتموضع، واستراتيجيات المنتجات، والمنافسة، والتوسع.',
      'Brand management, positioning, product strategy, competition, and expansion.',
    ),
  ),
  ModelCard(
    '03',
    Bi('مصنع وشركة تجارية', 'Manufacturer and commercial company'),
    Bi(
      'مصنع يصنّع منتجاته ويدير تسويقها ومبيعاتها.',
      'A plant that manufactures its own products and also runs their marketing and sales.',
    ),
    Bi(
      'بناء منظومة تجارية كاملة، وربط التصنيع بالتسويق والمبيعات والتوزيع.',
      'A full commercial system, linking manufacturing with marketing, sales, and distribution.',
    ),
  ),
  ModelCard(
    '04',
    Bi('نموذج مختلط', 'Hybrid model'),
    Bi(
      'مصنع ينتج منتجاته وبعض المنتجات للغير، أو يجمع بين العلامة والتصنيع التعاقدي.',
      'A plant that makes its own products and some products for others, or combines brands with contract manufacturing.',
    ),
    Bi(
      'فصل نماذج العمل، وتخصيص الموارد، وإدارة التعارض بين الأولويات.',
      'Separating the business models, allocating resources, and managing competing priorities.',
    ),
  ),
];

class PathItem {
  final String number;
  final Bi title;
  final Bi englishName;
  final Bi forWhom;
  final Bi result;
  const PathItem(
    this.number,
    this.title,
    this.englishName,
    this.forWhom,
    this.result,
  );
}

const engagementPaths = <PathItem>[
  PathItem(
    '01',
    Bi('تأسيس الشركة الدوائية', 'Founding the pharmaceutical company'),
    Bi('Pharma Business Blueprint', 'Pharma Business Blueprint'),
    Bi(
      'لمستثمر يؤسس شركة تجارية أو تسويق أو علامات، أو لمصنع ينتقل من الإنتاج إلى نموذج تجاري.',
      'For an investor founding a commercial, marketing, or brand company, or a plant moving from production into a commercial model.',
    ),
    Bi(
      'نموذج عمل وخطة، وهيكل ووصف وظائف، وخطة تسويق، وموازنة، ومؤشرات، وخارطة لاثني عشر شهرًا.',
      'A business model and plan, structure and job descriptions, a marketing plan, a budget, measures, and a twelve-month roadmap.',
    ),
  ),
  PathItem(
    '02',
    Bi('تشخيص الشركة وإعادة الهيكلة', 'Company diagnosis and reset'),
    Bi(
      'Corporate Diagnostic & Transformation',
      'Corporate Diagnostic & Transformation',
    ),
    Bi(
      'لشركة قائمة لديها منتجات وناس ومبيعات، لكن كفاءتها أقل من قدرتها أو طموحها.',
      'For an existing company with products, people, and sales, whose performance is below its capability or its ambition.',
    ),
    Bi(
      'تشخيص، وخطة تحول، وتصميم تنظيمي، وخطة تسعين يومًا، ونظام مؤشرات.',
      'A diagnosis, a transformation plan, an organization design, a ninety-day plan, and a measurement system.',
    ),
  ),
  PathItem(
    '03',
    Bi('بناء منظومة التسويق الدوائي', 'A pharmaceutical marketing system'),
    Bi('Market to Brand', 'Market to Brand'),
    Bi(
      'لشركة تبيع دون منظومة تسويق، أو لقسم تسويق يعمل كإنتاج مواد لا كإدارة استراتيجية.',
      'For a company selling without a real marketing system, or a marketing department that produces materials rather than strategy.',
    ),
    Bi(
      'فهم سوق، واستراتيجية محفظة، وخطط علامات، ورزنامة، وموازنة، ومؤشرات، وإجراءات عمل.',
      'Market intelligence, portfolio strategy, brand plans, a calendar, a budget, measures, and operating procedures.',
    ),
  ),
  PathItem(
    '04',
    Bi('بناء العلامة الدوائية', 'Creating or rebuilding the brand'),
    Bi('Brand to Value', 'Brand to Value'),
    Bi(
      'لمنتج جيد غير متميّز، أو لاسم ضعيف، أو لمنتج يحتاج إعادة تموضع. ليس تصميم شعار فقط.',
      'For a good product that is not distinct, a weak name, or a product that needs a new position. This is not logo design alone.',
    ),
    Bi(
      'استراتيجية علامة، وتموضع، ونظام هوية، وخطة إطلاق، ومؤشرات أداء للعلامة.',
      'Brand strategy, positioning, an identity system, a launch plan, and brand performance measures.',
    ),
  ),
  PathItem(
    '05',
    Bi('بناء فريق المبيعات وإعادة تنظيمه', 'Sales force design'),
    Bi('Sales to Performance', 'Sales to Performance'),
    Bi(
      'لشركة لديها مندوبون ومشرفون دون النتائج المطلوبة، أو تريد فريقًا من الصفر.',
      'For a company with representatives and supervisors who are not reaching the result, or a company building a team from the start.',
    ),
    Bi(
      'هيكل، ومناطق، ووصف وظائف، وأهداف، ومؤشرات، وحوافز، وتقارير، ونظام متابعة ميدانية.',
      'Structure, territories, job descriptions, targets, measures, incentives, reporting, and a field follow-up system.',
    ),
  ),
  PathItem(
    '06',
    Bi('أكاديمية التسويق والمبيعات', 'Commercial academy'),
    Bi('Learn to Perform', 'Learn to Perform'),
    Bi(
      'برنامج كفاءات حسب الوظيفة، لا دورات تُباع بالساعات. تقييم قبل التدريب ومتابعة بعده.',
      'A competency program by role, not courses sold by the hour. Assessment before training, and follow-up after it.',
    ),
    Bi(
      'إطار كفاءات، وتدريب على واقع الشركة، وتطبيق ميداني، وتقرير للإدارة عن تطور الفريق.',
      'A competency frame, training on the company’s reality, field application, and a report to management on how the team developed.',
    ),
  ),
  PathItem(
    '07',
    Bi('خطة المبيعات والنمو', 'Sales growth and commercial planning'),
    Bi('Plan to Grow', 'Plan to Grow'),
    Bi(
      'لشركة تريد زيادة المبيعات، أو حصتها، أو توسعها الجغرافي، أو أداء محفظتها.',
      'For a company that wants higher sales, a larger share, geographic expansion, or a stronger portfolio.',
    ),
    Bi(
      'خطة مبيعات سنوية، وتوقع، وخطط مناطق وعملاء ومنتجات، وتنفيذ شهري، ولوحة متابعة.',
      'An annual sales plan, a forecast, territory, customer, and product plans, monthly execution, and a dashboard.',
    ),
  ),
  PathItem(
    '08',
    Bi('تكامل الإدارات', 'Connecting the departments'),
    Bi('Connect to Perform', 'Connect to Perform'),
    Bi(
      'لشركة إداراتها موجودة في الهيكل، لكنها لا تعمل كمنظومة واحدة.',
      'For a company whose departments exist on the chart, but do not work as one system.',
    ),
    Bi(
      'توضيح أدوار، وخريطة عمليات، ومسؤوليات قرار، واجتماعات، ومؤشرات مربوطة، وإجراءات.',
      'Clearer roles, a process map, decision responsibilities, a meeting rhythm, aligned measures, and procedures.',
    ),
  ),
  PathItem(
    '09',
    Bi('قيادة تجارية بدوام جزئي', 'Fractional commercial leadership'),
    Bi('Grow with a Partner', 'Grow with a Partner'),
    Bi(
      'لشركة لا تريد توظيف مدير تسويق أو مدير تجاري بدوام كامل، وتحتاج خبرة قيادية مستمرة بحدود تعاقدية واضحة.',
      'For a company that does not want a full-time marketing or commercial director, and needs continued leadership within a clear contract.',
    ),
    Bi(
      'اجتماعات دورية، ومراجعة خطط وأداء، ودعم قرارات، ومتابعة تنفيذ، ومؤشرات.',
      'A regular meeting rhythm, review of plans and performance, support for decisions, follow-up on execution, and measures.',
    ),
  ),
];
