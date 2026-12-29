import 'package:flutter/material.dart';

import '../core/localization/l10n.dart';
import '../core/theme/app_colors.dart';
import '../data/models.dart';
import '../features/borrowing/borrow_screen.dart';
import '../features/library/add_book_screen.dart';
import '../features/orders/orders_screen.dart';

enum StandaloneFeature { borrowing, library, orders }

class FeaturePreviewScreen extends StatefulWidget {
  const FeaturePreviewScreen({super.key, required this.feature});

  final StandaloneFeature feature;

  @override
  State<FeaturePreviewScreen> createState() => _FeaturePreviewScreenState();
}

class _FeaturePreviewScreenState extends State<FeaturePreviewScreen> {
  late final List<BookItem> _books = demoBooks();
  late final List<LibraryOrder> _orders = demoOrders(_books);

  String get _title => switch (widget.feature) {
        StandaloneFeature.borrowing => 'Browse books',
        StandaloneFeature.library => 'Library',
        StandaloneFeature.orders => 'Orders',
      };

  void _addBook(BookItem book) => setState(() => _books.insert(0, book));

  void _createOrder(String customer, Map<BookItem, DateTime> selected) {
    final lines = <BorrowLine>[];
    for (final entry in selected.entries) {
      final index = _books.indexWhere((book) => book.id == entry.key.id);
      if (index < 0 || _books[index].quantity < 1) continue;

      final book = _books[index];
      lines.add(BorrowLine(
        bookId: book.id,
        title: book.title,
        returnDate: entry.value,
        price: book.price,
        currency: book.currency,
      ));
      _books[index] = book.copyWith(quantity: book.quantity - 1);
    }

    if (lines.isEmpty) return;
    final id = DateTime.now().millisecondsSinceEpoch % 1000000;
    setState(() => _orders.insert(
          0,
          LibraryOrder(id: id, customer: customer, lines: lines),
        ));
  }

  void _setStatus(LibraryOrder order, OrderStatus status) =>
      setState(() => order.status = status);

  void _setPaid(LibraryOrder order, bool paid) =>
      setState(() => order.isPaid = paid);

  Widget _featureBody() => switch (widget.feature) {
        StandaloneFeature.borrowing => BorrowScreen(
            books: _books,
            onCreateOrder: _createOrder,
          ),
        StandaloneFeature.library => AddBookScreen(
            books: _books,
            onAddBook: _addBook,
          ),
        StandaloneFeature.orders => OrdersScreen(
            orders: _orders,
            onStatusChanged: _setStatus,
            onPaidChanged: _setPaid,
          ),
      };

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: Listenable.merge([language, AppColors.darkMode]),
        builder: (context, _) => Scaffold(
          appBar: AppBar(
            title: T(
              _title,
              style: TextStyle(
                color: AppColors.ink,
                fontWeight: FontWeight.w800,
              ),
            ),
            actions: [
              IconButton(
                tooltip: translate('Switch language'),
                onPressed: () => language.value = language.value == 'en' ? 'ar' : 'en',
                icon: Text(
                  language.value == 'en' ? 'EN' : 'ع',
                  style: TextStyle(
                    color: AppColors.ink,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              IconButton(
                tooltip: translate(AppColors.isDark ? 'Light mode' : 'Dark mode'),
                onPressed: () => AppColors.darkMode.value = !AppColors.isDark,
                icon: Icon(
                  AppColors.isDark ? Icons.light_mode : Icons.dark_mode,
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(width: 8),
            ],
          ),
          body: _featureBody(),
        ),
      );
}
