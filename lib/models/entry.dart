import 'package:hive/hive.dart';

part 'entry.g.dart';

@HiveType(typeId: 0)
class Entry extends HiveObject {
  @HiveField(0)
  DateTime date;

  @HiveField(1)
  String glyph;

  @HiveField(2)
  String? threeAmPath;

  @HiveField(3)
  String? wakePath;

  Entry({
    required this.date,
    required this.glyph,
    this.threeAmPath,
    this.wakePath,
  });
}
