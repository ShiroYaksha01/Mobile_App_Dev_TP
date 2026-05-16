import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

enum CatalogState { loading, empty, error, data }

class ProductCardScreen extends StatefulWidget {
  const ProductCardScreen({super.key});

  @override
  State<ProductCardScreen> createState() => _ProductCardScreenState();
}

class _ProductCardScreenState extends State<ProductCardScreen> {
  CatalogState _state = CatalogState.data;

  void _setState(CatalogState state) {
    setState(() {
      _state = state;
    });
  }

  Future<void> _handleCheckout(BuildContext context) async {
    // Exercise 4: Return checkout result to previous screen
    final result = await context.push<String>('/checkout');
    if (context.mounted && result != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shop'),
        backgroundColor: Colors.lightBlueAccent,
        actions: [
          PopupMenuButton<CatalogState>(
            onSelected: _setState,
            itemBuilder: (context) => [
              const PopupMenuItem(value: CatalogState.loading, child: Text('Simulate Loading')),
              const PopupMenuItem(value: CatalogState.empty, child: Text('Simulate Empty')),
              const PopupMenuItem(value: CatalogState.error, child: Text('Simulate Error')),
              const PopupMenuItem(value: CatalogState.data, child: Text('Show Products')),
            ],
            icon: const Icon(Icons.filter_list),
          ),
        ],
      ),
      body: _buildBody(),
      floatingActionButton: _state == CatalogState.data
          ? FloatingActionButton.extended(
              onPressed: () => _handleCheckout(context),
              label: const Text('Checkout'),
              icon: const Icon(Icons.shopping_cart_checkout),
            )
          : null,
    );
  }

  Widget _buildBody() {
    // Exercise 5: Add empty/loading/error UI states to catalog
    switch (_state) {
      case CatalogState.loading:
        return const Center(child: CircularProgressIndicator());
      case CatalogState.empty:
        return const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.shopping_basket_outlined, size: 64, color: Colors.grey),
              SizedBox(height: 16),
              Text('Your cart is empty', style: TextStyle(fontSize: 18, color: Colors.grey)),
            ],
          ),
        );
      case CatalogState.error:
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              const Text('Failed to load products', style: TextStyle(fontSize: 18)),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => _setState(CatalogState.data),
                child: const Text('Retry'),
              ),
            ],
          ),
        );
      case CatalogState.data:
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ProductCard(
              id: '1',
              name: 'Wireless Speaker',
              subtitle: 'Bluetooth 5.0',
              price: 49.99,
            ),
            const SizedBox(height: 16),
            ProductCard(
              id: '2',
              name: 'Headphones Pro',
              subtitle: 'Noise Cancelling',
              price: 89.99,
            ),
          ],
        );
    }
  }
}

class ProductCard extends StatelessWidget {
  final String id;
  final String name;
  final String subtitle;
  final double price;

  const ProductCard({
    super.key,
    required this.id,
    required this.name,
    required this.subtitle,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push('/home/item/$id'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 140,
              color: name.contains('Speaker') ? Colors.lime : Colors.white10,
              alignment: Alignment.center,
              child: Icon(
                name.contains('Speaker') ? Icons.speaker : Icons.headphones,
                size: 80,
                color: Colors.blueGrey,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          subtitle,
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '\$${price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add_shopping_cart, size: 18),
                label: const Text('Add to Cart'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 44),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
