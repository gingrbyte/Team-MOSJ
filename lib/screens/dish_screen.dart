import 'package:material_ui/material_ui.dart';

import '../main.dart';

class DishScreen extends StatelessWidget {
  final Dish dish;

  const DishScreen({super.key, required this.dish});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFDAA1),
        foregroundColor: const Color(0xFFB02A29),
        titleSpacing: 0,
        title: const Text('Menu', style: TextStyle(fontSize: 18)),
        actions: [
          IconButton(
            onPressed: () {
              // Later for the shopping cart
            },
            icon: const Icon(
              Icons.shopping_bag_outlined,
              size: 30,
              color: Color(0xFFB02A29),
            ),
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/Background-v2.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    dish.image,
                    width: double.infinity,
                    height: 240,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      dish.name,
                      style: const TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF6B2D16),
                      ),
                    ),
                    Text(
                      dish.formattedPrice,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFB02A29),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  '${dish.spicy ? 'Pittig' : 'Niet pittig' } · ${dish.sort} ',
                  style: const TextStyle(
                    fontSize: 14,
                    fontStyle: FontStyle.italic,
                    color: Color(0xFFB02A29),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  dish.longDescription,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF6B2D16),
                    height: 1.5,
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
