
import 'package:flutter/material.dart';

const Color primary = Color(0xFFE8622C);
const Color secondaryText = Color(0xFF888888);
const Color cardBg = Color(0xFFF7F7F7);

void main() => runApp(const RKShopApp());

class RKShopApp extends StatelessWidget {
  const RKShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RKSHOP',
      theme: ThemeData(
        useMaterial3: false,
        primaryColor: primary,
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override State<SplashScreen> createState() => _SplashScreenState();
}
class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 900), () {
      if (mounted) Navigator.pushReplacement(context,
        MaterialPageRoute(builder: (_) => const LoginScreen()));
    });
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: primary,
    body: Center(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Container(width: 92, height: 92,
          decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
          alignment: Alignment.center,
          child: const Text('RK', style: TextStyle(color: primary, fontSize: 30, fontWeight: FontWeight.bold))),
        const SizedBox(height: 18),
        const Text('RKSHOP', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        const Text('Shop Smart. Shop Easy.', style: TextStyle(color: Colors.white70, fontSize: 12)),
      ]),
    ),
  );
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Padding(
      padding: const EdgeInsets.fromLTRB(28, 65, 28, 20),
      child: Column(children: [
        const Text('RKSHOP', style: TextStyle(color: primary, fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Login to your account', style: TextStyle(color: secondaryText)),
        const SizedBox(height: 28),
        const TextField(decoration: InputDecoration(labelText: 'Username / Email', border: OutlineInputBorder())),
        const SizedBox(height: 14),
        const TextField(obscureText: true, decoration: InputDecoration(labelText: 'Password', border: OutlineInputBorder())),
        const SizedBox(height: 18),
        SizedBox(width: double.infinity, height: 48, child: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: primary),
          onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeShell())),
          child: const Text('LOG IN', style: TextStyle(fontWeight: FontWeight.bold)),
        )),
        const SizedBox(height: 18),
        const Text('Forgot Password?', style: TextStyle(color: primary, fontSize: 12)),
        const Spacer(),
        TextButton(onPressed: () {}, child: const Text("Don't have an account? Sign Up")),
      ]),
    )),
  );
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});
  @override State<HomeShell> createState() => _HomeShellState();
}
class _HomeShellState extends State<HomeShell> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
    final pages = [const HomeScreen(), const CartScreen(), const ProfileScreen()];
    return Scaffold(
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        selectedItemColor: primary,
        onTap: (i) => setState(() => index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), activeIcon: Icon(Icons.shopping_cart), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

final products = const [
  ['Men’s Running Shoes', '2499', 'Lightweight, breathable running shoes with cushioned sole.'],
  ['Cotton T-Shirt', '799', 'Comfortable cotton T-shirt for everyday wear.'],
  ['Denim Jeans', '1399', 'Classic denim jeans with a comfortable fit.'],
  ['Casual Shoes', '1999', 'Simple everyday footwear for casual use.'],
];

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('RKSHOP', style: TextStyle(fontWeight: FontWeight.bold))),
    body: ListView(padding: const EdgeInsets.all(14), children: [
      const TextField(decoration: InputDecoration(hintText: 'Search products...', filled: true, fillColor: cardBg, border: OutlineInputBorder(borderSide: BorderSide.none))),
      const SizedBox(height: 18),
      Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: ['Men','Women','Kids','Shoes'].map((x) =>
        Column(children: [
          Container(width: 58, height: 58, decoration: BoxDecoration(shape: BoxShape.circle, color: const Color(0xFFFFE9DF), border: Border.all(color: primary)), child: const Icon(Icons.category_outlined, color: primary)),
          const SizedBox(height: 5), Text(x, style: const TextStyle(fontSize: 11))
        ])).toList()),
      const SizedBox(height: 22),
      const Text('Featured Products', style: TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 10),
      GridView.builder(
        shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
        itemCount: products.length, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: .82),
        itemBuilder: (_, i) => InkWell(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetail(index: i))),
          child: Card(color: cardBg, elevation: 0, child: Padding(padding: const EdgeInsets.all(9), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(child: Container(color: const Color(0xFFE3E3E3), alignment: Alignment.center, child: const Icon(Icons.image_outlined, color: Colors.grey, size: 42))),
            const SizedBox(height: 8),
            Text(products[i][0], maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w500)),
            const SizedBox(height: 3),
            Text('Rs. ${products[i][1]}', style: const TextStyle(color: primary, fontWeight: FontWeight.bold)),
          ]))),
        ),
      ),
    ]),
  );
}

