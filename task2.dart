import 'dart:io';

void main() {
  List<List<dynamic>> dataStore = [];
  beginProcess(dataStore);
}

void beginProcess(List<List<dynamic>> storage) {
  print("Enter number of students:");
  int total = fetchInt();

  for (int x = 0; x < total; x++) {
    print("Enter student ${x + 1} name:");
    String userName = fetchString();

    while (!validateInput(userName)) {
      print("Invalid name! Use letters and spaces only:");
      userName = fetchString();
    }

    print("Enter number of subjects:");
    int subjectsCount = fetchInt();

    double runningTotal = 0;

    for (int y = 0; y < subjectsCount; y++) {
      print("Enter subject ${y + 1} grade:");
      double mark = fetchDouble();
      while(mark > 100 || mark < 0){
        print("invalid grade , try again :");
        mark = fetchDouble();
      }
      runningTotal += mark;
    }

    double finalRatio = runningTotal / subjectsCount;
    storage.add([userName, finalRatio]);
  }

  executionLoop(storage);
}

void executionLoop(List<List<dynamic>> infoList) {
  while (true) {
    print("\nMenu:");
    print("1. Show All Results");
    print("2. Search Student");
    print("3. Exit");

    int userSelection = fetchInt();

    switch (userSelection) {
      case 1:
        displayReport(infoList);
        break;
      case 2:
        locateScholar(infoList);
        break;
      case 3:
        print("Goodbye");
        return;
      default:
        print("Invalid choice");
    }
  }
}

void displayReport(List<List<dynamic>> records) {
  for (var entry in records) {
    String title = entry[0];
    double score = entry[1];

    String code = determineLevel(score);

    print("${title.toUpperCase()} | Avg: ${score.toStringAsFixed(2)} | Grade: $code");
  }
}

void locateScholar(List<List<dynamic>> items) {
  print("Enter student name to search:");
  String target = fetchString();

  bool isExist = false;

  for (var item in items) {
    String currentTitle = item[0];
    double currentScore = item[1];

    if (currentTitle.toLowerCase() == target.toLowerCase()) {
      print("Average: ${currentScore.round()}");
      isExist = true;
      break;
    }
  }

  if (!isExist) {
    print("Student not found");
  }
}

String determineLevel(double val) {
  if (val >= 90) return "A";
  if (val >= 75) return "B";
  if (val >= 60) return "C";
  return "F";
}

String fetchString() {
  String? content = stdin.readLineSync();
  while (content == null || content.trim().isEmpty) {
    print("Invalid input, try again:");
    content = stdin.readLineSync();
  }
  return content;
}

int fetchInt() {
  String raw = fetchString();
  int? val = int.tryParse(raw);
  while (val == null) {
    print("Invalid number, try again:");
    raw = fetchString();
    val = int.tryParse(raw);
  }
  return val;
}

double fetchDouble() {
  String raw = fetchString();
  double? val = double.tryParse(raw);
  while (val == null) {
    print("Invalid number, try again:");
    raw = fetchString();
    val = double.tryParse(raw);
  }
  return val;
}

bool validateInput(String str) => RegExp(r'^[a-zA-Z\s]+$').hasMatch(str);