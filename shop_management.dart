class Product {
  String name;
  double price;
  Product(this.name, this.price);
}

enum OrderStatus { PENDING, DELIVERED, PICKED_UP }

class Order {
  int id;
  Map<Product, int> items;
  String deliveryType; // 'delivery' or 'pickup'

  Order(this.id, this.items, this.deliveryType);

  double calculateTotal() {
    double total = 0;
    items.forEach((p, qty) {
      total += p.price * qty;
    });
    if (deliveryType == 'delivery') total += 5; // delivery fee
    return total;
  }
}

void main() {
  var laptop = Product('Laptop', 1200);
  var mouse = Product('Mouse', 25);
  var order1 = Order(1, {laptop: 1, mouse: 2}, 'pickup');
  var order2 = Order(2, {laptop: 1, mouse: 2}, 'delivery');

  print('Pickup Total: ${order1.calculateTotal()}');
  print('Delivery Total: ${order2.calculateTotal()}');
}
