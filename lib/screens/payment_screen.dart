import 'package:flutter/material.dart';

class PaymentScreen extends StatelessWidget {

  final int total;

  const PaymentScreen({super.key, required this.total});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Payment")
      ),

      body: Padding(

        padding: EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Text(
              "Total Payment",
              style: TextStyle(fontSize: 18),
            ),

            Text(
              "Rp $total",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold
              ),
            ),

            SizedBox(height: 30),

            ElevatedButton.icon(
              icon: Icon(Icons.money),
              label: Text("Cash"),
              onPressed: () {},
            ),

            ElevatedButton.icon(
              icon: Icon(Icons.qr_code),
              label: Text("QRIS"),
              onPressed: () {},
            ),

            ElevatedButton.icon(
              icon: Icon(Icons.account_balance_wallet),
              label: Text("E-Wallet"),
              onPressed: () {},
            ),

          ],
        ),
      ),
    );
  }
}