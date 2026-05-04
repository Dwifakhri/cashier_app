import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../models/product.dart';
import '../controller/product_controller.dart';
import '../../category/controller/category_controller.dart';

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  Future<void> _showProductForm(
    BuildContext context, {
    Product? existing,
    int? index,
  }) async {
    final controller = context.read<ProductController>();
    final categoryController = context.read<CategoryController>();

    final nameController = TextEditingController(text: existing?.name ?? '');
    final buyController =
        TextEditingController(text: existing?.buyPrice.toString() ?? '');
    final sellController =
        TextEditingController(text: existing?.sellPrice.toString() ?? '');
    final stockController =
        TextEditingController(text: existing?.stock.toString() ?? '');

    int? selectedCategoryKey = existing?.categoryId;

    final result = await showDialog<bool>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            final categoryEntries =
                categoryController.categoriesMap.entries.toList();

            return AlertDialog(
              title:
                  Text(existing == null ? 'Add Product' : 'Edit Product'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameController,
                      decoration:
                          const InputDecoration(labelText: 'Name'),
                    ),
                    TextField(
                      controller: buyController,
                      decoration:
                          const InputDecoration(labelText: 'Buy'),
                    ),
                    TextField(
                      controller: sellController,
                      decoration:
                          const InputDecoration(labelText: 'Sell'),
                    ),
                    TextField(
                      controller: stockController,
                      decoration:
                          const InputDecoration(labelText: 'Stock'),
                    ),

                    const SizedBox(height: 12),

                    DropdownButtonFormField<int>(
                      value: selectedCategoryKey,
                      items: [
                        ...categoryEntries.map((entry) {
                          return DropdownMenuItem(
                            value: entry.key,
                            child: Text(entry.value.name),
                          );
                        }),

                        const DropdownMenuItem(
                          value: -1,
                          child: Row(
                            children: [
                              Icon(Icons.add, size: 18),
                              SizedBox(width: 8),
                              Text('Add Category'),
                            ],
                          ),
                        ),
                      ],
                      onChanged: (value) async {
                        if (value == -1) {
                          final newKey = await _showCategoryDialog(context);
                          if (newKey != null) {
                            setState(() {
                              selectedCategoryKey = newKey;
                            });
                          }
                        } else {
                          setState(() {
                            selectedCategoryKey = value;
                          });
                        }
                      },
                      decoration: const InputDecoration(labelText: 'Category'),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );

    if (result == true) {
      final product = Product(
        id: existing?.id,
        name: nameController.text,
        imagePath: existing?.imagePath,
        buyPrice: double.tryParse(buyController.text) ?? 0,
        sellPrice: double.tryParse(sellController.text) ?? 0,
        stock: int.tryParse(stockController.text) ?? 0,
        createdAt: existing?.createdAt ?? DateTime.now(),
        categoryId: selectedCategoryKey,
      );

      if (existing == null) {
        controller.add(product);
      } else if (index != null) {
        controller.update(index, product);
      }
    }
  }
Future<int?> _showCategoryDialog(BuildContext context) async {
  final controller = context.read<CategoryController>();
  final nameController = TextEditingController();

  final result = await showDialog<bool>(
    context: context,
    builder: (_) => AlertDialog(
      title: const Text('Add Category'),
      content: TextField(
        controller: nameController,
        decoration: const InputDecoration(labelText: 'Category Name'),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text('Save'),
        ),
      ],
    ),
  );

  if (result == true) {
    final name = nameController.text.trim();
    if (name.isEmpty) return null;

    final key = controller.add(name);
    return key;
  }

  return null;
}
  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ProductController>();
    final categoryController = context.watch<CategoryController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showProductForm(context),
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: 'Search',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: controller.setSearch,
            ),
            const SizedBox(height: 16),
            Expanded(
              child: controller.products.isEmpty
                  ? const Center(child: Text('No products'))
                  : ListView.builder(
                      itemCount: controller.products.length,
                      itemBuilder: (context, index) {
                        final product = controller.products[index];

                        final category = product.categoryId != null
                            ? categoryController.getByKey(product.categoryId!)
                            : null;

                        return ListTile(
                          title: Text(product.name),
                          subtitle: Text(
                            'Stock: ${product.stock} • ${category?.name ?? '-'}',
                          ),
                          trailing: PopupMenuButton<String>(
                            onSelected: (value) {
                              if (value == 'edit') {
                                _showProductForm(
                                  context,
                                  existing: product,
                                  index: index,
                                );
                              } else {
                                controller.delete(index);
                              }
                            },
                            itemBuilder: (_) => const [
                              PopupMenuItem(
                                  value: 'edit', child: Text('Edit')),
                              PopupMenuItem(
                                  value: 'delete', child: Text('Delete')),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}