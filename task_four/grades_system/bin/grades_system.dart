void main() {
  List<String> names = [
    'Alice',
    'Bob',
    'Charlie',
    'Dina',
    'Essam',
  ];

  List<int> grades = [85, 92, 41, 74, 63];

  Map<String, int> students = Map.fromIterables(
    names,
    grades,
  );

  Map<String, int> gradesWithBonus = students.map(
    (name, grade) => MapEntry(
      name,
      (grade + 5).clamp(0, 100),
    ),
  );

  print('After bonus: $gradesWithBonus');



  gradesWithBonus.forEach((name, grade) {
    String result;

    if (grade >= 85) {
      result = 'Excellent';
    } else if (grade >= 75) {
      result = 'Very good';
    } else if (grade >= 65) {
      result = 'Good';
    } else if (grade >= 50) {
      result = 'Acceptable';
    } else {
      result = 'Fail';
    }

    print('$name: $result');
  });
  gradesWithBonus.forEach((name, grade) {
    String result;

    switch (grade ~/ 10) {
      case 10:
      case 9:
        result = 'Excellent';
        break;

      case 8:
        result = grade >= 85 ? 'Excellent' : 'Very good';
        break;

      case 7:
        result = 'Very good';
        break;

      case 6:
        result = 'Good';
        break;

      case 5:
        result = 'Acceptable';
        break;

      default:
        result = 'Fail';
    }

    print('$name: $result');
  });
  List<MapEntry<String, int>> sortedEntries =
      gradesWithBonus.entries.toList();
  sortedEntries.sort(
    (a, b) => b.value.compareTo(a.value),
  );
  print('Top 3:');
  for (int i = 0; i < 3; i++) {
    print('${i + 1}) ${sortedEntries[i].key} ${sortedEntries[i].value}');
  }
  Map<String, int> honorList = Map.from(gradesWithBonus);
  honorList.removeWhere(
    (name, grade) => grade < 50,
  );
  print('Honor list: $honorList');
  Map<String, int> sortedMap = {
    for (var e in sortedEntries) e.key: e.value,
  };

  print('Sorted Map: $sortedMap');
}