class LessonsSeedAdvanced {
  static final List<Map<String, dynamic>> rawLessons = [
    {
      'id': 10,
      'stage': 'المصفوفات والدوال',
      'title': 'المؤشرات (Pointers)',
      'explanation':
          'المؤشر (Pointer) هو متغير يخزن عنوان ذاكرة متغير آخر. نستخدمه للوصول للقيم بشكل مباشر أو تمريرها للدوال بدون نسخ، وله عاملين مهمين: & (عنوان المتغير) و * (القيمة داخل العنوان).',
      'examWarning':
          'رد بالك في الامتحان: المؤشر لازم يشير لعنوان صحيح قبل استخدام *، وإلا يسبب سلوك غير محدد (Segmentation Fault).',
      'examples': [
        {
          'title': 'أساسيات المؤشرات',
          'code': '#include <iostream>\nusing namespace std;\n\nint main() {\n  int x = 10;\n  int* p = &x;\n  cout << *p << endl;\n  *p = 20;\n  cout << x << endl;\n  return 0;\n}',
          'output': '10\n20',
        },
      ],
      'quiz': [
        {
          'question': 'ما هو المؤشر (Pointer)؟',
          'options': ['متغير يخزن عنوان ذاكرة', 'متغير يخزن قيمة رقمية', 'دالة ترجع قيمة'],
          'correctIndex': 0,
          'explanation': 'المؤشر يخزن عنوان متغير آخر في الذاكرة.',
        },
        {
          'question': 'ما العامل المستخدم للحصول على عنوان متغير؟',
          'options': ['&', '*', '->'],
          'correctIndex': 0,
          'explanation': 'العامل & يرجع عنوان المتغير.',
        },
        {
          'question': 'ما العامل المستخدم للوصول إلى القيمة التي يشير إليها المؤشر؟',
          'options': ['*', '&', '#'],
          'correctIndex': 0,
          'explanation': 'العامل * يفك الإشارة ويعطي القيمة.',
        },
        {
          'question': 'هل المؤشر يمكن أن يشير إلى nullptr؟',
          'options': ['نعم', 'لا', 'فقط مع int'],
          'correctIndex': 0,
          'explanation': 'في C++ الحديث يُفضّل استخدام nullptr ليشير المؤشر إلى لا شيء (كما يدعم NULL للتوافق القديم).',
        },
        {
          'question': 'ماذا يطبع:\nint x = 5;\nint* p = &x;\ncout << *p;',
          'options': ['5', 'عنوان x', 'خطأ'],
          'correctIndex': 0,
          'explanation': '*p تعطي القيمة الموجودة في عنوان x أي 5.',
        },
        {
          'question': 'ما نوع المتغير int* p؟',
          'options': ['مؤشر إلى int', 'int عادي', 'مصفوفة'],
          'correctIndex': 0,
          'explanation': 'int* تعني مؤشر إلى عدد صحيح.',
        },
        {
          'question': 'ماذا يحدث إذا استخدمت *p بدون تهيئة p؟',
          'options': ['سلوك غير محدد أو انهيار', 'يطبع 0', 'يعطي 1'],
          'correctIndex': 0,
          'explanation': 'استخدام مؤشر غير مهيأ يسبب سلوكاً غير محدد.',
        },
        {
          'question': 'هل يمكن تغيير قيمة المتغير الأصلي عبر المؤشر؟',
          'options': ['نعم، باستخدام *p = قيمة', 'لا', 'فقط للقراءة'],
          'correctIndex': 0,
          'explanation': 'عبر *p يمكن الكتابة في عنوان المتغير الأصلي.',
        },
        {
          'question': 'ما الفرق بين p و *p؟',
          'options': ['p عنوان، *p قيمة', 'كلاهما قيمة', 'p قيمة، *p عنوان'],
          'correctIndex': 0,
          'explanation': 'p هو العنوان، و *p هي القيمة داخل العنوان.',
        },
        {
          'question': 'ماذا يطبع:\nint a = 3;\nint* p = &a;\n*p = 7;\ncout << a;',
          'options': ['7', '3', 'عنوان'],
          'correctIndex': 0,
          'explanation': 'عبر *p عدلنا قيمة a إلى 7.',
        },
      ],
    },
    {
      'id': 11,
      'stage': 'المصفوفات والدوال',
      'title': 'الملفات (File I/O)',
      'explanation':
          'للتعامل مع الملفات في C++ نستخدم مكتبة <fstream>. لفتح ملف للقراءة نستخدم ifstream، وللكتابة نستخدم ofstream. بعد الانتهاء لازم نغلق الملف بـ close().',
      'examWarning':
          'رد بالك في الامتحان: لا تنسَ close() بعد الانتهاء من الملف، وإلا قد لا تُحفظ البيانات بشكل صحيح.',
      'examples': [
        {
          'title': 'كتابة في ملف',
          'code': '#include <iostream>\n#include <fstream>\nusing namespace std;\n\nint main() {\n  ofstream file("test.txt");\n  file << "Hello File";\n  file.close();\n  cout << "Done";\n  return 0;\n}',
          'output': 'Done',
        },
      ],
      'quiz': [
        {
          'question': 'أي مكتبة نستخدم للتعامل مع الملفات؟',
          'options': ['<fstream>', '<iostream>', '<string>'],
          'correctIndex': 0,
          'explanation': 'مكتبة <fstream> هي المخصصة لعمليات الملفات.',
        },
        {
          'question': 'أي كلاس نستخدم لفتح ملف للكتابة؟',
          'options': ['ofstream', 'ifstream', 'fstream'],
          'correctIndex': 0,
          'explanation': 'ofstream (output file stream) للكتابة.',
        },
        {
          'question': 'أي كلاس نستخدم لفتح ملف للقراءة؟',
          'options': ['ifstream', 'ofstream', 'iostream'],
          'correctIndex': 0,
          'explanation': 'ifstream (input file stream) للقراءة.',
        },
        {
          'question': 'هل يجب إغلاق الملف بعد الانتهاء؟',
          'options': ['نعم، باستخدام close()', 'لا، يغلق تلقائياً', 'فقط عند الخطأ'],
          'correctIndex': 0,
          'explanation': 'close() ضرورية لضمان حفظ البيانات وتحرير الموارد فوراً (مع أن RAII يغلقها عند خروج النطاق).',
        },
        {
          'question': 'ماذا يفعل الكود:\nofstream f("a.txt");\nf << "Hi";',
          'options': ['يكتب Hi في الملف a.txt', 'يقرأ من a.txt', 'يحذف a.txt'],
          'correctIndex': 0,
          'explanation': 'ofstream يفتح الملف للكتابة، و << تكتب فيه.',
        },
        {
          'question': 'هل يمكن فتح ملف للقراءة والكتابة معاً؟',
          'options': ['نعم، باستخدام fstream', 'لا', 'فقط للقراءة'],
          'correctIndex': 0,
          'explanation': 'fstream يسمح بالقراءة والكتابة معاً.',
        },
        {
          'question': 'ماذا يطبع:\nofstream f("x.txt");\nf << "A";\nf.close();\ncout << "B";',
          'options': ['B', 'A', 'AB'],
          'correctIndex': 0,
          'explanation': 'A تكتب في الملف، و B تطبع على الشاشة.',
        },
        {
          'question': 'ماذا يحدث إذا فتحنا ملفاً غير موجود للقراءة؟',
          'options': ['يفشل الفتح', 'ينشئ ملفاً جديداً', 'يطبع خطأ تلقائياً'],
          'correctIndex': 0,
          'explanation': 'ifstream يفشل إذا لم يكن الملف موجوداً.',
        },
        {
          'question': 'كيف نتحقق أن الملف فُتح بنجاح؟',
          'options': ['باستخدام is_open()', 'باستخدام read()', 'باستخدام open()'],
          'correctIndex': 0,
          'explanation': 'is_open() ترجع true إذا فُتح الملف بنجاح.',
        },
        {
          'question': 'ما وظيفة close()؟',
          'options': ['إغلاق الملف وتحرير الموارد', 'فتح الملف', 'قراءة الملف'],
          'correctIndex': 0,
          'explanation': 'close() تغلق الملف وتحفظ البيانات.',
        },
      ],
    },
  ];
}
