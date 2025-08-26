

import '../model/order.dart';

class OrderRepository {
  List<Order> getOrders() {
    return [
      Order(
        orderNumber: '123432',
        itemCount: 2,
        totalAmount: 18000,
        status: OrderStatus.active,
        imageUrl: 'assets/images/Apple_watch.jpg',
        orderDate: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      Order(
        orderNumber: '983742',
        itemCount: 1,
        totalAmount: 799.0,
        status: OrderStatus.completed,
        imageUrl: 'assets/images/laptop.jpg',
        orderDate: DateTime.now().subtract(const Duration(days: 1, hours: 5)),
      ),
      Order(
        orderNumber: '562913',
        itemCount: 4,
        totalAmount: 4599.9,
        status: OrderStatus.cancelled,
        imageUrl: 'assets/images/shoe.jpg',
        orderDate: DateTime.now().subtract(const Duration(days: 3)),
      ),
      Order(
        orderNumber: '786120',
        itemCount: 3,
        totalAmount: 1200.0,
        status: OrderStatus.completed,
        imageUrl: 'assets/images/shoe2.jpg',
        orderDate: DateTime.now().subtract(const Duration(hours: 10)),
      ),
      Order(
        orderNumber: '341298',
        itemCount: 5,
        totalAmount: 7590.5,
        status: OrderStatus.active,
        imageUrl: 'assets/images/t-shirt.jpg',
        orderDate: DateTime.now().subtract(const Duration(minutes: 45)),
      ),
    ];
  }

  List<Order> getOrderByStatus(OrderStatus status){
    return getOrders().where((order)=> order.status == status).toList();
  }
}
