class ExamBankSeed {
  static final List<Map<String, dynamic>> rawQuestions = [
    {
      'id': 1,
      'section': 'نظري',
      'question': 'ما المقصود بلغة C++؟',
      'answer':
          'C++ هي لغة برمجة متعددة الأغراض تجمع بين البرمجة الإجرائية والبرمجة كائنية التوجه (OOP). طوّرها Bjarne Stroustrup في مختبرات Bell عام 1979 كامتداد للغة C، وتتميز بالسرعة والكفاءة والتحكم المباشر في الذاكرة، وتُستخدم في أنظمة التشغيل، الألعاب، البرامج المكتبية، والأنظمة المدمجة.',
    },
    {
      'id': 2,
      'section': 'نظري',
      'question': 'من هو مخترع لغة C++؟',
      'answer': 'Bjarne Stroustrup (بيارن ستروستروب) عام 1979 في مختبرات Bell.',
    },
    {
      'id': 3,
      'section': 'نظري',
      'question': 'ما الفرق بين لغة C و C++؟',
      'answer':
          'C لغة إجرائية (Procedural) فقط، بينما C++ تدعم البرمجة الإجرائية والبرمجة كائنية التوجه (OOP) مثل الكلاسات والوراثة وتعدد الأشكال. C++ تضيف ميزات مثل Classes، Templates، Exceptions، STL، وتسمح بالتحكم في الذاكرة عبر المؤشرات.',
    },
    {
      'id': 4,
      'section': 'نظري',
      'question': 'ما المقصود بالـ Compiler (المترجم)؟',
      'answer':
          'الـ Compiler هو برنامج يحوّل الكود المصدري (Source Code) المكتوب بلغة عالية المستوى إلى لغة الآلة (Machine Code) أو ملف تنفيذي (.exe) يفهمه المعالج.',
    },
    {
      'id': 5,
      'section': 'نظري',
      'question': 'ما وظيفة الأمر #include <iostream>؟',
      'answer':
          '#include هو توجيه للمعالج الأولي يضم محتوى ملف الرأس <iostream> إلى البرنامج. مكتبة <iostream> تحتوي على أدوات الإدخال والإخراج القياسية مثل cout و cin.',
    },
    {
      'id': 6,
      'section': 'نظري',
      'question': 'ما وظيفة الدالة main()؟',
      'answer':
          'main() هي نقطة بداية تنفيذ أي برنامج C++. التنفيذ يبدأ منها دائماً. لا يمكن تشغيل أي برنامج بدونها.',
    },
    {
      'id': 7,
      'section': 'نظري',
      'question': 'ما الفرق بين cout و cin؟',
      'answer':
          'cout: أداة الإخراج القياسية تُستخدم لطباعة البيانات على الشاشة، وتُستخدم مع العامل <<.\ncin: أداة الإدخال القياسية تُستخدم لقراءة البيانات من المستخدم، وتُستخدم مع العامل >>.',
    },
    {
      'id': 8,
      'section': 'نظري',
      'question': 'ما وظيفة return 0؟',
      'answer':
          'return 0; في نهاية main ترجع القيمة 0 إلى نظام التشغيل، ومعناها أن البرنامج انتهى بنجاح.',
    },
    {
      'id': 9,
      'section': 'نظري',
      'question': 'ما المقصود بالمتغير (Variable)؟',
      'answer':
          'المتغير هو اسم (مكان في الذاكرة) يُستخدم لتخزين قيمة معينة، وله نوع (Type) يحدد نوع البيانات التي يمكن تخزينها.',
    },
    {
      'id': 10,
      'section': 'نظري',
      'question': 'ما قواعد تسمية المتغيرات؟',
      'answer':
          '1) يبدأ بحرف أو (_) underscore ولا يبدأ برقم.\n2) يتكون من حروف وأرقام و(_) فقط.\n3) لا يكون كلمة محجوزة مثل int, return, for.\n4) حساس لحالة الأحرف (case-sensitive).',
    },
    {
      'id': 11,
      'section': 'نظري',
      'question': 'ما الفرق بين المتغير والثابت؟',
      'answer':
          'المتغير: يمكن تغيير قيمته أثناء البرنامج.\nالثابت: لا يمكن تغيير قيمته بعد تعريفه، ويُعرّف باستخدام const.',
    },
    {
      'id': 12,
      'section': 'نظري',
      'question': 'ما المقصود بأنواع البيانات (Data Types)؟',
      'answer':
          'أنواع البيانات هي تصنيف يحدد نوع القيمة التي يمكن تخزينها في المتغير، ويحدد حجم الذاكرة المحجوزة والعمليات المسموحة.',
    },
    {
      'id': 13,
      'section': 'نظري',
      'question': 'اذكر أنواع البيانات الأساسية في C++.',
      'answer':
          'int (أعداد صحيحة)، float (أعداد عشرية بدقة عادية)، double (أعداد عشرية بدقة عالية)، char (حرف واحد)، bool (قيمة منطقية)، void (بدون قيمة).',
    },
    {
      'id': 14,
      'section': 'نظري',
      'question': 'ما الفرق بين int و float و double؟',
      'answer':
          'int: للأعداد الصحيحة بدون كسور.\nfloat: للأعداد العشرية بدقة ~6-7 أرقام.\ndouble: للأعداد العشرية بدقة ~15 رقماً.',
    },
    {
      'id': 15,
      'section': 'نظري',
      'question': 'ما وظيفة النوع char؟',
      'answer':
          'char يُستخدم لتخزين حرف واحد بين علامتي تنصيص مفردتين، مثل: char grade = \'A\';',
    },
    {
      'id': 16,
      'section': 'نظري',
      'question': 'ما وظيفة النوع bool؟',
      'answer':
          'bool يُستخدم لتخزين قيمة منطقية (صح/خطأ)، وقيمه إما true أو false.',
    },
    {
      'id': 17,
      'section': 'نظري',
      'question': 'ما المقصود بالتحويل بين أنواع البيانات؟',
      'answer':
          'هو تحويل قيمة من نوع بيانات إلى نوع آخر. نوعان: Implicit (تلقائي) و Explicit (يدوي باستخدام static_cast مثلاً).',
    },
    {
      'id': 18,
      'section': 'نظري',
      'question': 'ما الفرق بين العمليات الحسابية وعمليات المقارنة؟',
      'answer':
          'الحسابية: تُجرى على الأرقام وتنتج قيمة رقمية (+، -، *، /، %).\nالمقارنة: تقارن بين قيمتين وتنتج قيمة منطقية (==، !=، >، <).',
    },
    {
      'id': 19,
      'section': 'نظري',
      'question': 'ما المقصود بالمعاملات المنطقية؟',
      'answer':
          'معاملات تُستخدم لدمج شرطين أو أكثر: && (AND)، || (OR)، ! (NOT).',
    },
    {
      'id': 20,
      'section': 'نظري',
      'question': 'ما الفرق بين = و ==؟',
      'answer':
          '= هو عامل الإسناد (Assignment): يخزن قيمة في متغير.\n== هو عامل المقارنة (Equality): يقارن بين قيمتين ويرجع true إذا كانتا متساويتين.',
    },

    // ==================== اختيار من متعدد ====================
    {
      'id': 21,
      'section': 'اختيار من متعدد',
      'question': 'ما الأمر المستخدم لطباعة نص على الشاشة؟',
      'answer': 'cout (الخيار ب).',
    },
    {
      'id': 22,
      'section': 'اختيار من متعدد',
      'question': 'أي نوع بيانات يُستخدم للأعداد الصحيحة؟',
      'answer': 'int (الخيار ج).',
    },
    {
      'id': 23,
      'section': 'اختيار من متعدد',
      'question': 'ما الرمز المستخدم لإنهاء التعليمة؟',
      'answer': 'الفاصلة المنقوطة ; (الخيار ب).',
    },
    {
      'id': 24,
      'section': 'اختيار من متعدد',
      'question': 'ما وظيفة cin؟',
      'answer': 'إدخال البيانات من المستخدم (الخيار ب).',
    },
    {
      'id': 25,
      'section': 'اختيار من متعدد',
      'question': 'أي عامل يُستخدم للمقارنة بين قيمتين متساويتين؟',
      'answer': '== (الخيار ب).',
    },
    {
      'id': 26,
      'section': 'اختيار من متعدد',
      'question': 'أي حلقة تكرار تُنفذ الأوامر طالما الشرط صحيح؟',
      'answer': 'while (الخيار ب).',
    },
    {
      'id': 27,
      'section': 'اختيار من متعدد',
      'question': 'ما وظيفة break؟',
      'answer': 'إنهاء الحلقة أو الخروج من switch (الخيار أ).',
    },
    {
      'id': 28,
      'section': 'اختيار من متعدد',
      'question': 'أي من التالي يُستخدم لتخزين عدد عشري؟',
      'answer': 'float (الخيار ج).',
    },
    {
      'id': 29,
      'section': 'اختيار من متعدد',
      'question': 'أي جملة تعريف متغير صحيحة؟',
      'answer': 'int x; (الخيار أ).',
    },
    {
      'id': 30,
      'section': 'اختيار من متعدد',
      'question': 'ما ناتج 10 % 3؟',
      'answer': '1 (الخيار ب)، لأن باقي قسمة 10 على 3 هو 1.',
    },
    {
      'id': 31,
      'section': 'اختيار من متعدد',
      'question': 'أي كلمة تُستخدم لتعريف دالة لا ترجع قيمة؟',
      'answer': 'void (الخيار ج).',
    },
    {
      'id': 32,
      'section': 'اختيار من متعدد',
      'question': 'ما الفهرس الأول للمصفوفة في C++؟',
      'answer': '0 (الخيار أ).',
    },
    {
      'id': 33,
      'section': 'اختيار من متعدد',
      'question': 'كيف ننشئ كائناً من Class؟',
      'answer': 'نكتب اسم الصنف ثم اسم الكائن (الخيار ج).',
    },
    {
      'id': 34,
      'section': 'اختيار من متعدد',
      'question': 'أي عامل يُستخدم لحساب باقي القسمة؟',
      'answer': '% (عامل باقي القسمة Modulus).',
    },
    {
      'id': 35,
      'section': 'اختيار من متعدد',
      'question': 'أي من التالي يُستخدم للربط المنطقي AND؟',
      'answer': '&& (الخيار ب).',
    },

    // ==================== صح أو خطأ ====================
    {
      'id': 36,
      'section': 'صح أو خطأ',
      'question': 'لغة ++C تدعم البرمجة كائنية التوجه.',
      'answer': 'صح.',
    },
    {
      'id': 37,
      'section': 'صح أو خطأ',
      'question': 'تُستخدم cout لإدخال البيانات.',
      'answer': 'خطأ، cout للإخراج (الطباعة)، و cin للإدخال.',
    },
    {
      'id': 38,
      'section': 'صح أو خطأ',
      'question': 'يمكن تعريف متغير من نوع int.',
      'answer': 'صح.',
    },
    {
      'id': 39,
      'section': 'صح أو خطأ',
      'question': 'الرمز == يُستخدم للمقارنة.',
      'answer': 'صح.',
    },
    {
      'id': 40,
      'section': 'صح أو خطأ',
      'question': 'تبدأ تنفيذ البرامج عادةً من الدالة main.',
      'answer': 'صح.',
    },
    {
      'id': 41,
      'section': 'صح أو خطأ',
      'question': 'يمكن استخدام if لاتخاذ القرارات.',
      'answer': 'صح.',
    },
    {
      'id': 42,
      'section': 'صح أو خطأ',
      'question': 'تُستخدم for للتكرار.',
      'answer': 'صح.',
    },
    {
      'id': 43,
      'section': 'صح أو خطأ',
      'question': 'النوع char يخزن حرفاً واحداً.',
      'answer': 'صح.',
    },
    {
      'id': 44,
      'section': 'صح أو خطأ',
      'question': 'الرمز % يُستخدم لحساب باقي القسمة.',
      'answer': 'صح.',
    },
    {
      'id': 45,
      'section': 'صح أو خطأ',
      'question': 'يمكن أن تحتوي الحلقة على حلقة أخرى.',
      'answer': 'صح (الحلقات المتداخلة Nested Loops).',
    },

    // ==================== أكمل الفراغ ====================
    {
      'id': 46,
      'section': 'أكمل الفراغ',
      'question': 'الأمر المستخدم لإدخال البيانات هو ____.',
      'answer': 'cin',
    },
    {
      'id': 47,
      'section': 'أكمل الفراغ',
      'question': 'الأمر المستخدم لإخراج البيانات هو ____.',
      'answer': 'cout',
    },
    {
      'id': 48,
      'section': 'أكمل الفراغ',
      'question': 'الدالة الرئيسية في البرنامج هي ____.',
      'answer': 'main',
    },
    {
      'id': 49,
      'section': 'أكمل الفراغ',
      'question': 'نوع البيانات للأعداد الصحيحة هو ____.',
      'answer': 'int',
    },
    {
      'id': 50,
      'section': 'أكمل الفراغ',
      'question': 'نوع البيانات للأعداد العشرية هو ____.',
      'answer': 'double (أو float)',
    },
    {
      'id': 51,
      'section': 'أكمل الفراغ',
      'question': 'الرمز المستخدم للمقارنة (التساوي) هو ____.',
      'answer': '==',
    },
    {
      'id': 52,
      'section': 'أكمل الفراغ',
      'question': 'الكلمة المستخدمة لتعريف ثابت هي ____.',
      'answer': 'const',
    },
    {
      'id': 53,
      'section': 'أكمل الفراغ',
      'question': 'تُستخدم جملة ____ لاتخاذ القرارات.',
      'answer': 'if (مع else)',
    },
    {
      'id': 54,
      'section': 'أكمل الفراغ',
      'question': 'تُستخدم حلقة ____ لتكرار الأوامر.',
      'answer': 'for (أو while / do-while)',
    },
    {
      'id': 55,
      'section': 'أكمل الفراغ',
      'question': 'تُستخدم الكلمة ____ لإنهاء الحلقة.',
      'answer': 'break',
    },

    // ==================== أكواد عملية ====================
    {
      'id': 56,
      'section': 'أكواد عملية',
      'question': 'اكتب برنامج C++ لطباعة اسمك على الشاشة.',
      'answer':
          '#include <iostream>\nusing namespace std;\nint main() {\n  cout << "Ali" << endl;\n  return 0;\n}',
    },
    {
      'id': 57,
      'section': 'أكواد عملية',
      'question': 'اكتب برنامجاً لإدخال عددين وحساب مجموعهما.',
      'answer':
          '#include <iostream>\nusing namespace std;\nint main() {\n  int a, b;\n  cin >> a >> b;\n  cout << "Sum = " << a + b << endl;\n  return 0;\n}',
    },
    {
      'id': 58,
      'section': 'أكواد عملية',
      'question': 'اكتب برنامجاً لحساب الفرق بين عددين.',
      'answer':
          '#include <iostream>\nusing namespace std;\nint main() {\n  int a, b;\n  cin >> a >> b;\n  cout << a - b << endl;\n  return 0;\n}',
    },
    {
      'id': 59,
      'section': 'أكواد عملية',
      'question': 'اكتب برنامجاً لحساب حاصل ضرب عددين.',
      'answer':
          '#include <iostream>\nusing namespace std;\nint main() {\n  int a, b;\n  cin >> a >> b;\n  cout << a * b << endl;\n  return 0;\n}',
    },
    {
      'id': 60,
      'section': 'أكواد عملية',
      'question': 'اكتب برنامجاً لحساب مساحة المستطيل.',
      'answer':
          '#include <iostream>\nusing namespace std;\nint main() {\n  double length, width;\n  cin >> length >> width;\n  cout << "Area = " << length * width << endl;\n  return 0;\n}',
    },
    {
      'id': 61,
      'section': 'أكواد عملية',
      'question': 'اكتب برنامجاً لحساب مساحة الدائرة.',
      'answer':
          '#include <iostream>\nusing namespace std;\nint main() {\n  double r;\n  cin >> r;\n  cout << "Area = " << 3.14159 * r * r << endl;\n  return 0;\n}',
    },
    {
      'id': 62,
      'section': 'أكواد عملية',
      'question': 'اكتب برنامجاً لتحديد إذا كان العدد موجباً أو سالباً.',
      'answer':
          '#include <iostream>\nusing namespace std;\nint main() {\n  int x;\n  cin >> x;\n  if (x > 0) cout << "Positive";\n  else if (x < 0) cout << "Negative";\n  else cout << "Zero";\n  return 0;\n}',
    },
    {
      'id': 63,
      'section': 'أكواد عملية',
      'question': 'اكتب برنامجاً لتحديد إذا كان العدد زوجياً أو فردياً.',
      'answer':
          '#include <iostream>\nusing namespace std;\nint main() {\n  int x;\n  cin >> x;\n  if (x % 2 == 0) cout << "Even";\n  else cout << "Odd";\n  return 0;\n}',
    },
    {
      'id': 64,
      'section': 'أكواد عملية',
      'question': 'اكتب برنامجاً لإيجاد أكبر عدد بين عددين.',
      'answer':
          '#include <iostream>\nusing namespace std;\nint main() {\n  int a, b;\n  cin >> a >> b;\n  if (a > b) cout << a;\n  else cout << b;\n  return 0;\n}',
    },
    {
      'id': 65,
      'section': 'أكواد عملية',
      'question': 'اكتب برنامجاً لإيجاد أكبر عدد بين ثلاثة أعداد.',
      'answer':
          '#include <iostream>\nusing namespace std;\nint main() {\n  int a, b, c;\n  cin >> a >> b >> c;\n  if (a >= b && a >= c) cout << a;\n  else if (b >= a && b >= c) cout << b;\n  else cout << c;\n  return 0;\n}',
    },
    {
      'id': 66,
      'section': 'أكواد عملية',
      'question': 'اكتب برنامجاً لحساب مجموع الأعداد من 1 إلى 10.',
      'answer':
          '#include <iostream>\nusing namespace std;\nint main() {\n  int sum = 0;\n  for (int i = 1; i <= 10; i++) sum += i;\n  cout << sum << endl;\n  return 0;\n}',
    },
    {
      'id': 67,
      'section': 'أكواد عملية',
      'question': 'اكتب برنامجاً لطباعة جدول الضرب.',
      'answer':
          '#include <iostream>\nusing namespace std;\nint main() {\n  int n;\n  cin >> n;\n  for (int i = 1; i <= 10; i++)\n    cout << n << " x " << i << " = " << n * i << endl;\n  return 0;\n}',
    },
    {
      'id': 68,
      'section': 'أكواد عملية',
      'question': 'اكتب برنامجاً لحساب مضروب عدد (Factorial).',
      'answer':
          '#include <iostream>\nusing namespace std;\nint main() {\n  int n;\n  long long fact = 1;\n  cin >> n;\n  for (int i = 1; i <= n; i++) fact *= i;\n  cout << fact << endl;\n  return 0;\n}',
    },
    {
      'id': 69,
      'section': 'أكواد عملية',
      'question': 'اكتب برنامجاً لطباعة الأعداد الزوجية من 1 إلى 100.',
      'answer':
          '#include <iostream>\nusing namespace std;\nint main() {\n  for (int i = 1; i <= 100; i++)\n    if (i % 2 == 0) cout << i << " ";\n  return 0;\n}',
    },
    {
      'id': 70,
      'section': 'أكواد عملية',
      'question': 'اكتب برنامجاً لحساب متوسط ثلاث درجات.',
      'answer':
          '#include <iostream>\nusing namespace std;\nint main() {\n  double g1, g2, g3;\n  cin >> g1 >> g2 >> g3;\n  cout << (g1 + g2 + g3) / 3 << endl;\n  return 0;\n}',
    },

    // ==================== موضوعات متقدمة ====================
    {
      'id': 71,
      'section': 'موضوعات متقدمة',
      'question': 'ما المقصود بالمصفوفات (Arrays)؟',
      'answer':
          'المصفوفة هي مجموعة من العناصر من نفس النوع، تُخزن في الذاكرة بشكل متتابع، ويُشار لكل عنصر بفهرس (Index) يبدأ من 0.',
    },
    {
      'id': 72,
      'section': 'موضوعات متقدمة',
      'question': 'كيف نعرّف مصفوفة في C++؟',
      'answer':
          'الصيغة: type name[size]; أو type name[size] = {values};\nمثال: int arr[5]; أو int arr[3] = {10, 20, 30};',
    },
    {
      'id': 73,
      'section': 'موضوعات متقدمة',
      'question': 'ما المقصود بالدوال (Functions)؟',
      'answer':
          'الدالة هي كتلة من الكود لها اسم وتؤدي مهمة معينة، ويمكن استدعاؤها أكثر من مرة. تساعد على تنظيم الكود وإعادة استخدامه.',
    },
    {
      'id': 74,
      'section': 'موضوعات متقدمة',
      'question': 'ما الفرق بين الدالة التي ترجع قيمة والدالة void؟',
      'answer':
          'الدالة التي ترجع قيمة (مثل int، double) تعيد قيمة بعد التنفيذ يمكن استخدامها في التعبيرات.\nأما دالة void فلا ترجع أي قيمة، وتُستخدم لتنفيذ مهمة فقط مثل الطباعة.',
    },
    {
      'id': 75,
      'section': 'موضوعات متقدمة',
      'question': 'ما المقصود بالاستدعاء الذاتي (Recursion)؟',
      'answer':
          'الاستدعاء الذاتي هو استدعاء الدالة لنفسها داخل جسمها. تُستخدم لحل مسائل مثل: Factorial، Fibonacci. يجب أن يكون فيها شرط أساسي (Base Case) لإيقاف الاستدعاء المتكرر.',
    },
    {
      'id': 76,
      'section': 'موضوعات متقدمة',
      'question': 'ما المقصود بالمؤشرات (Pointers)؟',
      'answer':
          'المؤشر هو متغير يخزن عنوان ذاكرة متغير آخر. يُعرف باستخدام * مثل: int* p; ويمكن إسناد عنوان متغير إليه باستخدام & (مثل: p = &x;) والوصول للقيمة عبر *p.',
    },
    {
      'id': 77,
      'section': 'موضوعات متقدمة',
      'question': 'ما المقصود بالمرجع (Reference)؟',
      'answer':
          'المرجع هو اسم بديل (Alias) لمتغير موجود. يُعرّف باستخدام & في الإعلان، مثل: int& ref = x;.',
    },
    {
      'id': 78,
      'section': 'موضوعات متقدمة',
      'question': 'ما الفرق بين Pass by Value و Pass by Reference؟',
      'answer':
          'Pass by Value: تمرر نسخة من القيمة للدالة، فالتعديل لا يؤثر على المتغير الأصلي.\nPass by Reference: تمرر عنوان/مرجع المتغير، فالتعديل داخل الدالة يؤثر على المتغير الأصلي.',
    },
    {
      'id': 79,
      'section': 'موضوعات متقدمة',
      'question': 'ما المقصود بالبرمجة كائنية التوجه (OOP)؟',
      'answer':
          'OOP هو أسلوب برمجي ينظم الكود حول الكائنات (Objects) والكلاسات (Classes) بدل الدوال والإجراءات. يعتمد على مبادئ: التغليف، الوراثة، وتعدد الأشكال.',
    },
    {
      'id': 80,
      'section': 'موضوعات متقدمة',
      'question': 'ما الفرق بين Class و Object؟',
      'answer':
          'Class: هو قالب أو مخطط (Blueprint) يصف خصائص ودوال الكائن.\nObject: هو نسخة حقيقية من الكلاس تُنشأ في الذاكرة، مثل Student s1;.',
    },
    {
      'id': 81,
      'section': 'موضوعات متقدمة',
      'question': 'ما المقصود بالوراثة (Inheritance)؟',
      'answer':
          'الوراثة هي خاصية تسمح لكلاس مشتق (Derived) أن يرث خصائص ودوال كلاس أساسي (Base). الهدف: إعادة استخدام الكود.',
    },
    {
      'id': 82,
      'section': 'موضوعات متقدمة',
      'question': 'ما المقصود بتعدد الأشكال (Polymorphism)؟',
      'answer':
          'تعدد الأشكال يعني قدرة دالة واحدة على التصرف بطرق مختلفة حسب الكائن الذي يستدعيها.',
    },
    {
      'id': 83,
      'section': 'موضوعات متقدمة',
      'question': 'ما المقصود بالتغليف (Encapsulation)؟',
      'answer':
          'التغليف هو إخفاء البيانات الحساسة داخل الكلاس (بجعلها private) والسماح بالوصول لها فقط عبر دوال public (getters/setters).',
    },
    {
      'id': 84,
      'section': 'موضوعات متقدمة',
      'question': 'ما وظيفة الـ Constructor (المنشئ)؟',
      'answer':
          'الـ Constructor هو دالة خاصة تحمل نفس اسم الكلاس، وتُنفّذ تلقائياً عند إنشاء كائن، وتُستخدم لتهيئة الخصائص.',
    },
    {
      'id': 85,
      'section': 'موضوعات متقدمة',
      'question': 'ما الفرق بين public و private و protected؟',
      'answer':
          'public: الأعضاء متاحة للوصول من أي مكان.\nprivate: الأعضاء متاحة فقط داخل الكلاس نفسه.\nprotected: الأعضاء متاحة داخل الكلاس والكلاسات المشتقة فقط.',
    },
  ];
}
