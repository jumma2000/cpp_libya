import '../models/lesson_model.dart';
import 'lessons_seed.dart';
import 'lessons_seed_extra.dart';
import 'lessons_seed_oop.dart';
import 'lessons_seed_advanced.dart';

class LessonsRepository {
  LessonsRepository._();

  static List<LessonModel> getAllLessons() {
    final combined = <Map<String, dynamic>>[
      ...LessonsSeed.rawLessons,
      ...LessonsSeedExtra.rawLessons,
      ...LessonsSeedOop.rawLessons,
      ...LessonsSeedAdvanced.rawLessons,
    ];
    return combined.map((e) => LessonModel.fromMap(e)).toList();
  }
}
