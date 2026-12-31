class LessonsSeedOop {
  static final List<Map<String, dynamic>> rawLessons = [
    {
      'id': 7,
      'stage': 'البرمجة الكائنية OOP',
      'title': 'مقدمة في OOP: Class و Object',
      'explanation':
          'البرمجة الكائنية (OOP) هي أسلوب لتنظيم الكود، بدل ما يكون كله دوال ومتغيرات متفرقة، نخليه في "كلاسات" (Classes) تمثل أشياء من الواقع.\n\n'
          '1. الكلاس (Class): هو القالب أو المخطط. مثلاً كلاس Student يمثل "طالب" بخصائصه (name, age) ودواله (greet).\n\n'
          '2. الكائن (Object): هو نسخة حقيقية من الكلاس. من كلاس Student تقدر تنشئ عدة كائنات: s1, s2, s3...\n\n'
          '3. الخصائص (Attributes): المتغيرات داخل الكلاس (مثل name, age).\n\n'
          '4. الدوال (Methods): الدوال داخل الكلاس (مثل greet).\n\n'
          'طريقة تعريف الكلاس:\n'
          'class Student {\n'
          'public:\n'
          '  string name;\n'
          '  int age;\n'
          '  void greet() { ... }\n'
          '};\n\n'
          'ملاحظة: كلمة public تعني أن هذه الأعضاء متاحة للاستخدام من خارج الكلاس.',
      'examWarning':
          'رد بالك في الامتحان: الكلاس هو "القالب" أما الـ Object فهو "النسخة" اللي تنشأ من القالب. الكلاس لا يشغل ذاكرة حتى تنشئ منه Object.',
      'examples': [
        {
          'title': 'كلاس بسيط للطالب',
          'code': '#include <iostream>\nusing namespace std;\n\nclass Student {\npublic:\n  string name;\n  int age;\n\n  void greet() {\n    cout << "Hello, I am " << name << endl;\n  }\n};\n\nint main() {\n  Student s1;\n  s1.name = "Ali";\n  s1.age = 20;\n  s1.greet();\n  return 0;\n}',
          'output': 'Hello, I am Ali',
        },
        {
          'title': 'إنشاء أكثر من Object',
          'code': '#include <iostream>\nusing namespace std;\n\nclass Car {\npublic:\n  string brand;\n  int year;\n\n  void show() {\n    cout << brand << " " << year << endl;\n  }\n};\n\nint main() {\n  Car c1, c2;\n  c1.brand = "Toyota";\n  c1.year = 2020;\n  c2.brand = "Honda";\n  c2.year = 2022;\n  c1.show();\n  c2.show();\n  return 0;\n}',
          'output': 'Toyota 2020\nHonda 2022',
        },
        {
          'title': 'كلاس مع دالة تستقبل معامل',
          'code': '#include <iostream>\nusing namespace std;\n\nclass Calculator {\npublic:\n  int add(int a, int b) {\n    return a + b;\n  }\n};\n\nint main() {\n  Calculator calc;\n  cout << calc.add(5, 3) << endl;\n  return 0;\n}',
          'output': '8',
        },
      ],
      'quiz': [
        {
          'question': 'ما الفرق بين Class و Object؟',
          'options': ['Class هو القالب وObject هو النسخة', 'لا يوجد فرق', 'Object هو القالب وClass النسخة'],
          'correctIndex': 0,
          'explanation': 'الكلاس يمثل القالب، والـ Object نسخة تُنشأ من هذا القالب.',
        },
        {
          'question': 'يمكن إنشاء أكثر من Object من نفس الكلاس.',
          'options': ['صح', 'خطأ'],
          'correctIndex': 0,
          'explanation': 'صح، مثل ما تنشئ عدة طلاب من نفس كلاس Student.',
        },
        {
          'question': 'أي كلمة مفتاحية تحدد الوصول العام للأعضاء؟',
          'options': ['public', 'private', 'protected'],
          'correctIndex': 0,
          'explanation': 'public تسمح بالوصول للأعضاء من خارج الكلاس.',
        },
        {
          'question': 'ما الذي يمثله الكلاس في الواقع؟',
          'options': ['قالب/مخطط', 'كائن حقيقي', 'متغير عادي'],
          'correctIndex': 0,
          'explanation': 'الكلاس هو مخطط أو قالب يُستخدم لإنشاء الكائنات.',
        },
        {
          'question': 'هل يمكن أن يحتوي الكلاس على دوال (Methods)؟',
          'options': ['نعم', 'لا، فقط متغيرات', 'فقط مع private'],
          'correctIndex': 0,
          'explanation': 'الكلاس يحتوي على خصائص (متغيرات) ودوال (methods).',
        },
        {
          'question': 'كيف نصل إلى خاصية name داخل الكائن s1؟',
          'options': ['s1.name', 'name.s1', 's1->name'],
          'correctIndex': 0,
          'explanation': 'الوصول للأعضاء يتم باستخدام النقطة (.) مع الكائن.',
        },
        {
          'question': 'ماذا يطبع الكود:\nStudent s;\ns.name = "Omar";\ns.greet();\n(حيث greet تطبع "Hi " + name)',
          'options': ['Hi Omar', 'Hi', 'Omar'],
          'correctIndex': 0,
          'explanation': 'الدالة greet تطبع Hi متبوعة بالاسم المخزن.',
        },
        {
          'question': 'أي جملة تنشئ كائناً من الكلاس Student؟',
          'options': ['Student s1;', 'class s1;', 'new Student();'],
          'correctIndex': 0,
          'explanation': 'لإنشاء كائن نكتب اسم الكلاس ثم اسم الكائن.',
        },
        {
          'question': 'ما وظيفة public في الكلاس؟',
          'options': ['السماح بالوصول من خارج الكلاس', 'منع الوصول', 'حذف الكلاس'],
          'correctIndex': 0,
          'explanation': 'public تجعل الأعضاء متاحة للاستخدام الخارجي.',
        },
        {
          'question': 'هل كل كلاس في C++ يجب أن يحتوي على دالة main؟',
          'options': ['لا، main في البرنامج الرئيسي فقط', 'نعم، في كل كلاس', 'فقط في OOP'],
          'correctIndex': 0,
          'explanation': 'دالة main موجودة مرة واحدة في البرنامج وليست داخل كل كلاس.',
        },
        {
          'question': 'ما نوع الأعضاء داخل الكلاس عادةً؟',
          'options': ['خصائص (متغيرات) ودوال', 'دوال فقط', 'متغيرات فقط'],
          'correctIndex': 0,
          'explanation': 'الكلاس يحتوي عادةً على خصائص ودوال.',
        },
        {
          'question': 'هل يمكن تعريف مصفوفة من الكائنات؟',
          'options': ['نعم', 'لا', 'فقط في C'],
          'correctIndex': 0,
          'explanation': 'يمكن إنشاء مصفوفة من الكائنات مثل أي نوع آخر.',
        },
        {
          'question': 'ما الفائدة الأساسية من OOP؟',
          'options': ['تنظيم الكود وإعادة استخدامه', 'زيادة حجم البرنامج', 'إبطاء التنفيذ'],
          'correctIndex': 0,
          'explanation': 'OOP يساعد على تنظيم الكود وجعله أقرب للواقع وإعادة استخدامه.',
        },
        {
          'question': 'ما الفرق بين Class و struct في C++؟',
          'options': ['Class افتراضياً private، struct افتراضياً public', 'لا فرق نهائياً', 'struct أسرع'],
          'correctIndex': 0,
          'explanation': 'الفرق الافتراضي في الصلاحية: Class private، struct public.',
        },
        {
          'question': 'هل يمكن أن يحتوي الكلاس على كلاس آخر؟',
          'options': ['نعم', 'لا', 'فقط مع private'],
          'correctIndex': 0,
          'explanation': 'نعم، يمكن أن يحتوي الكلاس على كائنات من كلاسات أخرى.',
        },
      ],
    },
    {
      'id': 8,
      'stage': 'البرمجة الكائنية OOP',
      'title': 'المنشئ (Constructor) وتغليف البيانات',
      'explanation':
          'المنشئ (Constructor) هو دالة خاصة تُنفّذ تلقائياً لحظة إنشاء الكائن. نستخدمه عشان نهيئ الخصائص بقيم ابتدائية.\n\n'
          'أهم قواعد Constructor:\n'
          '- اسمه نفس اسم الكلاس.\n'
          '- لا يرجع أي نوع (حتى void).\n'
          '- يمكن أن يكون له معاملات.\n'
          '- يمكن تعريف أكثر من Constructor (Overloading).\n\n'
          'التغليف (Encapsulation):\n'
          '- هو جعل الخصائص private (مخفية) والوصول لها عبر دوال public (getters/setters).\n'
          '- الهدف: حماية البيانات من التعديل العشوائي.\n\n'
          'مثال:\n'
          'class Student {\n'
          'private:\n'
          '  int age;\n'
          'public:\n'
          '  Student(int a) { age = a; }\n'
          '  int getAge() { return age; }\n'
          '};',
      'examWarning':
          'رد بالك في الامتحان: الـ Constructor لا يرجع أي نوع (حتى void)، واسمه نفس اسم الكلاس. لو كتبت void أمامه يصير خطأ.',
      'examples': [
        {
          'title': 'Constructor مع private',
          'code': '#include <iostream>\nusing namespace std;\n\nclass Student {\nprivate:\n  int age;\npublic:\n  Student(int a) {\n    age = a;\n  }\n  int getAge() {\n    return age;\n  }\n};\n\nint main() {\n  Student s1(21);\n  cout << s1.getAge() << endl;\n  return 0;\n}',
          'output': '21',
        },
        {
          'title': 'Constructor بدون معاملات',
          'code': '#include <iostream>\nusing namespace std;\n\nclass Person {\npublic:\n  string name;\n  Person() {\n    name = "Unknown";\n  }\n};\n\nint main() {\n  Person p;\n  cout << p.name << endl;\n  return 0;\n}',
          'output': 'Unknown',
        },
        {
          'title': 'Constructor مع setter',
          'code': '#include <iostream>\nusing namespace std;\n\nclass Account {\nprivate:\n  int balance;\npublic:\n  Account(int b) {\n    balance = b;\n  }\n  void setBalance(int b) {\n    balance = b;\n  }\n  int getBalance() {\n    return balance;\n  }\n};\n\nint main() {\n  Account a(100);\n  a.setBalance(200);\n  cout << a.getBalance() << endl;\n  return 0;\n}',
          'output': '200',
        },
      ],
      'quiz': [
        {
          'question': 'متى ينفّذ الـ Constructor؟',
          'options': ['عند إنشاء Object', 'عند حذف Object', 'فقط عند استدعائه يدوياً'],
          'correctIndex': 0,
          'explanation': 'الـ Constructor يُنفّذ تلقائياً عند إنشاء الكائن.',
        },
        {
          'question': 'الـ Constructor يمكن أن يكون له نوع إرجاع مثل int.',
          'options': ['صح', 'خطأ'],
          'correctIndex': 1,
          'explanation': 'خطأ، الـ Constructor لا يرجع أي قيمة.',
        },
        {
          'question': 'ما هدف الـ Encapsulation؟',
          'options': ['حماية البيانات من الوصول المباشر', 'زيادة سرعة البرنامج', 'تقليل حجم الكود'],
          'correctIndex': 0,
          'explanation': 'التغليف يحمي البيانات بجعلها private والوصول لها عبر دوال public.',
        },
        {
          'question': 'كيف نسمي الـ Constructor؟',
          'options': ['بنفس اسم الكلاس', 'باسم init', 'باسم constructor'],
          'correctIndex': 0,
          'explanation': 'الـ Constructor اسمه نفس اسم الكلاس.',
        },
        {
          'question': 'هل يمكن تعريف أكثر من Constructor؟',
          'options': ['نعم، مع معاملات مختلفة', 'لا، واحد فقط', 'فقط مع private'],
          'correctIndex': 0,
          'explanation': 'يمكن تعريف عدة Constructors بمعاملات مختلفة (Constructor Overloading).',
        },
        {
          'question': 'ما دور private؟',
          'options': ['منع الوصول المباشر للأعضاء من خارج الكلاس', 'السماح للجميع', 'إتاحة الوصول للمشتقين'],
          'correctIndex': 0,
          'explanation': 'private تحمي الأعضاء من الوصول المباشر الخارجي.',
        },
        {
          'question': 'ماذا يطبع الكود:\nclass A {\npublic:\nA() { cout << "Hi"; }\n};\nint main() { A a; }',
          'options': ['Hi', 'لا يطبع شيئاً', 'خطأ'],
          'correctIndex': 0,
          'explanation': 'عند إنشاء الكائن a يتم استدعاء الـ Constructor ويطبع Hi.',
        },
        {
          'question': 'ما اسم الدالة التي نستخدمها للوصول إلى age؟',
          'options': ['getAge()', 'printAge()', 'age()'],
          'correctIndex': 0,
          'explanation': 'غالباً نسميها getter مثل getAge.',
        },
        {
          'question': 'هل يمكن للـ Constructor أن يكون private؟',
          'options': ['نعم', 'لا', 'فقط في OOP'],
          'correctIndex': 0,
          'explanation': 'يمكن ذلك لكنه يمنع إنشاء الكائن من الخارج (مفيد في بعض الأنماط).',
        },
        {
          'question': 'ما الفرق بين Constructor و setter؟',
          'options': ['Constructor ينفذ تلقائياً عند الإنشاء، setter يُستدعى يدوياً', 'لا فرق', 'setter ينفذ تلقائياً'],
          'correctIndex': 0,
          'explanation': 'Constructor يعمل تلقائياً عند إنشاء الكائن، أما setter فدالة يدوية.',
        },
        {
          'question': 'ما اسم الدالة التي تعدل قيمة خاصة (private)؟',
          'options': ['setter', 'getter', 'constructor'],
          'correctIndex': 0,
          'explanation': 'setter دالة عامة تسمح بتعديل قيمة خاصة.',
        },
        {
          'question': 'ما اسم الدالة التي ترجع قيمة خاصة (private)؟',
          'options': ['getter', 'setter', 'constructor'],
          'correctIndex': 0,
          'explanation': 'getter دالة عامة ترجع قيمة خاصة.',
        },
        {
          'question': 'هل يمكن استدعاء Constructor يدوياً بعد إنشاء الكائن؟',
          'options': ['لا', 'نعم', 'فقط في main'],
          'correctIndex': 0,
          'explanation': 'Constructor يُستدعى فقط تلقائياً عند الإنشاء.',
        },
        {
          'question': 'ماذا يحدث لو لم نعرّف Constructor في الكلاس؟',
          'options': ['يوجد Constructor افتراضي تلقائياً', 'الكلاس لا يعمل', 'خطأ في الترجمة'],
          'correctIndex': 0,
          'explanation': 'C++ توفر Constructor افتراضي إذا لم يُعرّف.',
        },
        {
          'question': 'ما الفائدة من private مع getter/setter؟',
          'options': ['التحكم في الوصول للبيانات', 'زيادة السرعة', 'تقليل الكود'],
          'correctIndex': 0,
          'explanation': 'تسمح بالتحكم في متى وكيف يتم الوصول للبيانات.',
        },
      ],
    },
    {
      'id': 9,
      'stage': 'البرمجة الكائنية OOP',
      'title': 'الوراثة (Inheritance) وتعدد الأشكال (Polymorphism)',
      'explanation':
          'الوراثة (Inheritance) تسمح لكلاس جديد (Derived) يرث خصائص ودوال كلاس قديم (Base). هذا يوفر إعادة استخدام الكود.\n\n'
          'الصيغة:\n'
          'class Derived : public Base { ... };\n\n'
          'أنواع الوصول في الوراثة:\n'
          '- public: الأعضاء public تبقى public، protected تبقى protected.\n'
          '- private: الأعضاء public و protected تصبح private في المشتق.\n\n'
          'تعدد الأشكال (Polymorphism):\n'
          '- يسمح للدالة نفسها تتصرف بشكل مختلف حسب الكائن.\n'
          '- نستخدم كلمة virtual في الكلاس الأساسي عشان نقدر نعيد تعريف الدالة في الكلاسات المشتقة.\n\n'
          'مثال:\n'
          'class Animal {\n'
          'public:\n'
          '  virtual void sound() { cout << "..."; }\n'
          '};\n'
          'class Dog : public Animal {\n'
          'public:\n'
          '  void sound() override { cout << "Woof"; }\n'
          '};',
      'examWarning':
          'رد بالك في الامتحان: الكلاس المشتق يقدر يصل للـ public و protected من الكلاس الأساسي، لكن ليس private. الأعضاء private تبقى مخفية تماماً.',
      'examples': [
        {
          'title': 'وراثة بسيطة',
          'code': '#include <iostream>\nusing namespace std;\n\nclass Animal {\npublic:\n  void eat() {\n    cout << "Eating..." << endl;\n  }\n};\n\nclass Dog : public Animal {\npublic:\n  void bark() {\n    cout << "Woof!" << endl;\n  }\n};\n\nint main() {\n  Dog d;\n  d.eat();\n  d.bark();\n  return 0;\n}',
          'output': 'Eating...\nWoof!',
        },
        {
          'title': 'تعدد الأشكال باستخدام virtual',
          'code': '#include <iostream>\nusing namespace std;\n\nclass Animal {\npublic:\n  virtual void sound() {\n    cout << "Some sound" << endl;\n  }\n};\n\nclass Dog : public Animal {\npublic:\n  void sound() override {\n    cout << "Woof" << endl;\n  }\n};\n\nint main() {\n  Animal* a = new Dog();\n  a->sound();\n  return 0;\n}',
          'output': 'Woof',
        },
        {
          'title': 'الوصول إلى protected من المشتق',
          'code': '#include <iostream>\nusing namespace std;\n\nclass Base {\nprotected:\n  int x = 10;\n};\n\nclass Derived : public Base {\npublic:\n  void show() {\n    cout << x << endl;\n  }\n};\n\nint main() {\n  Derived d;\n  d.show();\n  return 0;\n}',
          'output': '10',
        },
      ],
      'quiz': [
        {
          'question': 'ما الكلمة التي تستخدم للوراثة في C++؟',
          'options': [':', 'extends', 'inherits'],
          'correctIndex': 0,
          'explanation': 'في C++ نستخدم النقطتين ":" للوراثة (class Dog : public Animal).',
        },
        {
          'question': 'الكلاس المشتق يرث كل شيء من الكلاس الأساسي حتى private.',
          'options': ['صح', 'خطأ'],
          'correctIndex': 1,
          'explanation': 'خطأ، الأعضاء private لا يمكن الوصول لها من الكلاس المشتق مباشرة.',
        },
        {
          'question': 'تعدد الأشكال (Polymorphism) يسمح:',
          'options': ['نفس الدالة تتصرف بشكل مختلف حسب الكائن', 'إنشاء كلاس من كلاس', 'حذف الكلاس'],
          'correctIndex': 0,
          'explanation': 'هذا هو جوهر تعدد الأشكال: نفس الاسم، سلوك مختلف حسب الكائن.',
        },
        {
          'question': 'ما اسم الكلاس الذي يرث من غيره؟',
          'options': ['Derived', 'Base', 'Parent'],
          'correctIndex': 0,
          'explanation': 'الكلاس المشتق (Derived) هو الذي يرث من الكلاس الأساسي (Base).',
        },
        {
          'question': 'هل يمكن للكلاس المشتق إضافة دوال جديدة؟',
          'options': ['نعم', 'لا', 'فقط مع private'],
          'correctIndex': 0,
          'explanation': 'نعم، يمكنه إضافة دوال جديدة خاصة به.',
        },
        {
          'question': 'ما الفائدة الأساسية من الوراثة؟',
          'options': ['إعادة استخدام الكود', 'زيادة حجم البرنامج', 'إبطاء التنفيذ'],
          'correctIndex': 0,
          'explanation': 'الوراثة تسمح بإعادة استخدام خصائص ودوال الكلاس الأساسي.',
        },
        {
          'question': 'ماذا يطبع الكود:\nclass A {\npublic:\nvoid f(){ cout << "A"; }\n};\nclass B : public A {};\nint main(){ B b; b.f(); }',
          'options': ['A', 'B', 'خطأ'],
          'correctIndex': 0,
          'explanation': 'B ترث f من A فتنفذها وتطبع A.',
        },
        {
          'question': 'أي نوع وصول يسمح بالوراثة والوصول من الكلاس المشتق؟',
          'options': ['public', 'private', 'none'],
          'correctIndex': 0,
          'explanation': 'الوراثة public هي الأكثر شيوعاً وتسمح بالوصول للأعضاء public.',
        },
        {
          'question': 'هل تعدد الأشكال يحتاج كلمة virtual؟',
          'options': ['غالباً نعم لتجاوز الدوال', 'لا أبداً', 'فقط في main'],
          'correctIndex': 0,
          'explanation': 'virtual تُستخدم لتحقيق تعدد الأشكال عند تجاوز الدوال في الكلاسات المشتقة.',
        },
        {
          'question': 'ما العلاقة بين Base و Derived؟',
          'options': ['Derived يرث من Base', 'Base يرث من Derived', 'لا علاقة'],
          'correctIndex': 0,
          'explanation': 'الكلاس المشتق Derived يرث من الكلاس الأساسي Base.',
        },
        {
          'question': 'ماذا يحدث لو أعدنا تعريف دالة في Derived بنفس اسم دالة Base؟',
          'options': ['تتجاوزها (Override)', 'خطأ', 'تتجاهلها'],
          'correctIndex': 0,
          'explanation': 'الدالة في Derived تتجاوز دالة Base إذا كانت virtual.',
        },
        {
          'question': 'هل يمكن للكلاس المشتق أن يكون Base لكلاس آخر؟',
          'options': ['نعم', 'لا', 'فقط في C++11'],
          'correctIndex': 0,
          'explanation': 'يمكن أن يكون كلاس مشتق قاعدة لكلاس آخر (multi-level inheritance).',
        },
        {
          'question': 'ما نوع الوصول الافتراضي في الوراثة عند class؟',
          'options': ['private', 'public', 'protected'],
          'correctIndex': 0,
          'explanation': 'في class الافتراضي private، وفي struct الافتراضي public.',
        },
        {
          'question': 'هل يمكن أن يرث الكلاس من أكثر من كلاس في C++؟',
          'options': ['نعم (Multiple inheritance)', 'لا', 'فقط في Java'],
          'correctIndex': 0,
          'explanation': 'C++ تدعم الوراثة المتعددة (كلاس يرث من أكثر من كلاس).',
        },
        {
          'question': 'ما الفائدة من virtual؟',
          'options': ['تمكين تعدد الأشكال', 'زيادة السرعة', 'تقليل الكود'],
          'correctIndex': 0,
          'explanation': 'virtual تسمح باستدعاء الدالة الصحيحة حسب نوع الكائن الفعلي.',
        },
      ],
    },
  ];
}
