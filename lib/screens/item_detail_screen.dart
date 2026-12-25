import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../models/food_item.dart';
import '../providers/cart_provider.dart';
import 'package:provider/provider.dart';
import '../screens/cart_screen.dart';

class ItemDetailScreen extends StatefulWidget {
  final FoodItem food;

  const ItemDetailScreen({super.key, required this.food});

  @override
  State<ItemDetailScreen> createState() => _ItemDetailScreenState();
}

class _ItemDetailScreenState extends State<ItemDetailScreen> {
  String _selectedSection = 'Дополнительно';

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final food = widget.food;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Container(
            height: 280,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFFF5F5F5),
              image: DecorationImage(
                image: AssetImage(food.imagePath),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          '9:41',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        Row(
                          children: [
                            SvgPicture.asset(
                              'assets/svg/Mobile_Signal_white.svg',
                              width: 17,
                              height: 10.67,
                            ),
                            const SizedBox(width: 6),
                            SvgPicture.asset(
                              'assets/svg/Wifi_(2)_white.svg',
                              width: 15.27,
                              height: 10.97,
                            ),
                            const SizedBox(width: 6),
                            SvgPicture.asset(
                              'assets/svg/Battery_white.svg',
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
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          icon: SvgPicture.asset(
                            'assets/svg/вернуться назад.svg',
                            width: 45,
                            height: 45,
                          ),
                          onPressed: () => Navigator.pop(context),
                        ),
                        IconButton(
                          icon: SvgPicture.asset(
                            'assets/svg/Cart_(2).svg',
                            width: 45,
                            height: 45,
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
          DraggableScrollableSheet(
            initialChildSize: 0.55,
            minChildSize: 0.4,
            maxChildSize: 0.8,
            builder: (context, scrollController) {
              return Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                ),
                child: SingleChildScrollView(
                  controller: scrollController,
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.centerRight,
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              food.isFavorite = !food.isFavorite;
                            });
                          },
                          child: SizedBox(
                            width: 28,
                            height: 28,
                            child: food.isFavorite
                                ? const Icon(
                                    Icons.favorite,
                                    size: 28,
                                    color: Color.fromARGB(255, 51, 51, 51),
                                  )
                                : SvgPicture.asset(
                                    'assets/svg/отметить понравившееся.svg',
                                    width: 24,
                                    height: 24,
                                    colorFilter: const ColorFilter.mode(
                                      Color.fromARGB(255, 51, 51, 51),
                                      BlendMode.srcIn,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        food.name,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              SvgPicture.asset(
                                'assets/svg/star.svg',
                                width: 14,
                                height: 14,
                                colorFilter: const ColorFilter.mode(
                                  Color.fromARGB(255, 0, 0, 0),
                                  BlendMode.srcIn,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${food.rating}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                ' (${food.reviewCount}+)',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color.fromARGB(255, 51, 51, 51),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                food.deliveryTime,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color.fromARGB(255, 51, 51, 51),
                                ),
                              ),
                            ],
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(bottom: 3),
                                child: SvgPicture.asset(
                                  'assets/svg/₽.svg',
                                  width: 10,
                                  height: 10,
                                  colorFilter: const ColorFilter.mode(
                                    Color.fromARGB(255, 82, 81, 81),
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 2),
                              Text(
                                '${food.price}',
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Color.fromARGB(255, 0, 0, 0),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Text(
                        food.description.isNotEmpty
                            ? food.description
                            : 'Нет описания',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            cartProvider.addToCart(food);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  '${food.name} добавлен в корзину',
                                ),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(
                              255,
                              242,
                              201,
                              76,
                            ),
                            foregroundColor: const Color.fromARGB(
                              255,
                              51,
                              51,
                              51,
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: const Text(
                            'Купить',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildSectionTab('Дополнительно'),
                          _buildSectionTab('Похожие'),
                          _buildSectionTab('Отзывы'),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _buildSectionContent(),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTab(String title) {
    final isSelected = _selectedSection == title;
    return GestureDetector(
      onTap: () => setState(() => _selectedSection = title),
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected
                  ? const Color.fromARGB(255, 51, 51, 51)
                  : const Color.fromARGB(255, 130, 130, 130),
            ),
          ),
          const SizedBox(height: 4),
          Container(
            height: 2,
            width: 45,
            color: isSelected
                ? const Color.fromARGB(255, 51, 51, 51)
                : Colors.transparent,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionContent() {
    switch (_selectedSection) {
      case 'Дополнительно':
        return Column(
          children: [
            const SizedBox(height: 8),
            _buildAdditionalItem(
              name: 'Просто кофе',
              description: 'Вкусный зерновой кофе-чеек',
              price: '200 руб',
              imagePath: 'assets/png/Rectangle 2.png',
            ),
            _buildAdditionalItem(
              name: 'Просто кофе',
              description: 'Вкусный зерновой кофе-чеек',
              price: '200 руб',
              imagePath: 'assets/png/Rectangle 2.png',
            ),
            _buildAdditionalItem(
              name: 'Просто кофе',
              description: 'Вкусный зерновой кофе-чеек',
              price: '200 руб',
              imagePath: 'assets/png/Rectangle 2.png',
            ),
            _buildAdditionalItem(
              name: 'Просто кофе',
              description: 'Вкусный зерновой кофе-чеек',
              price: '200 руб',
              imagePath: 'assets/png/Rectangle 2.png',
            ),
          ],
        );
      case 'Похожие':
        return const SizedBox();
      case 'Отзывы':
        return const Column();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildAdditionalItem({
    required String name,
    required String description,
    required String price,
    required String imagePath,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(
              255,
              51,
              51,
              51,
            ).withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              imagePath,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 60,
                  height: 60,
                  color: const Color(0xFFF5F5F5),
                  child: const Icon(
                    Icons.fastfood,
                    size: 30,
                    color: Color.fromARGB(255, 130, 130, 130),
                  ),
                );
              },
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      price,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color.fromARGB(255, 51, 51, 51),
                      ),
                    ),
                  ],
                ),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color.fromARGB(255, 130, 130, 130),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
