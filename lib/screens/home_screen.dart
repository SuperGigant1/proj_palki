import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../models/food_item.dart';
import '../widgets/food_card.dart';
import '../widgets/menu_drawer.dart';
import '../providers/cart_provider.dart';
import '../screens/cart_screen.dart';
import '../screens/item_detail_screen.dart';

// Глобальный ключ для доступа к состоянию HomeScreen
final GlobalKey<HomeScreenState> homeScreenKey = GlobalKey<HomeScreenState>();

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  String selectedCategory = 'Все';
  List<FoodItem> foods = [];
  List<FoodItem> filteredFoods = [];
  final TextEditingController _searchController = TextEditingController();
  late ScrollController _scrollController;

  String selectedCity = 'Челябинск';
  final List<String> cities = [
    'Челябинск',
    'Москва',
    'Санкт-Петербург',
    'Екатеринбург',
    'Казань',
    'Новосибирск',
  ];

  final List<Map<String, String>> categories = [
    {'name': 'Все', 'icon': 'assets/svg/все блюда.svg'},
    {'name': 'Пицца', 'icon': 'assets/svg/пицца.svg'},
    {'name': 'Кебаб', 'icon': 'assets/svg/кебаб.svg'},
    {'name': 'Бургер', 'icon': 'assets/svg/бургер.svg'},
  ];

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _loadFoods();
    _searchController.addListener(_filterFoods);
  }

  @override
  void dispose() {
    _searchController.removeListener(_filterFoods);
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _loadFoods() {
    setState(() {
      foods = FoodItem.getFoodsByCategory(selectedCategory);
      filteredFoods = foods;
    });
  }

  void _filterFoods() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        filteredFoods = foods;
      } else {
        filteredFoods = foods
            .where((food) => food.name.toLowerCase().contains(query))
            .toList();
      }
    });
  }

  void _toggleFavorite(FoodItem food) {
    setState(() {
      food.isFavorite = !food.isFavorite;
    });
  }

  void scrollToTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void selectCategory(String category) {
    setState(() {
      selectedCategory = category;
      foods = FoodItem.getFoodsByCategory(category);
      filteredFoods = foods;
      _searchController.clear();
    });
  }

  void _openCitySelector() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.4,
          minChildSize: 0.3,
          maxChildSize: 0.6,
          expand: false,
          builder: (context, scrollController) {
            return Column(
              children: [
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    'Выберите город',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                const Divider(),
                Expanded(
                  child: ListView.builder(
                    controller: scrollController,
                    itemCount: cities.length,
                    itemBuilder: (context, index) {
                      final city = cities[index];
                      return ListTile(
                        title: Text(city),
                        trailing: selectedCity == city
                            ? const Icon(
                                Icons.check,
                                color: Color.fromARGB(255, 51, 51, 51),
                              )
                            : null,
                        onTap: () {
                          setState(() {
                            selectedCity = city;
                          });
                          Navigator.pop(context);
                        },
                      );
                    },
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);

    return Scaffold(
      key: homeScreenKey,
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      drawer: const MenuDrawer(),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(100),
        child: Container(
          color: Colors.white,
          child: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        '9:41',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Row(
                        children: [
                          SvgPicture.asset(
                            'assets/svg/Mobile_Signal.svg',
                            width: 17,
                            height: 10.67,
                          ),
                          const SizedBox(width: 4),
                          SvgPicture.asset(
                            'assets/svg/Wifi.svg',
                            width: 15.27,
                            height: 10.97,
                          ),
                          const SizedBox(width: 4),
                          SvgPicture.asset(
                            'assets/svg/Battery.svg',
                            width: 24.33,
                            height: 11.33,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Builder(
                        builder: (context) {
                          return IconButton(
                            icon: SvgPicture.asset(
                              'assets/svg/меню.svg',
                              width: 24,
                              height: 24,
                            ),
                            onPressed: () => Scaffold.of(context).openDrawer(),
                          );
                        },
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: _openCitySelector,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              selectedCity,
                              style: const TextStyle(
                                color: Color.fromARGB(221, 52, 52, 52),
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(width: 8),
                            SvgPicture.asset(
                              'assets/svg/выбор города.svg',
                              width: 9,
                              height: 9,
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        icon: SvgPicture.asset(
                          'assets/svg/корзина.svg',
                          width: 24,
                          height: 24,
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const CartScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: RepaintBoundary(
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: Text(
                    'Голоден?',
                    style: TextStyle(fontSize: 34, fontWeight: FontWeight.w500),
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Поиск по меню',
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(12),
                        child: SvgPicture.asset(
                          'assets/svg/знач.поиск.svg',
                          width: 18,
                          height: 18,
                          colorFilter: const ColorFilter.mode(
                            Color.fromARGB(255, 51, 51, 51),
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                      suffixIcon: _searchController.text.isNotEmpty
                          ? IconButton(
                              icon: const Icon(
                                Icons.clear,
                                size: 18,
                                color: Color.fromARGB(255, 130, 130, 130),
                              ),
                              onPressed: () {
                                _searchController.clear();
                              },
                            )
                          : null,
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.all(16),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: categories.map((category) {
                    final categoryName = category['name']!;
                    final iconPath = category['icon']!;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedCategory = categoryName;
                          foods = FoodItem.getFoodsByCategory(categoryName);
                          filteredFoods = foods;
                          _searchController.clear();
                        });
                      },
                      child: _HoverItem(
                        iconPath: iconPath,
                        label: categoryName,
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                filteredFoods.isEmpty
                    ? const Padding(
                        padding: EdgeInsets.all(32),
                        child: Center(
                          child: Text(
                            'Товар не найден',
                            style: TextStyle(
                              fontSize: 16,
                              color: Color.fromARGB(255, 130, 130, 130),
                            ),
                          ),
                        ),
                      )
                    : ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: filteredFoods.length,
                        itemBuilder: (context, index) {
                          final food = filteredFoods[index];
                          return FoodCard(
                            food: food,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      ItemDetailScreen(food: food),
                                ),
                              );
                            },
                            onAddToCart: () {
                              cartProvider.addToCart(food);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Добавлено в корзину'),
                                ),
                              );
                            },
                            onFavorite: () => _toggleFavorite(food),
                          );
                        },
                      ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HoverItem extends StatefulWidget {
  final String iconPath;
  final String label;

  const _HoverItem({required this.iconPath, required this.label});

  @override
  State<_HoverItem> createState() => __HoverItemState();
}

class __HoverItemState extends State<_HoverItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Column(
        children: [
          SvgPicture.asset(
            widget.iconPath,
            width: 24,
            height: 24,
            colorFilter: ColorFilter.mode(
              _isHovered
                  ? const Color.fromARGB(255, 51, 51, 51)
                  : const Color.fromARGB(255, 130, 130, 130),
              BlendMode.srcIn,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            widget.label,
            style: TextStyle(
              color: _isHovered
                  ? const Color.fromARGB(255, 51, 51, 51)
                  : const Color.fromARGB(255, 130, 130, 130),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
