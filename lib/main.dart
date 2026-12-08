import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

import 'screens/dish_screen.dart';
import 'screens/payment_screen.dart';

void main() {
  runApp(const MyApp());
}

class Dish {
  final String name;
  final String description;
  final double price;
  final String image;
  final String sort;
  final String longDescription;
  final bool spicy;

  const Dish(
    this.name,
    this.description,
    this.price,
    this.image, {
      required this.sort,
      required this.longDescription,
      this.spicy = false,
  });

  String get formattedPrice =>
      '€ ${price.toStringAsFixed(2).replaceAll('.', ',')}';
}

const dishes = [
  Dish(
    'Shoyu Ramen',
    'Heldere sojabouillon',
    14.50,
    'assets/shoyu-ramen.png',
    sort: 'Varkensvlees',
    longDescription: 'Een heldere, hartige bouillon op basis van Japanse sojasaus. Met noedels, chashu (geroosterd varkensvlees), bamboescheuten, lente-ui en een half ei.',
  ),
  Dish(
    'Tonkotsu Ramen',
    'Romige varkensbouillon',
    15.50,
    'assets/tonkotsu-ramen.png',
    sort: 'Varkensvlees',
    longDescription: 'Een romige, witte bouillon van varkensbotten. Met dunne noedels, chashu (geroosterd varkensvlees), lente-ui en een half ei.',
  ),
  Dish(
    'Spicy Miso',
    'Pittige misobouillon',
    16.00,
    'assets/spicy-miso.png',
    sort: 'Groente',
    longDescription: 'Een rijke, pittige misobouillon met chili-olie. Met noedels, chashu, mais, taugé, lente-ui en een half ei.',
    spicy: true,
  ),
  Dish(
    'Veggie Ramen',
    'Groentebouillon, vegetarisch',
    16.00,
    'assets/veggie-ramen.png',
    sort: 'Groente',
    longDescription: 'Een smaakvolle, volledig plantaardige groentebouillon. Met noedels, gemarineerde tofu, shiitake, paksoi, mais en lente-ui.',
  ),
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Yume Ramen App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(textTheme: GoogleFonts.mochiyPopOneTextTheme()),
      home: const MyHomePage(title: 'Yume Ramen'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: const Color(0xFFFFDAA1),
        title: Text(
          title,
          style: const TextStyle(color: Color(0xFFB02A29), fontSize: 23),
          textAlign: TextAlign.start,
        ),
        actions: [
          IconButton(
            onPressed: () {
              // Later for the shopping cart
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PaymentScreen(),
                ),
              );              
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
        child: Padding(
          padding: const EdgeInsets.only(
            top: 30,
            left: 20,
            right: 20,
            bottom: 30,
          ),
          child: Column(
            children: [
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    // Later for "Bestel opnieuw"
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF266970),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Bestel opnieuw', style: TextStyle(fontSize: 18)),
                      SizedBox(width: 10),
                      Icon(Icons.replay, size: 22),
                    ],
                  ),
                ),
              ),
              // The menu widgets
              const SizedBox(height: 27),
              Expanded(
                child: GridView.builder(
                  itemCount: dishes.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 13,
                    mainAxisSpacing: 13,
                    childAspectRatio: 0.58,
                  ),
                  itemBuilder: (context, index) {
                    final dish = dishes[index];
                    return GestureDetector(
                      onTap: () async {
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          barrierColor: Color(0xFFFFDAA1),
                          builder: (context) => Center(
                            child: Lottie.asset(
                              'assets/animations/ramen-noodles.json',
                              width: 280
                            ),
                          ),
                        );
                        await Future.delayed(const Duration(milliseconds: 2800));
                        if (!context.mounted) return;
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DishScreen(dish: dish),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFDAA1),
                          border: Border.all(
                            color: const Color(0xFFB02A29),
                            width: 1.5,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Dish image //
                            AspectRatio(
                              aspectRatio: 1,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: Image.asset(
                                  dish.image,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            // Dish name //
                            const SizedBox(height: 8),
                            Text(
                              dish.name,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF702D26),
                              ),
                            ),
                            // Dish description //
                            const SizedBox(height: 10),
                            Text(
                              dish.description,
                              maxLines: 2,
                              style: const TextStyle(
                                fontSize: 9,
                                color: Color(0xFF6B2D16),
                              ),
                            ),
                            // "Aanpassen" text //
                            const Spacer(),
                            Text(
                              'Aanpassen mogelijk',
                              style: TextStyle(
                                fontSize: 9.5,
                                fontStyle: FontStyle.italic,
                                color: Colors.grey,
                              ),
                            ),
                            // Price //
                            const SizedBox(height: 4),
                            Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                dish.formattedPrice,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFB02A29),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}