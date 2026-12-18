void main() {
  List<String> words = ['dart', 'flutter', 'dart', 'code', 'map', 'flutter', 'dart', 'list'];
  Map<String, int> wordCount = {};
  for (int i = 0; i < words.length; i++) {
    String w = words[i];
    wordCount[w] = (wordCount[w] ?? 0) + 1;
  }
  String mostRepeatedWord = "";
  int highestCount = 0;
  for (var e in wordCount.entries) {
    print("${e.key} : ${e.value}");
    if (e.value > highestCount) { highestCount = e.value; mostRepeatedWord = e.key; }
  }
  int uniqueCount = wordCount.keys.length;
  print("uniqueWords : ${wordCount.keys.toList()}");
  print("mostRepeated : $mostRepeatedWord ($highestCount)");
  print("uniqueCount : $uniqueCount");
}
