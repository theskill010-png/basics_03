int calculateSum(List<int> numbers) {
  int box = 0;
  for (int i = 0; i < numbers.length; i++) { box += numbers[i]; }
  return box;
}
double calculateAverage(List<int> numbers) {
  if (numbers.isEmpty) return 0;
  return calculateSum(numbers) / numbers.length;
}
int findLargest(List<int> numbers) {
  int box = numbers[0];
  for (int i = 0; i < numbers.length; i++) {
    if (numbers[i] > box) box = numbers[i];
  }
  return box;
}
int countEvens(List<int> numbers) {
  int box = 0;
  for (int i = 0; i < numbers.length; i++) {
    if (numbers[i] % 2 == 0) box++;
  }
  return box;
}
List<int> filterAbove20(List<int> numbers) {
  List<int> res = [];
  for (int i = 0; i < numbers.length; i++) {
    if (numbers[i] > 20) res.add(numbers[i]);
  }
  return res;
}
void main() {
  List<int> numbers = [23, 775, 32, 56, 98, 34, 54, 66, 9, 8];
  print("sum : ${calculateSum(numbers)}");
  print("avg : ${calculateAverage(numbers)}");
  print("largest : ${findLargest(numbers)}");
  print("evens : ${countEvens(numbers)}");
  print("above20 : ${filterAbove20(numbers)}");
}
