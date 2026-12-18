void main() {
  List<int> numbers = [23, 775, 32, 56, 98, 34, 54, 66, 9, 8];
  int largest = numbers[0];
  int smalles = numbers[0];
  int sum = 0;
  int countAbove50 = 0;
  List<int> evens = [];
  List<int> odds = [];
  for (int i = 0; i < numbers.length; i++) {
    int n = numbers[i];
    if (n % 2 == 0) { evens.add(n); } else { odds.add(n); }
    if (n > largest) largest = n;
    if (n < smalles) smalles = n;
    if (n > 50) countAbove50++;
    sum += n;
  }
  double average = sum / numbers.length;
  print("evens : $evens");
  print("odds : $odds");
  print("largest : $largest");
  print("smallest : $smalles");
  print("sum : $sum");
  print("average : $average");
  print("countAbove50 : $countAbove50");
}
