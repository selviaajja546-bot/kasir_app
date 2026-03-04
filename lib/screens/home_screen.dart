import 'package:flutter/material.dart';
import '../data/product_data.dart';
import '../widgets/product_card.dart';
import 'payment_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  int total = 0;

  // menyimpan produk yang dipilih
  Map<String, int> cart = {};

  // fungsi tambah produk ke keranjang
  void addToCart(String name, int price) {

    setState(() {

      total += price;

      if (cart.containsKey(name)) {
        cart[name] = cart[name]! + 1;
      } else {
        cart[name] = 1;
      }

    });

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Kasir Coffee Shop"),
        centerTitle: true,
      ),

      body: Column(

        children: [

          // ===== LIST PESANAN =====

          if (cart.isNotEmpty)

            Container(

              width: double.infinity,
              padding: const EdgeInsets.all(12),

              child: Column(

                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  const Text(
                    "Pesanan:",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold
                    ),
                  ),

                  const SizedBox(height: 5),

                  ...cart.entries.map((item){

                    return Text(
                      "${item.key}  x${item.value}",
                      style: const TextStyle(fontSize: 14),
                    );

                  }).toList(),

                ],
              ),
            ),

          // ===== GRID PRODUK =====

          Expanded(

            child: GridView.builder(

              padding: const EdgeInsets.all(10),

              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(

                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,

              ),

              itemCount: products.length,

              itemBuilder: (context, index) {

                final product = products[index];

                return ProductCard(

                  product: product,

                  onTap: (){
                    addToCart(product.name, product.price);
                  },

                );

              },

            ),
          ),

          // ===== TOTAL + CHECKOUT =====

          Container(

            padding: const EdgeInsets.all(16),

            decoration: const BoxDecoration(
              color: Colors.green,
            ),

            child: Row(

              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [

                Text(
                  "Total: Rp $total",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold
                  ),
                ),

                ElevatedButton(

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.green,
                  ),

                  onPressed: () {

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PaymentScreen(total: total),
                      ),
                    );

                  },

                  child: const Text("Checkout"),

                )

              ],
            ),
          )

        ],
      ),
    );
  }
}