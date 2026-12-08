// onyi. is working on this
import 'package:material_ui/material_ui.dart';

 
class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFDAA1),
        foregroundColor: const Color(0xFFB02A29),
        titleSpacing: 0,
        title: const Text('Bestelen', style: TextStyle(fontSize: 16c)),
        // backText: const Text('menu', style: TextStyle(fontSize: 12)),
      ),
      // body: const Center(
      //   child: Text('Payment Screen'),
      // ),
    );
  }
}
