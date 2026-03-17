class Student {
  final String name;
  final String studentID;
  final String programme;
  final int level;

  Student({
    required this.name,
    required this.studentID,
    required this.programme,
    required this.level,
  }) : assert(level >= 100 && level <= 400, 'Level must be between 100 and 400');
}
