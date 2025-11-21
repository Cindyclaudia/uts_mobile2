// lib/pages/cart_home_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/cart_cubit.dart';
import 'cart_grid_page.dart';
import 'cart_summary_page.dart';

class CartHomePage extends StatelessWidget {
  const CartHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final total = context.watch<CartCubit>().getTotalItems();
    return Scaffold(
      appBar: AppBar(title: const Text("Toko Boneka")),
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          ElevatedButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const CartGridPage()));
            },
            child: const Text("Lihat Produk"),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const CartSummaryPage()));
            },
            child: const Text("Ringkasan Keranjang"),
          ),
          const SizedBox(height: 20),
          Text("Total item di keranjang: $total"),
        ]),
      ),
    );
  }
}
