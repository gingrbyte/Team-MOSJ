import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Yume Ramen App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.mochiyPopOneTextTheme(),
      ),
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
            onPressed: () {}, icon: Image.asset(
            'assets/shopping-cart.png',
            width: 25,
            height: 25,
          ),
        ),
      ],
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/Background-v2.png'),
            fit: BoxFit.cover)
        ),
      )
    );
  }
}