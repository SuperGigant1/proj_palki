class FoodItem {
  final String id;
  final String name;
  final String description;
  final double price;
  final double rating;
  final int reviewCount;
  final String deliveryTime;
  final String imagePath;
  final String category;
  bool isFavorite;

  FoodItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.rating,
    required this.reviewCount,
    required this.deliveryTime,
    required this.imagePath,
    required this.category,
    this.isFavorite = false,
  });

  static List<FoodItem> getAllFoods() {
    return [
      FoodItem(
        id: '1',
        name: 'Сытый Питт',
        description:
            'Et consectetur commodo ut consectetur ex nulla voluptate commodo ipsum incididunt qui dolor.',
        price: 300,
        rating: 4.5,
        reviewCount: 100,
        deliveryTime: '25-30 мин',
        imagePath: 'assets/png/food/Сытый Питт.png',
        category: 'Бургер',
      ),
      FoodItem(
        id: '2',
        name: 'Вкусняшка Миа',
        description: '',
        price: 300,
        rating: 4.5,
        reviewCount: 100,
        deliveryTime: '25-30 мин',
        imagePath: 'assets/png/food/Вкусняшка Миа.png',
        category: '',
      ),
      FoodItem(
        id: '3',
        name: 'Горячий парень',
        description: '',
        price: 300,
        rating: 4.5,
        reviewCount: 100,
        deliveryTime: '25-30 мин',
        imagePath: 'assets/png/food/Горячий парень.png',
        category: '',
      ),
      FoodItem(
        id: '4',
        name: 'Дерзкая Марго',
        description: '',
        price: 300,
        rating: 4.5,
        reviewCount: 100,
        deliveryTime: '25-30 мин',
        imagePath: 'assets/png/food/Дерзкая Марго.png',
        category: 'Пицца',
      ),
    ];
  }

  static List<FoodItem> getFoodsByCategory(String category) {
    if (category == 'Все') {
      return getAllFoods();
    }
    return getAllFoods().where((food) => food.category == category).toList();
  }
}
