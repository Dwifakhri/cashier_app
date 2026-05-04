// import 'package:flutter/material.dart';

// import '../../../data/app_database.dart';
// import '../../../models/product.dart';
// import '../../../models/transaction.dart';
// import '../../../models/transaction_item.dart';

// class NewSalePage extends StatefulWidget {
//   const NewSalePage({super.key});

//   @override
//   State<NewSalePage> createState() => _NewSalePageState();
// }

// class _NewSalePageState extends State<NewSalePage> {
//   final _searchController = TextEditingController();
//   List<Product> _products = [];
//   final Map<Product, int> _cart = {};
//   bool _loading = true;

//   @override
//   void initState() {
//     super.initState();
//     _loadProducts();
//   }

//   Future<void> _loadProducts() async {
//     setState(() {
//       _loading = true;
//     });
//     final all = await AppDatabase.instance.getAllProducts();
//     final query = _searchController.text.trim().toLowerCase();
//     setState(() {
//       _products = query.isEmpty
//           ? all
//           : all
//               .where(
//                 (p) => p.name.toLowerCase().contains(query),
//               )
//               .toList();
//       _loading = false;
//     });
//   }

//   void _addToCart(Product product) {
//     setState(() {
//       final current = _cart[product] ?? 0;
//       if (current < product.stock) {
//         _cart[product] = current + 1;
//       }
//     });
//   }

//   void _changeQuantity(Product product, int delta) {
//     setState(() {
//       final current = _cart[product] ?? 0;
//       final next = current + delta;
//       if (next <= 0) {
//         _cart.remove(product);
//       } else if (next <= product.stock) {
//         _cart[product] = next;
//       }
//     });
//   }

//   double get _totalPrice {
//     double total = 0;
//     _cart.forEach((product, qty) {
//       total += product.sellPrice * qty;
//     });
//     return total;
//   }

//   double get _totalProfit {
//     double total = 0;
//     _cart.forEach((product, qty) {
//       total += (product.sellPrice - product.buyPrice) * qty;
//     });
//     return total;
//   }

//   Future<void> _checkout() async {
//     if (_cart.isEmpty) return;

//     final confirm = await showDialog<bool>(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: const Text('Confirm checkout'),
//           content: Text(
//             'Total: ${_totalPrice.toStringAsFixed(2)}\n'
//             'Profit: ${_totalProfit.toStringAsFixed(2)}',
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context, false),
//               child: const Text('Cancel'),
//             ),
//             ElevatedButton(
//               onPressed: () => Navigator.pop(context, true),
//               child: const Text('Confirm'),
//             ),
//           ],
//         );
//       },
//     );

//     if (confirm != true) return;

//     final tx = PosTransaction(
//       totalPrice: _totalPrice,
//       totalProfit: _totalProfit,
//       createdAt: DateTime.now(),
//     );
//     final items = _cart.entries
//         .map(
//           (e) => TransactionItem(
//             transactionId: 0, // will be replaced in DB helper
//             productId: e.key.id!,
//             quantity: e.value,
//             sellPrice: e.key.sellPrice,
//             buyPrice: e.key.buyPrice,
//           ),
//         )
//         .toList();

//     await AppDatabase.instance.createTransaction(
//       transaction: tx,
//       items: items,
//     );

//     setState(() {
//       _cart.clear();
//     });

//     if (mounted) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Transaction saved')),
//       );
//     }

//     await _loadProducts();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('New Sale'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             Text(
//               'New Sale',
//               style: Theme.of(context).textTheme.headlineSmall,
//             ),
//             const SizedBox(height: 16),
//             TextField(
//               controller: _searchController,
//               decoration: const InputDecoration(
//                 labelText: 'Search product',
//                 prefixIcon: Icon(Icons.search),
//                 border: OutlineInputBorder(),
//               ),
//               onChanged: (_) => _loadProducts(),
//             ),
//             const SizedBox(height: 16),
//             Expanded(
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: _loading
//                         ? const Center(child: CircularProgressIndicator())
//                         : _products.isEmpty
//                             ? const Center(child: Text('No products'))
//                             : ListView.builder(
//                                 itemCount: _products.length,
//                                 itemBuilder: (context, index) {
//                                   final product = _products[index];
//                                   return ListTile(
//                                     title: Text(product.name),
//                                     subtitle: Text(
//                                       'Stock: ${product.stock} • Price: ${product.sellPrice.toStringAsFixed(2)}',
//                                     ),
//                                     trailing: IconButton(
//                                       icon: const Icon(Icons.add_shopping_cart),
//                                       onPressed: () => _addToCart(product),
//                                     ),
//                                   );
//                                 },
//                               ),
//                   ),
//                   const SizedBox(width: 16),
//                   Expanded(
//                     child: Container(
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(12),
//                         border: Border.all(color: Colors.grey),
//                       ),
//                       child: _cart.isEmpty
//                           ? const Center(
//                               child: Text('Cart is empty'),
//                             )
//                           : ListView(
//                               children: _cart.entries.map((entry) {
//                                 final product = entry.key;
//                                 final qty = entry.value;
//                                 return ListTile(
//                                   title: Text(product.name),
//                                   subtitle: Text(
//                                     '${qty} × ${product.sellPrice.toStringAsFixed(2)} = ${(product.sellPrice * qty).toStringAsFixed(2)}',
//                                   ),
//                                   trailing: Row(
//                                     mainAxisSize: MainAxisSize.min,
//                                     children: [
//                                       IconButton(
//                                         icon: const Icon(Icons.remove),
//                                         onPressed: () =>
//                                             _changeQuantity(product, -1),
//                                       ),
//                                       Text('$qty'),
//                                       IconButton(
//                                         icon: const Icon(Icons.add),
//                                         onPressed: () =>
//                                             _changeQuantity(product, 1),
//                                       ),
//                                     ],
//                                   ),
//                                 );
//                               }).toList(),
//                             ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 16),
//             Row(
//               children: [
//                 Expanded(
//                   child: Text(
//                     'Total: ${_totalPrice.toStringAsFixed(2)}',
//                     style: Theme.of(context).textTheme.titleLarge,
//                   ),
//                 ),
//                 ElevatedButton.icon(
//                   onPressed: _cart.isEmpty ? null : _checkout,
//                   icon: const Icon(Icons.check),
//                   label: const Text('Checkout'),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

