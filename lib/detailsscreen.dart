import 'package:flutter/material.dart';
import 'models/book.dart';
import 'services/basket_manager.dart';

// Global quantity tracker
class StockManager {
  static final Map<String, int> _stock = {};

  static int getStock(String bookName) {
    return _stock.putIfAbsent(bookName, () => 10);
  }

  static bool decrementStock(String bookName) {
    final currentStock = getStock(bookName);
    if (currentStock > 0) {
      _stock[bookName] = currentStock - 1;
      return true;
    }
    return false;
  }
}

class DetailScreen extends StatefulWidget {
  final Book book;

  const DetailScreen({super.key, required this.book});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int stockLeft;
  final BasketManager _basketManager = BasketManager();
  bool _isBasketLoaded = false;

  @override
  void initState() {
    super.initState();
    stockLeft = StockManager.getStock(widget.book.name);
    _basketManager.addListener(_onBasketChanged);
    _loadBasket();
  }

  Future<void> _loadBasket() async {
    await _basketManager.ensureLoaded();
    if (mounted) {
      setState(() {
        _isBasketLoaded = true;
      });
    }
  }

  @override
  void dispose() {
    _basketManager.removeListener(_onBasketChanged);
    super.dispose();
  }

  void _onBasketChanged() {
    setState(() {});
  }

  Future<void> _handleAddToBasket() async {
    await _basketManager.addToBasket(widget.book);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${widget.book.name} added to basket!'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
          action: SnackBarAction(
            label: 'VIEW',
            textColor: Colors.white,
            onPressed: () {
              Navigator.pushNamed(context, '/basket');
            },
          ),
        ),
      );
    }
  }

  Future<void> _handleRemoveFromBasket() async {
    await _basketManager.removeFromBasket(widget.book);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${widget.book.name} removed from basket'),
          backgroundColor: Colors.orange,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  void _handlePurchase() {
    if (StockManager.decrementStock(widget.book.name)) {
      setState(() {
        stockLeft = StockManager.getStock(widget.book.name);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Successfully purchased ${widget.book.name}!'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
          action: SnackBarAction(
            label: 'OK',
            textColor: Colors.white,
            onPressed: () {},
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Out of stock!'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(widget.book.name), elevation: 0),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Book Image Hero
            Hero(
              tag: widget.book.name,
              child: Container(
                height: 400,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Image.asset(
                  widget.book.imageAsset,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Center(
                      child: Icon(
                        Icons.book,
                        size: 120,
                        color: Colors.grey[400],
                      ),
                    );
                  },
                ),
              ),
            ),
            // Book Details
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    widget.book.name,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Price and Stock Info
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '\$${widget.book.price.toStringAsFixed(2)}',
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: colorScheme.onPrimaryContainer,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: stockLeft > 0
                              ? Colors.green.withValues(alpha: 0.1)
                              : Colors.red.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: stockLeft > 0 ? Colors.green : Colors.red,
                            width: 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              stockLeft > 0
                                  ? Icons.inventory_2
                                  : Icons.remove_shopping_cart,
                              size: 16,
                              color: stockLeft > 0 ? Colors.green : Colors.red,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              stockLeft > 0
                                  ? '$stockLeft in stock'
                                  : 'Out of stock',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: stockLeft > 0
                                    ? Colors.green
                                    : Colors.red,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  // Description Section
                  Text(
                    'Description',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    widget.book.description,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      height: 1.6,
                      color: Colors.grey[700],
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Action Buttons
                  Row(
                    children: [
                      // Add/Remove from Basket Button
                      Expanded(
                        flex: 2,
                        child: SizedBox(
                          height: 56,
                          child: _basketManager.isInBasket(widget.book)
                              ? OutlinedButton.icon(
                                  onPressed: _handleRemoveFromBasket,
                                  icon: const Icon(Icons.remove_shopping_cart),
                                  label: const Text(
                                    'Remove from Basket',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: Colors.orange,
                                    side: const BorderSide(
                                      color: Colors.orange,
                                      width: 2,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                )
                              : ElevatedButton.icon(
                                  onPressed: _handleAddToBasket,
                                  icon: const Icon(Icons.add_shopping_cart),
                                  label: const Text(
                                    'Add to Basket',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: colorScheme.secondary,
                                    foregroundColor: colorScheme.onSecondary,
                                    elevation: 4,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Purchase Button
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton.icon(
                      onPressed: stockLeft > 0 ? _handlePurchase : null,
                      icon: const Icon(Icons.shopping_cart),
                      label: Text(
                        stockLeft > 0 ? 'Purchase Now' : 'Out of Stock',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colorScheme.primary,
                        foregroundColor: colorScheme.onPrimary,
                        disabledBackgroundColor: Colors.grey[300],
                        disabledForegroundColor: Colors.grey[600],
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
