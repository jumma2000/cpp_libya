class LessonsSeedExtra {
  static final List<Map<String, dynamic>> rawLessons = [
    {
      'id': 4,
      'stage': 'الأساسيات',
      'title': 'الإدخال من المستخدم cin والجمل الشرطية if / else',
      'explanation':
          'في الدروس السابقة تعلمنا كيف نطبع على الشاشة باستعمال cout. لكن في كثير من الأحيان نحتاج نستقبل قيمة من المستخدم (مثلاً: العمر، الدرجة، الاسم) عشان نعالجها.\n\n'
          '1. الإدخال باستعمال cin:\n'
          '- نستخدم cin مع العامل >> لاستقبال القيمة من لوحة المفاتيح.\n'
          '- مثال: cin >> age; (يخزن القيمة اللي يدخلها المستخدم في المتغير age).\n'
          '- مهم: اتجاه الأسهم في cin هو >> (عكس cout).\n\n'
          '2. الجمل الشرطية if / else:\n'
          '- if (شرط) { ... } : تنفذ الكود إذا تحقق الشرط.\n'
          '- else { ... } : تنفذ الكود إذا لم يتحقق الشرط.\n'
          '- الشرط يكون بين قوسين دائريين، والمقارنة تكون بـ == (مقارنة) مش = (إسناد).\n\n'
          'أشهر عوامل المقارنة: == (يساوي)، != (لا يساوي)، > (أكبر)، < (أصغر)، >= (أكبر أو يساوي)، <= (أصغر أو يساوي).',
      'examWarning':
          'رد بالك في الامتحان: الخلط بين = (إسناد) و == (مقارنة) داخل شرط if غلطة شائعة جداً وتطلع نتائج غلط. مثلاً: if (x = 5) راح يعطي قيمة 5 للمتغير x بدل ما يقارن.',
      'examples': [
        {
          'title': 'التحقق من درجة النجاح',
          'code': '#include <iostream>\nusing namespace std;\n\nint main() {\n  int mark = 65;\n  if (mark >= 50) {\n    cout << "Pass" << endl;\n  } else {\n    cout << "Fail" << endl;\n  }\n  return 0;\n}',
          'output': 'Pass',
        },
        {
          'title': 'قراءة العمر من المستخدم',
          'code': '#include <iostream>\nusing namespace std;\n\nint main() {\n  int age;\n  cout << "Enter age: ";\n  cin >> age;\n  cout << "Your age is " << age << endl;\n  return 0;\n}',
          'output': 'Enter age: 20\nYour age is 20',
        },
        {
          'title': 'مقارنة رقمين',
          'code': '#include <iostream>\nusing namespace std;\n\nint main() {\n  int a = 10, b = 20;\n  if (a > b) {\n    cout << "a is bigger";\n  } else {\n    cout << "b is bigger";\n  }\n  return 0;\n}',
          'output': 'b is bigger',
        },
      ],
      'quiz': [
        {
          'question': 'أي عامل يُستخدم لمقارنة تساوي قيمتين داخل if؟',
          'options': ['=', '==', '!='],
          'correctIndex': 1,
          'explanation': 'المقارنة تكون بـ == أما = فتُستخدم للإسناد.',
        },
        {
          'question': 'تُنفّذ كتلة else عندما يكون شرط if خاطئاً.',
          'options': ['صح', 'خطأ'],
          'correctIndex': 0,
          'explanation': 'صح، else تعمل كمسار بديل عند عدم تحقق الشرط.',
        },
        {
          'question': 'أي أداة تُستخدم غالباً لقراءة إدخال من لوحة المفاتيح؟',
          'options': ['cout', 'cin', 'endl'],
          'correctIndex': 1,
          'explanation': 'cin تستقبل البيانات المدخلة من المستخدم.',
        },
        {
          'question': 'ما نوع العامل المستخدم مع cin؟',
          'options': ['<<', '>>', '=='],
          'correctIndex': 1,
          'explanation': 'cin تستعمل >> لاستقبال القيمة من المستخدم.',
        },
        {
          'question': 'هل يمكن استخدام else بدون if قبلها؟',
          'options': ['لا، يجب أن تسبقها if', 'نعم، دائماً', 'فقط في الحلقات'],
          'correctIndex': 0,
          'explanation': 'else لا تعمل إلا بعد if.',
        },
        {
          'question': 'ما نتيجة الشرط: 50 >= 50؟',
          'options': ['صح', 'خطأ', 'خطأ نحوي'],
          'correctIndex': 0,
          'explanation': 'الشرط صحيح لأن 50 تساوي 50.',
        },
        {
          'question': 'ماذا يطبع الكود:\nint x = 10;\nif (x > 5) cout << "Big";\nelse cout << "Small";',
          'options': ['Big', 'Small', 'خطأ'],
          'correctIndex': 0,
          'explanation': 'لأن 10 > 5 فالشرط صحيح ويطبع Big.',
        },
        {
          'question': 'أي جملة if صحيحة؟',
          'options': ['if (x == 5) { ... }', 'if x == 5 { ... }', 'if (x = 5) { ... }'],
          'correctIndex': 0,
          'explanation': 'الشرط لازم يكون بين قوسين دائريين، والمقارنة بـ ==.',
        },
        {
          'question': 'ما الفرق بين = و ==؟',
          'options': ['= إسناد، == مقارنة', 'لا فرق', '= مقارنة، == إسناد'],
          'correctIndex': 0,
          'explanation': '= تخزن القيمة، == تقارن بين قيمتين.',
        },
        {
          'question': 'ماذا يطبع الكود:\nint a = 3, b = 7;\nif (a > b) cout << a;\nelse cout << b;',
          'options': ['3', '7', 'خطأ'],
          'correctIndex': 1,
          'explanation': 'الشرط خاطئ (3 > 7 غير صحيح)، فينفذ else ويطبع b = 7.',
        },
        {
          'question': 'ما اسم العامل الذي يعني "لا يساوي" في C++؟',
          'options': ['!=', '<>', '=='],
          'correctIndex': 0,
          'explanation': '!= هو عامل عدم التساوي في C++.',
        },
        {
          'question': 'هل يمكن استخدام cin لقراءة نص (string)؟',
          'options': ['نعم', 'لا، فقط للأرقام', 'فقط مع cout'],
          'correctIndex': 0,
          'explanation': 'cin تقدر تقرأ نصوص وأرقام حسب نوع المتغير.',
        },
        {
          'question': 'ماذا يطبع:\nint x = 5;\nif (x == 5) cout << "Yes";',
          'options': ['Yes', 'لا يطبع شيئاً', 'خطأ'],
          'correctIndex': 0,
          'explanation': 'الشرط صحيح (5 == 5) فيطبع Yes.',
        },
        {
          'question': 'إذا كان الشرط خاطئاً ولا يوجد else، ماذا يحدث؟',
          'options': ['يتخطى الكتلة ويكمل بعد if', 'يتوقف البرنامج', 'يطبع خطأ'],
          'correctIndex': 0,
          'explanation': 'إذا الشرط خاطئ وما فيه else، يتخطى البرنامج الكتلة ويكمل.',
        },
        {
          'question': 'ما نتيجة الشرط: 7 < 3؟',
          'options': ['صح', 'خطأ', 'خطأ نحوي'],
          'correctIndex': 1,
          'explanation': '7 أكبر من 3، فالشرط 7 < 3 غير صحيح.',
        },
      ],
    },
    {
      'id': 5,
      'stage': 'الأساسيات',
      'title': 'الحلقات التكرارية (Loops): for و while',
      'explanation':
          'الحلقات التكرارية توفر عليك كتابة نفس الكود أكثر من مرة. بدل ما تكتب cout عشر مرات، تكتبه مرة داخل حلقة وتخلي الحلقة تكرره.\n\n'
          '1. حلقة for:\n'
          '- نستخدمها لما نعرف عدد التكرارات مسبقاً.\n'
          '- الصيغة: for (تهيئة ; شرط ; تحديث) { ... }\n'
          '- مثال: for (int i = 1; i <= 5; i++) يطبع 1 2 3 4 5.\n\n'
          '2. حلقة while:\n'
          '- نستخدمها لما يكون التكرار معتمد على شرط معين (مش بالضرورة عدد معروف).\n'
          '- الصيغة: while (شرط) { ... }\n'
          '- مهم: لازم تحدّث المتغير داخل الحلقة، وإلا تدخل في حلقة لا نهائية.\n\n'
          '3. do-while:\n'
          '- تشبه while لكنها تنفذ الجسم مرة واحدة على الأقل حتى لو الشرط خاطئ.',
      'examWarning':
          'رد بالك في الامتحان: نسيان تحديث عداد الحلقة داخل while يدخّل البرنامج في حلقة لا نهائية (Infinite Loop).',
      'examples': [
        {
          'title': 'طباعة الأعداد من 1 إلى 3',
          'code': '#include <iostream>\nusing namespace std;\n\nint main() {\n  for (int i = 1; i <= 3; i++) {\n    cout << i << " ";\n  }\n  return 0;\n}',
          'output': '1 2 3 ',
        },
        {
          'title': 'حلقة while بسيطة',
          'code': '#include <iostream>\nusing namespace std;\n\nint main() {\n  int i = 1;\n  while (i <= 3) {\n    cout << i << " ";\n    i++;\n  }\n  return 0;\n}',
          'output': '1 2 3 ',
        },
        {
          'title': 'جمع الأعداد من 1 إلى 5',
          'code': '#include <iostream>\nusing namespace std;\n\nint main() {\n  int sum = 0;\n  for (int i = 1; i <= 5; i++) {\n    sum += i;\n  }\n  cout << sum << endl;\n  return 0;\n}',
          'output': '15',
        },
      ],
      'quiz': [
        {
          'question': 'أي حلقة أنسب عندما يكون عدد التكرارات معروفاً مسبقاً؟',
          'options': ['for', 'switch', 'break'],
          'correctIndex': 0,
          'explanation': 'حلقة for تجمع التهيئة والشرط والزيادة في مكان واحد.',
        },
        {
          'question': 'في while، يُفحص الشرط قبل تنفيذ جسم الحلقة.',
          'options': ['صح', 'خطأ'],
          'correctIndex': 0,
          'explanation': 'صح، بخلاف do-while التي تنفذ مرة واحدة على الأقل.',
        },
        {
          'question': 'ما نتيجة نسيان i++ في حلقة for تصاعدية؟',
          'options': ['خطأ نحوي دائماً', 'احتمال حلقة لا نهائية', 'تخطي الحلقة'],
          'correctIndex': 1,
          'explanation': 'قد يبقى الشرط صحيحاً باستمرار فتتكرر الحلقة بلا توقف.',
        },
        {
          'question': 'ما هي أجزاء for؟',
          'options': ['تهيئة ; شرط ; تحديث', 'شرط ; تهيئة ; تحديث', 'تحديث ; شرط ; تهيئة'],
          'correctIndex': 0,
          'explanation': 'الترتيب: التهيئة أولاً، ثم الشرط، ثم التحديث.',
        },
        {
          'question': 'هل يمكن أن تكون حلقة while بلا نهاية؟',
          'options': ['نعم، إذا كان الشرط يظل صحيحاً', 'لا، مستحيل', 'فقط في for'],
          'correctIndex': 0,
          'explanation': 'إذا لم يتغير الشرط، تظل الحلقة تعمل للأبد.',
        },
        {
          'question': 'ماذا تفعل break داخل الحلقة؟',
          'options': ['تخرج من الحلقة', 'تكمل التكرار', 'تعيد البدء'],
          'correctIndex': 0,
          'explanation': 'break توقف الحلقة نهائياً وتكمل الكود بعدها.',
        },
        {
          'question': 'ماذا يطبع:\nfor (int i = 0; i < 3; i++) cout << i;',
          'options': ['012', '123', '0'],
          'correctIndex': 0,
          'explanation': 'يطبع 0 ثم 1 ثم 2 ثم يتوقف.',
        },
        {
          'question': 'أي حلقة تنفذ جسمها مرة واحدة على الأقل حتى لو الشرط خاطئ؟',
          'options': ['do-while', 'while', 'for'],
          'correctIndex': 0,
          'explanation': 'do-while تنفذ الجسم أولاً ثم تفحص الشرط.',
        },
        {
          'question': 'ماذا يفعل continue داخل الحلقة؟',
          'options': ['يتخطى بقية التكرار الحالي', 'يخرج من الحلقة', 'يوقف البرنامج'],
          'correctIndex': 0,
          'explanation': 'continue يتجاهل بقية جسم الحلقة في هذا التكرار ثم ينتقل للتالي.',
        },
        {
          'question': 'ما نتيجة:\nint s = 0;\nfor (int i = 1; i <= 3; i++) s += i;',
          'options': ['6', '3', '9'],
          'correctIndex': 0,
          'explanation': 'المجموع: 1 + 2 + 3 = 6.',
        },
        {
          'question': 'ما الفرق بين for و while؟',
          'options': ['for للعدد المعروف، while للشرط', 'لا فرق', 'while أسرع'],
          'correctIndex': 0,
          'explanation': 'for عادة للعدد المعروف من التكرارات، while للشرط.',
        },
        {
          'question': 'ماذا يطبع:\nint i = 0;\nwhile (i < 3) {\n  cout << i;\n  i++;\n}',
          'options': ['012', '123', '01'],
          'correctIndex': 0,
          'explanation': 'يطبع 0 ثم 1 ثم 2 ثم يتوقف عندما i == 3.',
        },
        {
          'question': 'هل يمكن استخدام break داخل if داخل الحلقة؟',
          'options': ['نعم', 'لا', 'فقط في while'],
          'correctIndex': 0,
          'explanation': 'break تعمل داخل أي حلقة، حتى لو كانت داخل if.',
        },
        {
          'question': 'ماذا يطبع:\nfor (int i = 5; i > 0; i--) cout << i;',
          'options': ['54321', '12345', '5'],
          'correctIndex': 0,
          'explanation': 'يبدأ من 5 وينقص حتى 1 فيطبع 54321.',
        },
        {
          'question': 'ما نتيجة:\nint count = 0;\nfor (int i = 1; i <= 4; i++) {\n  if (i % 2 == 0) count++;\n}',
          'options': ['2', '4', '0'],
          'correctIndex': 0,
          'explanation': 'الأعداد الزوجية بين 1 و 4 هي 2 و 4، فـ count = 2.',
        },
      ],
    },
    {
      'id': 6,
      'stage': 'المصفوفات والدوال',
      'title': 'المصفوفات أحادية البعد (Arrays)',
      'explanation':
          'المصفوفة (Array) هي طريقة لتخزين عدة قيم من نفس النوع تحت اسم واحد. بدل ما تعرّف 10 متغيرات منفصلة، تعرّف مصفوفة واحدة فيها 10 عناصر.\n\n'
          'أساسيات المصفوفة:\n'
          '- التعريف: int arr[5]; (مصفوفة من 5 أعداد صحيحة).\n'
          '- التهيئة: int arr[3] = {10, 20, 30};\n'
          '- الفهرسة (Index): أول عنصر يكون في الفهرس 0، وليس 1.\n'
          '- آخر عنصر في مصفوفة حجمها n يكون في الفهرس n-1.\n\n'
          'الوصول للعناصر:\n'
          '- arr[0] العنصر الأول.\n'
          '- arr[1] العنصر الثاني، وهكذا.\n\n'
          'مهم: الوصول لفهرس خارج الحدود (مثل arr[5] لمصفوفة حجمها 5) يسبب سلوك غير محدد (Out of Bounds).',
      'examWarning':
          'رد بالك في الامتحان: الوصول إلى arr[n] لمصفوفة حجمها n يسبب خروجاً عن الحدود (Out of Bounds). آخر فهرس صالح هو n-1.',
      'examples': [
        {
          'title': 'قراءة أول عنصر في مصفوفة',
          'code': '#include <iostream>\nusing namespace std;\n\nint main() {\n  int grades[3] = {15, 18, 20};\n  cout << grades[0] << endl;\n  return 0;\n}',
          'output': '15',
        },
        {
          'title': 'المرور على كل العناصر',
          'code': '#include <iostream>\nusing namespace std;\n\nint main() {\n  int arr[4] = {1, 2, 3, 4};\n  for (int i = 0; i < 4; i++) {\n    cout << arr[i] << " ";\n  }\n  return 0;\n}',
          'output': '1 2 3 4 ',
        },
        {
          'title': 'تعديل عنصر في المصفوفة',
          'code': '#include <iostream>\nusing namespace std;\n\nint main() {\n  int arr[3] = {5, 6, 7};\n  arr[1] = 100;\n  cout << arr[1] << endl;\n  return 0;\n}',
          'output': '100',
        },
      ],
      'quiz': [
        {
          'question': 'ما فهرس (Index) أول عنصر في مصفوفة C++؟',
          'options': ['0', '1', '-1'],
          'correctIndex': 0,
          'explanation': 'الفهرسة في C++ تبدأ من الصفر 0.',
        },
        {
          'question': 'يمكن لمصفوفة int arr[4] حفظ 4 أعداد صحيحة.',
          'options': ['صح', 'خطأ'],
          'correctIndex': 0,
          'explanation': 'صح، من الفهرس 0 إلى 3.',
        },
        {
          'question': 'ما آخر فهرس صالح لمصفوفة حجمها 5؟',
          'options': ['5', '4', '6'],
          'correctIndex': 1,
          'explanation': 'آخر عنصر يكون عند size - 1 أي 4.',
        },
        {
          'question': 'أي جملة تعرّف مصفوفة من 3 أعداد صحيحة؟',
          'options': ['int a[3];', 'int a[3] = 0;', 'array a(3);'],
          'correctIndex': 0,
          'explanation': 'الصيغة الصحيحة: النوع ثم الاسم ثم الحجم بين قوسين مربعين.',
        },
        {
          'question': 'هل يمكن أن تحتوي المصفوفة على قيم من أنواع مختلفة؟',
          'options': ['لا، كل العناصر من نفس النوع', 'نعم، بحرية', 'فقط رقمين'],
          'correctIndex': 0,
          'explanation': 'المصفوفة يجب أن تكون كل عناصرها من نفس النوع.',
        },
        {
          'question': 'ما قيمة العنصر arr[1] إذا arr = {10, 20, 30}؟',
          'options': ['10', '20', '30'],
          'correctIndex': 1,
          'explanation': 'arr[1] هو العنصر الثاني، أي 20.',
        },
        {
          'question': 'ماذا يطبع:\nint a[3] = {5, 6, 7};\ncout << a[2];',
          'options': ['5', '6', '7'],
          'correctIndex': 2,
          'explanation': 'a[2] هو العنصر الثالث = 7.',
        },
        {
          'question': 'ماذا يحدث عند الوصول إلى arr[5] لمصفوفة حجمها 5؟',
          'options': ['قيمة عشوائية أو خطأ تنفيذ', 'دائماً 0', 'يطبع 5'],
          'correctIndex': 0,
          'explanation': 'الوصول خارج الحدود سلوك غير محدد وقد يسبب انهيار البرنامج.',
        },
        {
          'question': 'كيف نمر على كل عناصر مصفوفة؟',
          'options': ['باستخدام for', 'باستخدام cout فقط', 'باستخدام if'],
          'correctIndex': 0,
          'explanation': 'الحلقات (for عادة) هي الطريقة القياسية للمرور على المصفوفة.',
        },
        {
          'question': 'ما نتيجة:\nint a[4] = {1,2,3,4};\ncout << a[0] + a[3];',
          'options': ['5', '4', '1'],
          'correctIndex': 0,
          'explanation': 'a[0] = 1 و a[3] = 4، ومجموعهم = 5.',
        },
        {
          'question': 'ما حجم مصفوفة int a[10]؟',
          'options': ['10 عناصر', '11 عنصراً', '9 عناصر'],
          'correctIndex': 0,
          'explanation': 'الحجم المحدد بين القوسين هو عدد العناصر = 10.',
        },
        {
          'question': 'هل يمكن تغيير قيمة عنصر في المصفوفة بعد تعريفها؟',
          'options': ['نعم', 'لا', 'فقط العنصر الأول'],
          'correctIndex': 0,
          'explanation': 'يمكن تعديل أي عنصر عبر الفهرس الخاص به.',
        },
        {
          'question': 'ماذا يطبع:\nint a[3] = {1,2,3};\nfor(int i=0;i<3;i++) cout << a[i]*2;',
          'options': ['246', '123', '2 4 6'],
          'correctIndex': 0,
          'explanation': 'كل عنصر يضرب في 2 ويطبع بدون مسافات: 246.',
        },
        {
          'question': 'ما الفهرس الصحيح للعنصر الأخير في مصفوفة حجمها 8؟',
          'options': ['8', '7', '9'],
          'correctIndex': 1,
          'explanation': 'آخر فهرس = الحجم - 1 = 7.',
        },
        {
          'question': 'هل يمكن تعريف مصفوفة بحجم متغير (مثل int n; int a[n];)؟',
          'options': ['لا في C++ القياسية', 'نعم دائماً', 'فقط في while'],
          'correctIndex': 0,
          'explanation': 'الحجم لازم يكون ثابتاً (أو const) في C++ القياسية.',
        },
      ],
    },
  ];
}
