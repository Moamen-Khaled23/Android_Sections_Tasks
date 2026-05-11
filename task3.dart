void main() {
  Set<String> memberRegistry = {};

  insertMember(memberRegistry, "mohamed");
  insertMember(memberRegistry, "ali");
  insertMember(memberRegistry, "sara");

  insertMember(memberRegistry, "mohamed");

  print("Students (Recursive) ");
  displayMembersLoop(memberRegistry.toList(), 0);

  print("\n Students (Lambda forEach) ");
  memberRegistry.forEach((item) => print(item));

  Set<String> secondaryBatch = {"omar", "mona"};
  memberRegistry = {...memberRegistry, ...secondaryBatch};

  print("\n After Merging ");
  memberRegistry.forEach((item) => print(item));

  Map<String, List<double>> academicRecords = {};

  registerModule(academicRecords, "mohamed", "Math", score: 90);
  registerModule(academicRecords, "mohamed", "Science", score: 80);
  registerModule(academicRecords, "mohamed", "English", score: 70);

  registerModule(academicRecords, "ali", "Math", score: 100);
  registerModule(academicRecords, "ali", "Science", score: 85);

  print("\n=== Averages ===");
  outputMeanValue(academicRecords, "mohamed");
  outputMeanValue(academicRecords, "ali");
}

void insertMember(Set<String> collection, String label) {
  collection.add(label);
}

void displayMembersLoop(List<String> items, int pos) {
  if (pos == items.length) return;

  print(items[pos]);
  displayMembersLoop(items, pos + 1);
}

void registerModule(
  Map<String, List<double>> storage,
  String key,
  String subject, {
  double score = 0,
}) {
  if (!storage.containsKey(key)) {
    storage[key] = [];
  }

  storage[key]!.add(score);
}

double computeMean(List<double> values, double Function(double, double) logic) {
  return values.reduce(logic) / values.length;
}

void outputMeanValue(Map<String, List<double>> info, String identity) {
  if (!info.containsKey(identity)) {
    print("Student not found");
    return;
  }

  var points = info[identity]!;

  double result = computeMean(points, (x, y) => x + y);

  print("$identity average = ${result.toStringAsFixed(2)}");
}