void main() {
  List<Map<String, dynamic>> students = [
    {'name': 'mostafa', 'grade': 85},
    {'name': 'sara', 'grade': 42},
    {'name': 'omar', 'grade': 94},
    {'name': 'mona', 'grade': 50},
    {'name': 'youssef', 'grade': 38},
  ];
  List<Map<String, dynamic>> passedStudents = [];
  List<Map<String, dynamic>> failedStudents = [];
  int totalGrades = 0;
  var topStudent = students[0];
  for (int i = 0; i < students.length; i++) {
    var s = students[i];
    print("${s['name']} : ${s['grade']}");
    totalGrades += s['grade'] as int;
    if (s['grade'] >= 50) { passedStudents.add(s); } else { failedStudents.add(s); }
    if (s['grade'] > topStudent['grade']) topStudent = s;
  }
  double classAverage = totalGrades / students.length;
  print("passed : $passedStudents");
  print("failed : $failedStudents");
  print("totalGrades : $totalGrades");
  print("classAverage : $classAverage");
  print("topStudent : ${topStudent['name']} (${topStudent['grade']})");
}
