// lib/pages/cart_summary_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/cart_cubit.dart';

class CartSummaryPage extends StatelessWidget {
  const CartSummaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ringkasan Keranjang")),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<CartCubit, List<CartItem>>(
              builder: (context, cart) {
                if (cart.isEmpty) {
                  return const Center(child: Text("Keranjang kosong"));
                }
                return ListView.separated(
                  padding: const EdgeInsets.all(8),
                  itemCount: cart.length,
                  separatorBuilder: (_, __) => const Divider(),
                  itemBuilder: (_, idx) {
                    final item = cart[idx];
                    return ListTile(
                      leading: SizedBox(
                        width: 64,
                        height: 64,
                        child: Image.network(
                          item.product.image,
                          fit: BoxFit.cover,
                          errorBuilder: (c, e, s) => const Icon(Icons.broken_image),
                        ),
                      ),
                      title: Text(item.product.name),
                      subtitle: Text("Rp ${item.product.price}"),
                      trailing: SizedBox(
                        width: 140,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove),
                              onPressed: () {
                                context.read<CartCubit>().updateQuantity(item.product, item.qty - 1);
                              },
                            ),
                            Text('${item.qty}'),
                            IconButton(
                              icon: const Icon(Icons.add),
                              onPressed: () {
                                context.read<CartCubit>().updateQuantity(item.product, item.qty + 1);
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () {
                                context.read<CartCubit>().removeFromCart(item.product);
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.grey.shade100, boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, -2))
            ]),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text("Total Item: ${context.watch<CartCubit>().getTotalItems()}"),
                const SizedBox(height: 8),
                Text("Total Harga: Rp ${context.watch<CartCubit>().getTotalPrice()}",
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    if (context.read<CartCubit>().getTotalItems() == 0) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Keranjang kosong")));
                      return;
                    }
                    context.read<CartCubit>().clearCart();
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Checkout berhasil")));
                    Navigator.pop(context);
                  },
                  child: const Text("Checkout"),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
