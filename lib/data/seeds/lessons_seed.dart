class LessonsSeed {
  static final List<Map<String, dynamic>> rawLessons = [
    {
      'id': 1,
      'stage': 'الأساسيات',
      'title': 'تهيئة البيئة (Compiler & IDE)',
      'explanation':
          'قبل ما تكتب أول كود C++، لازم تجهّز بيئة العمل على جهازك. الموضوع ما هو صعب، بس يحتاج خطوتين أساسيتين:\n\n'
          '1. الـ Compiler (المترجم): هو برنامج يترجم الكود اللي تكتبه (بالإنجليزية) إلى لغة الآلة (0 و 1) اللي الكمبيوتر يفهمها. أشهر Compiler لـ C++ هو g++.\n\n'
          '2. الـ IDE (بيئة التطوير): هو البرنامج اللي تكتب فيه الكود، وفيه أدوات مساعدة (تلوين الكود، تشغيل، تنبيه للأخطاء). أشهرها VS Code أو Code::Blocks.\n\n'
          'بعد ما تكتب الكود وتضغط "تشغيل"، الـ Compiler يمر على الكود كله ويدور على أي أخطاء، وإذا كل شي تمام يطلعلك ملف تنفيذي (على ويندوز اسمه .exe) تقدر تشغله بأي وقت.',
      'examWarning':
          'رد بالك في الامتحان: الـ Compiler يترجم كل الكود دفعة واحدة قبل التشغيل، ما ينفذش سطر بسطر مثل Python. يعني لو فيه خطأ في آخر سطر، البرنامج ما يشتغلش خالص.',
      'examples': [
        {
          'title': 'أول برنامج C++ (Hello Libya)',
          'code': '#include <iostream>\nusing namespace std;\n\nint main() {\n  cout << "Hello Libya" << endl;\n  return 0;\n}',
          'output': 'Hello Libya',
        },
        {
          'title': 'طباعة أكثر من سطر',
          'code': '#include <iostream>\nusing namespace std;\n\nint main() {\n  cout << "C++" << endl;\n  cout << "Libya" << endl;\n  return 0;\n}',
          'output': 'C++\nLibya',
        },
        {
          'title': 'برنامج بدون استخدام namespace',
          'code': '#include <iostream>\n\nint main() {\n  std::cout << "Hello" << std::endl;\n  return 0;\n}',
          'output': 'Hello',
        },
      ],
      'quiz': [
        {
          'question': 'ما وظيفة الـ Compiler؟',
          'options': ['ترجمة الكود إلى لغة الآلة', 'كتابة الكود', 'تشغيل البرنامج فقط'],
          'correctIndex': 0,
          'explanation': 'الـ Compiler يترجم الكود المصدري إلى ملف تنفيذي يفهمه الجهاز.',
        },
        {
          'question': 'كل برنامج C++ لازم يحتوي دالة main.',
          'options': ['صح', 'خطأ'],
          'correctIndex': 0,
          'explanation': 'صح، التنفيذ يبدأ دائماً من دالة main.',
        },
        {
          'question': 'أي ملف رأس (Header) لازم نضمّنه لاستخدام cout؟',
          'options': ['<iostream>', '<stdio.h>', '<string>'],
          'correctIndex': 0,
          'explanation': 'cout موجودة في مكتبة <iostream>.',
        },
        {
          'question': 'ما نوع الملف الذي ينتجه الـ Compiler؟',
          'options': ['ملف تنفيذي (.exe على ويندوز)', 'ملف نصي (.txt)', 'ملف صورة (.png)'],
          'correctIndex': 0,
          'explanation': 'الـ Compiler ينتج ملفاً تنفيذياً يمكن تشغيله مباشرة.',
        },
        {
          'question': 'هل يمكن تشغيل برنامج C++ بدون Compiler؟',
          'options': ['لا، لازم Compiler', 'نعم، مباشرة', 'فقط على الهاتف'],
          'correctIndex': 0,
          'explanation': 'الـ Compiler ضروري لتحويل الكود إلى لغة الآلة قبل التشغيل.',
        },
        {
          'question': 'أي من التالي يعتبر IDE؟',
          'options': ['VS Code', 'g++', 'Windows'],
          'correctIndex': 0,
          'explanation': 'VS Code هو محرر أكواد متكامل (IDE)، أما g++ فهو Compiler.',
        },
        {
          'question': 'في C++، التنفيذ يبدأ من:',
          'options': ['main', 'start', 'begin'],
          'correctIndex': 0,
          'explanation': 'دالة main هي نقطة بداية تنفيذ أي برنامج C++.',
        },
        {
          'question': 'ماذا يطبع الكود التالي؟\n#include <iostream>\nusing namespace std;\nint main() {\n  cout << "Hello";\n  return 0;\n}',
          'options': ['Hello', 'hello', 'خطأ'],
          'correctIndex': 0,
          'explanation': 'cout تطبع النص كما هو بين علامتي التنصيص.',
        },
        {
          'question': 'هل يعتبر return 0 في نهاية main ضرورياً؟',
          'options': ['نعم، لإرجاع قيمة النجاح', 'لا، اختياري دائماً', 'فقط في الدوال الأخرى'],
          'correctIndex': 0,
          'explanation': 'return 0 ترجع للنظام قيمة تدل على نجاح البرنامج.',
        },
        {
          'question': 'ما وظيفة using namespace std؟',
          'options': ['تسمح باستخدام cout بدون std::', 'توقف البرنامج', 'تحذف المكتبات'],
          'correctIndex': 0,
          'explanation': 'تختصر عليك كتابة std::cout فتصير cout مباشرة.',
        },
        {
          'question': 'ما اسم الملف التنفيذي على نظام Windows؟',
          'options': ['.exe', '.cpp', '.obj'],
          'correctIndex': 0,
          'explanation': 'الملف التنفيذي على ويندوز ينتهي بـ .exe.',
        },
        {
          'question': 'أي برنامج من التالي يمكن أن يكون Compiler؟',
          'options': ['g++', 'VS Code', 'Notepad'],
          'correctIndex': 0,
          'explanation': 'g++ هو مترجم لغة C++، أما VS Code فهو IDE.',
        },
        {
          'question': 'هل يمكن كتابة برنامج C++ في Notepad؟',
          'options': ['نعم، لكن بدون تلوين أو تنبيه أخطاء', 'لا، مستحيل', 'فقط في VS Code'],
          'correctIndex': 0,
          'explanation': 'يمكن الكتابة بأي محرر نص، لكن IDE يوفر مساعدة أكبر.',
        },
        {
          'question': 'ماذا يحدث لو نسيت الفاصلة المنقوطة ; في نهاية سطر؟',
          'options': ['خطأ في الترجمة', 'يعمل عادي', 'يطبع رسالة تحذير فقط'],
          'correctIndex': 0,
          'explanation': 'الـ Compiler يعطي خطأ لأن ; جزء أساسي من جملة C++.',
        },
        {
          'question': 'ما وظيفة #include <iostream>؟',
          'options': ['ضم مكتبة الإدخال والإخراج', 'تشغيل البرنامج', 'تعريف دالة main'],
          'correctIndex': 0,
          'explanation': '#include تضم محتوى ملف الرأس، وiostream فيه cout و cin.',
        },
      ],
    },
    {
      'id': 2,
      'stage': 'الأساسيات',
      'title': 'أمر الطباعة cout و endl',
      'explanation':
          'أمر cout هو أداة الطباعة الأساسية في C++. تستخدمه عشان يطلع أي شي على الشاشة: نصوص، أرقام، نتائج حسابات، إلخ.\n\n'
          'طريقة الاستخدام:\n'
          '- تكتب cout متبوعة بعلامة << ثم القيمة اللي تبي تطبعها.\n'
          '- النص لازم يكون بين علامتي تنصيص مزدوجة " ".\n'
          '- الرقم يكتب مباشرة بدون علامات تنصيص.\n'
          '- تقدر تطبع أكثر من قيمة في نفس السطر باستعمال << عدة مرات.\n\n'
          'أما endl فهي تنزل سطر جديد (مثل زر Enter). لو ما استخدمتش endl، كل شي راح يطلع على نفس السطر.',
      'examWarning':
          'رد بالك في الامتحان: اتجاه الأسهم مهم! في cout نستعمل <<، أما في cin نستعمل >>. الخلط بينهم خطأ شائع جداً.',
      'examples': [
        {
          'title': 'طباعة أكثر من قيمة',
          'code': '#include <iostream>\nusing namespace std;\n\nint main() {\n  cout << "Age: " << 20 << endl;\n  cout << "Done";\n  return 0;\n}',
          'output': 'Age: 20\nDone',
        },
        {
          'title': 'الطباعة بدون endl',
          'code': '#include <iostream>\nusing namespace std;\n\nint main() {\n  cout << "A";\n  cout << "B";\n  return 0;\n}',
          'output': 'AB',
        },
        {
          'title': 'طباعة حسابات مباشرة',
          'code': '#include <iostream>\nusing namespace std;\n\nint main() {\n  cout << 5 + 3 << endl;\n  cout << 10 * 2 << endl;\n  return 0;\n}',
          'output': '8\n20',
        },
      ],
      'quiz': [
        {
          'question': 'ما العامل المستخدم مع cout لإرسال القيمة؟',
          'options': ['<<', '>>', '=='],
          'correctIndex': 0,
          'explanation': 'cout تستعمل << لإرسال البيانات للشاشة.',
        },
        {
          'question': 'endl تعمل على إنهاء السطر والانتقال لسطر جديد.',
          'options': ['صح', 'خطأ'],
          'correctIndex': 0,
          'explanation': 'صح، endl تنزل سطر جديد وتفرّغ المخزن المؤقت.',
        },
        {
          'question': 'ماذا يطبع الكود: cout << 5 + 3;',
          'options': ['8', '5+3', 'خطأ'],
          'correctIndex': 0,
          'explanation': 'C++ تحسب 5+3 أولاً ثم تطبع الناتج 8.',
        },
        {
          'question': 'كيف نطبع النص "Libya" على الشاشة؟',
          'options': ['cout << "Libya";', 'cout >> "Libya";', 'cin << "Libya";'],
          'correctIndex': 0,
          'explanation': 'نستخدم cout مع << وعلامتي التنصيص للنص.',
        },
        {
          'question': 'هل يمكن طباعة أكثر من قيمة في نفس السطر باستعمال cout؟',
          'options': ['نعم، باستخدام << عدة مرات', 'لا، قيمة واحدة فقط', 'فقط الأرقام'],
          'correctIndex': 0,
          'explanation': 'يمكن دمج أكثر من << في نفس الجملة لطباعة عدة قيم.',
        },
        {
          'question': 'ما الفرق بين endl و "\\n"؟',
          'options': ['كلاهما ينزل سطر جديد', 'endl للأرقام فقط', '\\n لا يعمل في cout'],
          'correctIndex': 0,
          'explanation': 'كلاهما يؤدي لنفس النتيجة تقريباً (endl يفرّغ المخزن المؤقت أيضاً).',
        },
        {
          'question': 'ماذا يطبع الكود:\ncout << "A" << "B";',
          'options': ['AB', 'A B', 'A\nB'],
          'correctIndex': 0,
          'explanation': 'بدون endl أو مسافات، النصوص تتلاصق فتصير AB.',
        },
        {
          'question': 'cout موجودة في أي مكتبة؟',
          'options': ['<iostream>', '<stdio.h>', '<math.h>'],
          'correctIndex': 0,
          'explanation': 'cout جزء من مكتبة <iostream> القياسية.',
        },
        {
          'question': 'هل endl ضرورية في نهاية كل جملة cout؟',
          'options': ['لا، اختيارية', 'نعم، إلزامية', 'فقط مع النصوص'],
          'correctIndex': 0,
          'explanation': 'endl تنزل سطر جديد فقط إذا احتجت، لكن ليست إلزامية.',
        },
        {
          'question': 'ماذا يطبع الكود:\ncout << 10 << endl << 20;',
          'options': ['10\n20', '1020', '10 20'],
          'correctIndex': 0,
          'explanation': 'endl بين 10 و 20 تنزل سطر جديد، فيظهر كل رقم في سطر.',
        },
        {
          'question': 'هل يمكن استخدام cout لطباعة متغير؟',
          'options': ['نعم، مثل cout << age;', 'لا، فقط النصوص', 'فقط الأرقام'],
          'correctIndex': 0,
          'explanation': 'cout يمكنها طباعة قيم المتغيرات مباشرة.',
        },
        {
          'question': 'ماذا يطبع:\ncout << 2 * 3 + 1;',
          'options': ['7', '6', '9'],
          'correctIndex': 0,
          'explanation': 'الضرب أولاً (2*3=6) ثم الجمع (6+1=7).',
        },
        {
          'question': 'أي جملة طباعة صحيحة؟',
          'options': ['cout << "Hi";', 'cout >> "Hi";', 'cin << "Hi";'],
          'correctIndex': 0,
          'explanation': 'cout تستخدم << للإخراج.',
        },
        {
          'question': 'ما وظيفة endl في cout؟',
          'options': ['إنهاء السطر', 'طباعة مسافة', 'تكرار السطر'],
          'correctIndex': 0,
          'explanation': 'endl تعني end line أي إنهاء السطر.',
        },
        {
          'question': 'ماذا يطبع:\ncout << "X" << endl << "Y" << endl;',
          'options': ['X\nY\n', 'XY', 'X Y'],
          'correctIndex': 0,
          'explanation': 'endl بعد كل حرف تنزلها في سطر منفصل.',
        },
      ],
    },
    {
      'id': 3,
      'stage': 'الأساسيات',
      'title': 'المتغيرات وأنواع البيانات (Variables & Data Types)',
      'explanation':
          'المتغير هو مكان في الذاكرة نخزن فيه قيمة، وله اسم ونوع. النوع يحدد شنو نوع البيانات اللي يقدر المتغير يخزنها.\n\n'
          'أهم الأنواع في C++:\n'
          '- int: للأعداد الصحيحة (مثل 5، -10، 0).\n'
          '- double: للأعداد العشرية (مثل 3.14، 2.5).\n'
          '- char: لحرف واحد (مثل \'A\').\n'
          '- string: للنصوص (مثل "Libya").\n'
          '- bool: للقيم المنطقية (true أو false).\n\n'
          'طريقة التعريف: النوع ثم الاسم ثم = ثم القيمة (اختياري). مثال: int age = 20;',
      'examWarning':
          'رد بالك في الامتحان: لو عرّفت متغير int وقسمته على 2 مثلاً، الناتج يطلع عدد صحيح بدون كسور (Integer Division). مثال: 7 / 2 = 3 مش 3.5.',
      'examples': [
        {
          'title': 'تعريف متغيرات وطباعتها',
          'code': '#include <iostream>\nusing namespace std;\n\nint main() {\n  int age = 20;\n  double gpa = 3.5;\n  cout << age << endl;\n  cout << gpa << endl;\n  return 0;\n}',
          'output': '20\n3.5',
        },
        {
          'title': 'عمليات حسابية على المتغيرات',
          'code': '#include <iostream>\nusing namespace std;\n\nint main() {\n  int a = 10, b = 3;\n  cout << a + b << endl;\n  cout << a - b << endl;\n  cout << a * b << endl;\n  cout << a / b << endl;\n  return 0;\n}',
          'output': '13\n7\n30\n3',
        },
        {
          'title': 'استخدام string و char',
          'code': '#include <iostream>\n#include <string>\nusing namespace std;\n\nint main() {\n  string name = "Ali";\n  char grade = \'A\';\n  cout << name << endl;\n  cout << grade << endl;\n  return 0;\n}',
          'output': 'Ali\nA',
        },
      ],
      'quiz': [
        {
          'question': 'أي نوع مناسب لتخزين اسم الطالب؟',
          'options': ['string', 'int', 'double'],
          'correctIndex': 0,
          'explanation': 'string تُستخدم لتخزين النصوص.',
        },
        {
          'question': 'المتغير int يقدر يخزن أعداداً عشرية مثل 3.14.',
          'options': ['صح', 'خطأ'],
          'correctIndex': 1,
          'explanation': 'خطأ، int للأعداد الصحيحة فقط، وللعشرية نستعمل double أو float.',
        },
        {
          'question': 'ما نتيجة int x = 7 / 2;',
          'options': ['3', '3.5', '4'],
          'correctIndex': 0,
          'explanation': 'القسمة بين عددين صحيحين تعطي ناتجاً صحيحاً (تجاهل الكسور).',
        },
        {
          'question': 'أي نوع يستخدم لتخزين حرف واحد؟',
          'options': ['char', 'int', 'string'],
          'correctIndex': 0,
          'explanation': 'char يخزن حرفاً واحداً بين علامتي تنصيص مفردتين.',
        },
        {
          'question': 'هل يمكن تعريف أكثر من متغير في نفس السطر؟',
          'options': ['نعم، مثل int a = 1, b = 2;', 'لا، متغير واحد فقط', 'فقط من نفس النوع في سطرين'],
          'correctIndex': 0,
          'explanation': 'C++ تسمح بتعريف عدة متغيرات من نفس النوع في سطر واحد.',
        },
        {
          'question': 'ما نوع المتغير المناسب لتخزين 3.14؟',
          'options': ['double', 'int', 'char'],
          'correctIndex': 0,
          'explanation': 'double يخزن الأعداد العشرية بدقة.',
        },
        {
          'question': 'ماذا يطبع الكود:\nint a = 10;\nint b = 3;\ncout << a % b;',
          'options': ['1', '3', '0'],
          'correctIndex': 0,
          'explanation': 'باقي قسمة 10 على 3 هو 1.',
        },
        {
          'question': 'هل يمكن تغيير قيمة المتغير بعد تعريفه؟',
          'options': ['نعم، طالما لم يكن const', 'لا، نهائياً', 'فقط الأرقام'],
          'correctIndex': 0,
          'explanation': 'المتغيرات قابلة للتغيير إلا إذا عُرّفت بـ const.',
        },
        {
          'question': 'ما نتيجة:\nint x = 5;\nx = x + 2;\ncout << x;',
          'options': ['7', '5', '2'],
          'correctIndex': 0,
          'explanation': 'نضيف 2 للقيمة القديمة 5 فتصبح 7.',
        },
        {
          'question': 'أي جملة تعريف متغير صحيحة؟',
          'options': ['int x = 5;', 'x int = 5;', 'int = x 5;'],
          'correctIndex': 0,
          'explanation': 'الصيغة الصحيحة: النوع ثم الاسم ثم = ثم القيمة.',
        },
        {
          'question': 'ما الفرق بين int و double؟',
          'options': ['int صحيح، double عشري', 'لا فرق', 'double للأحرف'],
          'correctIndex': 0,
          'explanation': 'int للأعداد الصحيحة، double للأعداد العشرية.',
        },
        {
          'question': 'هل يمكن تخزين قيمة سالبة في int؟',
          'options': ['نعم', 'لا', 'فقط في double'],
          'correctIndex': 0,
          'explanation': 'int يخزن الأعداد الصحيحة الموجبة والسالبة.',
        },
        {
          'question': 'ماذا يطبع:\nint x = 5;\nint y = 2;\ncout << x / y;',
          'options': ['2', '2.5', '3'],
          'correctIndex': 0,
          'explanation': 'القسمة الصحيحة 5/2 = 2 (تجاهل الكسور).',
        },
        {
          'question': 'ما نوع المتغير bool؟',
          'options': ['قيمته true أو false', 'رقم صحيح', 'نص'],
          'correctIndex': 0,
          'explanation': 'bool يخزن قيمة منطقية (true أو false).',
        },
        {
          'question': 'أي جملة تعرّف متغير من نوع string بشكل صحيح؟',
          'options': ['string name = "Ali";', 'name string = "Ali";', 'string = "Ali";'],
          'correctIndex': 0,
          'explanation': 'الصيغة: النوع ثم الاسم ثم = ثم القيمة.',
        },
      ],
    },
  ];
}
