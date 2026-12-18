double calculateFinalPrice(double totalPrice) {
  if (totalPrice > 1000) return totalPrice * 0.9;
  return totalPrice;
}
void main() {
  Map<String, double> products = {
    'pizza': 950.0,
    'mouse': 45.0,
    'keyboard': 180.0,
    'monitor': 650.0,
    'cable': 15.0,
  };
  List<String> cart = ['pizza', 'keyboard', 'mouse'];
  double totalPrice = 0;
  String mostExpensiveItem = "";
  double mostExpensivePrice = -1;
  for (int i = 0; i < cart.length; i++) {
    String item = cart[i];
    double price = products[item] ?? 0;
    print("$item : $price");
    totalPrice += price;
    if (price > mostExpensivePrice) { mostExpensivePrice = price; mostExpensiveItem = item; }
  }
  double finalPrice = calculateFinalPrice(totalPrice);
  print("totalBefore : $totalPrice");
  print("finalPrice : $finalPrice");
  print("mostExpensive : $mostExpensiveItem ($mostExpensivePrice)");
}