class ProductDetail extends StatelessWidget {
  final int index;
  const ProductDetail({super.key, required this.index});
  @override
  Widget build(BuildContext context) {
    final p = products[index];
    return Scaffold(
      appBar: AppBar(title: const Text('Product Details')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Container(height: 250, color: const Color(0xFFE3E3E3), alignment: Alignment.center, child: const Icon(Icons.image_outlined, size: 80, color: Colors.grey)),
        const SizedBox(height: 12),
        Text(p[0], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Text('Rs. ${p[1]}', style: const TextStyle(color: primary, fontSize: 17, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        const Text('Description', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Text(p[2], style: const TextStyle(color: secondaryText)),
        const SizedBox(height: 18),
        const Text('Select Size', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Wrap(spacing: 8, children: ['7','8','9','10'].map((s) => ChoiceChip(label: Text(s), selected: s == '8', selectedColor: primary, onSelected: (_) {})).toList()),
        const SizedBox(height: 20),
        SizedBox(height: 50, child: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: primary),
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen())),
          child: const Text('ADD TO CART', style: TextStyle(fontWeight: FontWeight.bold)),
        )),
      ]),
    );
  }
}

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('My Cart')),
    body: ListView(padding: const EdgeInsets.all(14), children: [
      ...[
        ['Running Shoes','1','2499'],
        ['Cotton T-Shirt','1','799'],
        ['Denim Jeans','1','1399'],
      ].map((x) => Card(color: cardBg, elevation: 0, child: ListTile(
        leading: Container(width: 48, height: 48, color: const Color(0xFFE3E3E3), child: const Icon(Icons.image_outlined, color: Colors.grey)),
        title: Text(x[0]), subtitle: Text('Qty: ${x[1]}'), trailing: Text('Rs. ${x[2]}', style: const TextStyle(color: primary, fontWeight: FontWeight.bold)),
      ))),
      const Divider(height: 28),
      const _SummaryRow('Subtotal', 'Rs. 5,696'),
      const _SummaryRow('Delivery', 'Rs. 50'),
      const _SummaryRow('Total', 'Rs. 5,746', bold: true),
      const SizedBox(height: 25),
      SizedBox(height: 50, child: ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: primary),
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const OrderConfirmation())),
        child: const Text('PROCEED TO CHECKOUT', style: TextStyle(fontWeight: FontWeight.bold)),
      )),
    ]),
  );
}

class _SummaryRow extends StatelessWidget {
  final String a,b; final bool bold;
  const _SummaryRow(this.a,this.b,{this.bold=false});
  @override Widget build(BuildContext context) => Padding(padding: const EdgeInsets.symmetric(vertical: 5), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
    Text(a, style: TextStyle(fontWeight: bold ? FontWeight.bold : FontWeight.normal)),
    Text(b, style: TextStyle(fontWeight: bold ? FontWeight.bold : FontWeight.normal, color: bold ? primary : null)),
  ]));
}

class OrderConfirmation extends StatelessWidget {
  const OrderConfirmation({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Order Confirmed')),
    body: ListView(padding: const EdgeInsets.all(20), children: [
      const SizedBox(height: 15),
      Center(child: Container(width: 120, height: 120, decoration: BoxDecoration(shape: BoxShape.circle, color: const Color(0xFFEAF5E8), border: Border.all(color: Colors.green, width: 2)), child: const Icon(Icons.check, color: Colors.green, size: 60))),
      const SizedBox(height: 18),
      const Center(child: Text('Order Placed Successfully!', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
      const SizedBox(height: 8),
      const Center(child: Text('Order ID: #RK00123456', style: TextStyle(color: secondaryText))),
      const Divider(height: 28),
      const _SummaryRow('Item Total', 'Rs. 5,696'),
      const _SummaryRow('Delivery Charges', 'Rs. 50'),
      const _SummaryRow('Discount', '- Rs. 200'),
      const _SummaryRow('Total Paid', 'Rs. 5,546', bold: true),
      const Divider(height: 28),
      const Text('Delivery Address', style: TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      const Text('Rohit Kumar, House No. 45,\nSector 12, Panipat, Haryana - 132103', style: TextStyle(color: secondaryText)),
      const SizedBox(height: 12),
      const Text('Expected Delivery: 3-5 business days', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
      const SizedBox(height: 14),
      SizedBox(height: 50, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: primary), onPressed: () {}, child: const Text('TRACK ORDER'))),
    ]),
  );
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('My Profile')),
    body: ListView(padding: const EdgeInsets.fromLTRB(22, 25, 22, 10), children: [
      Center(child: Container(width: 120, height: 120, decoration: BoxDecoration(shape: BoxShape.circle, color: const Color(0xFFFFE9DF), border: Border.all(color: primary, width: 2)), alignment: Alignment.center, child: const Text('RK', style: TextStyle(color: primary, fontSize: 30, fontWeight: FontWeight.bold)))),
      const SizedBox(height: 12),
      const Center(child: Text('Rohit Kumar', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
      const SizedBox(height: 4),
      const Center(child: Text('rohit.kumar@gmail.com', style: TextStyle(color: secondaryText))),
      const SizedBox(height: 28),
      ...['My Orders','Shipping Addresses','Payment Methods','Settings','Help & Support','Logout'].map((x) => Card(
        elevation: 0, color: const Color(0xFFFAFAFA), shape: RoundedRectangleBorder(side: const BorderSide(color: Color(0xFFE2E2E2)), borderRadius: BorderRadius.circular(2)),
        child: ListTile(title: Text(x, style: TextStyle(color: x == 'Logout' ? Colors.redAccent : Colors.black87)), trailing: const Icon(Icons.chevron_right, color: secondaryText)),
      )),
    ]),
  );
}
