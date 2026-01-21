
void main(){

print(swapNumber(0));
}

  // ==================== Question 1 ====================
  int swapNumber(int number) {
  if (number == 0) {
    return 1;
  } else {
    return 0;
  }
}


  // ==================== Question 2 ====================
  bool checkLetters(String str) {

  str = str.replaceAll(" ", "").toLowerCase(); // يحذف المسافات ويحول الحروف كلها الى احرف سمول

  Set<String> letters = {}; // استخدمت سيت لانه مايقبل التكرار 

  for (int i = 0; i < str.length; i++) {
    String char = str[i];
    if (char.codeUnitAt(0) >= 97 && char.codeUnitAt(0) <= 122) {
      letters.add(char);
    }
  }

  return letters.length == 26;
}


  // ==================== Question 3 ====================
  void countLetters(String str) {
  Map<String, int> map = {};

  for (int i = 0; i < str.length; i++) {
    String char = str[i];

    if (map.containsKey(char)) {
      map[char] = map[char]! + 1;
    } else {
      map[char] = 1;
    }
  }

  print(map);
}


  // ==================== Extra Credit ====================
void countLettersList(String str) {
  List<String> list = [];

  for (int i = 0; i < str.length; i++) {
    list.add(str[i]);
  }

  list.sort();

  for (int i = 0; i < list.length; i++) {
    int count = 1;

    if (i > 0 && list[i] == list[i - 1]) { // اذا كان الحرف متكرر تسكبه عشان مايطبع نفس الحرف اكثر من مره
      continue;
    }

    // نحسب التكرار
    for (int j = i + 1; j < list.length; j++) {
      if (list[i] == list[j]) {
        count++;
      }
    }

    print("${list[i]}: $count");
  }
}



