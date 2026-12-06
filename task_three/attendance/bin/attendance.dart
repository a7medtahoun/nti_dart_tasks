void main() {
  List<String> scans = ['ali', 'mona', 'ali', 'omar', 'sara', 'mona', 'ghost'];

  List<String> registered = ['ali', 'mona', 'omar', 'sara', 'hassan'];

  Set<String> present = scans.toSet();

  print('Scans: ${scans.length} | Real attendance: ${present.length}');

  Set<String> registeredSet = registered.toSet();

  Set<String> notRegistered = present.difference(registeredSet);

  print('Not registered: $notRegistered');

  List<String> absent = registered
      .where((name) => !present.contains(name))
      .toList();

  print('Absent: $absent');

  bool allNamesLongerThanTwo = present.every((name) => name.length > 2);
  bool anyoneStartsWithS = present.any((name) => name.startsWith('s'));
  print('All names longer than 2 letters? $allNamesLongerThanTwo');
  print("Anyone starts with 's'? $anyoneStartsWithS");
  int registeredPresent = present.intersection(registeredSet).length;
  double attendancePercentage = (registeredPresent / registered.length) * 100;
  print('Attendance percentage: ${attendancePercentage.toStringAsFixed(1)}%');
}
