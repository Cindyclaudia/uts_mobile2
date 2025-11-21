// lib/pages/cart_grid_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/product_model.dart';
import '../widgets/product_card.dart';
import 'cart_summary_page.dart';
import '../blocs/cart_cubit.dart';

class CartGridPage extends StatelessWidget {
  const CartGridPage({super.key});

  @override
  Widget build(BuildContext context) {
    final products = <ProductModel>[
      ProductModel(
        id: 1,
        name: 'Teddy Bear Pink (Pixabay)',
        image:
            'https://cdn.pixabay.com/photo/2023/02/08/22/41/teddy-bear-7777659_1280.jpg',
        price: 180000,
        description: 'Boneka teddy bear lucu dari Pixabay.',
      ),
      ProductModel(
        id: 2,
        name: 'Boneka Putih dari Istana Boneka',
        image:
            'https://i.pinimg.com/564x/7a/43/75/7a43759f85adf4bd6f8e90af126a7e0f.jpg',
        price: 150000,
        description: 'Boneka putih manis dari situs istana-boneka.com.',
      ),
      ProductModel(
        id: 3,
        name: 'Boneka 1 – Sushiesu Style 1',
        image:
            'https://down-id.img.susercontent.com/file/id-11134207-7r990-lniw4yugx5s6f9',
        price: 200000,
        description: 'Boneka cantik dari link Sushiesu style 1.',
      ),
      ProductModel(
        id: 4,
        name: 'Boneka 2 – Sushiesu Style 2',
        image:
            'https://down-id.img.susercontent.com/file/id-11134207-7r98z-llows53v4lnl34',
        price: 210000,
        description: 'Boneka dari link Sushiesu style 2.',
      ),
      ProductModel(
        id: 5,
        name: 'Boneka 3 – Sushiesu Style 3',
        image:
            'https://down-id.img.susercontent.com/file/id-11134207-7ras8-m1wckeku3gene9',
        price: 220000,
        description: 'Boneka dari link Sushiesu style 3.',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Toko Boneka Claudia"),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CartSummaryPage()),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: GridView.builder(
          itemCount: products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.7,
          ),
          itemBuilder: (_, i) => ProductCard(product: products[i]),
        ),
      ),
    );
  }
}
