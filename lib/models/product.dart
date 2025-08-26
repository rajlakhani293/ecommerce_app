class Product {
  final String name;
  final String category;
  final double price;
  final double? oldPrice;
  final String imageUrl;
  final bool isFavorite;
  final String description;

  const Product({
    required this.name,
    required this.category,
    required this.price,
    this.oldPrice,
    required this.imageUrl,
    this.isFavorite = false,
    required this.description,
  });
}
final List<Product> products = [
  const Product(
    name: 'Running Shoes',
    category: 'Footwear',
    price: 999,
    oldPrice: 1500,
    imageUrl: 'assets/images/shoes2.jpg',
    description: 'Lightweight shoes perfect for running and daily workouts.',
  ),
  const Product(
    name: 'Apple Watch',
    category: 'Electronics',
    price: 20000,
    isFavorite: true,
    oldPrice: 40000,
    imageUrl: 'assets/images/Apple_watch.jpg',
    description: 'Track your fitness and notifications with this sleek smartwatch.',
  ),
  const Product(
    name: 'Laptop',
    category: 'Electronics',
    price: 65000,
    oldPrice: 70000,
    imageUrl: 'assets/images/laptop.jpg',
    description: 'Laptop with high performance.',
  ),
  const Product(
    name: 'Jordan Shoes',
    category: 'Footwear',
    price: 12000,
    oldPrice: 15000,
    imageUrl: 'assets/images/shoe.jpg',
    description: 'Nike Air Jordan Shoes.',
  ),
  const Product(
    name: 'Cotton T-Shirt',
    category: 'Clothing',
    price: 449,
    oldPrice: 500,
    imageUrl: 'assets/images/t-shirt.jpg',
    description: 'Soft and breathable cotton t-shirt available in various sizes.',
  ),
];
