void main() {
  Map<String, double> products = {
    'Keyboard': 180.0,
    'Mouse': 45.0,
    'Monitor': 650.0,
    'USB Cable': 15.0,
    'Headphones': 120.0,
  };
  var first = products.entries.first;
  String mostExpensiveName = first.key;
  double mostExpensivePrice = first.value;
  String cheapestName = first.key;
  double cheapestPrice = first.value;
  double totalPrice = 0;
  List<String> over100 = [];
  for (var e in products.entries) {
    print("${e.key} : ${e.value}");
    totalPrice += e.value;
    if (e.value > mostExpensivePrice) { mostExpensivePrice = e.value; mostExpensiveName = e.key; }
    if (e.value < cheapestPrice) { cheapestPrice = e.value; cheapestName = e.key; }
    if (e.value > 100) over100.add(e.key);
  }
  print("mostExpensive : $mostExpensiveName ($mostExpensivePrice)");
  print("cheapest : $cheapestName ($cheapestPrice)");
  print("totalPrice : $totalPrice");
  print("over100 : $over100");
}
