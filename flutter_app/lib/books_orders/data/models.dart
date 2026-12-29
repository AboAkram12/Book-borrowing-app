import 'package:flutter/material.dart';

class BookItem {
  const BookItem({
    required this.id,
    required this.title,
    required this.author,
    required this.category,
    required this.quantity,
    required this.price,
    required this.currency,
    required this.description,
    required this.color,
  });

  final String id;
  final String title;
  final String author;
  final String category;
  final int quantity;
  final double price;
  final String currency;
  final String description;
  final Color color;

  BookItem copyWith({int? quantity}) => BookItem(
        id: id,
        title: title,
        author: author,
        category: category,
        quantity: quantity ?? this.quantity,
        price: price,
        currency: currency,
        description: description,
        color: color,
      );
}

class BorrowLine {
  const BorrowLine({
    required this.bookId,
    required this.title,
    required this.returnDate,
    required this.price,
    required this.currency,
  });

  final String bookId;
  final String title;
  final DateTime returnDate;
  final double price;
  final String currency;
}

enum OrderStatus { preparing, sent, received }

class LibraryOrder {
  LibraryOrder({
    required this.id,
    required this.customer,
    required this.lines,
    this.status = OrderStatus.preparing,
    this.isPaid = false,
  });

  final int id;
  final String customer;
  final List<BorrowLine> lines;
  OrderStatus status;
  bool isPaid;
  int get itemCount => lines.length;
}

List<BookItem> demoBooks() => [
      const BookItem(id: 'b1', title: 'The Alchemist', author: 'Paulo Coelho', category: 'Fiction', quantity: 4, price: 3.50, currency: 'USD', description: 'A journey of discovery, dreams and finding your own path.', color: Color(0xFF6E52D9)),
      const BookItem(id: 'b2', title: 'Clean Code', author: 'Robert C. Martin', category: 'Programming', quantity: 3, price: 25000, currency: 'SYP', description: 'A practical guide to writing code that is clear and easy to maintain.', color: Color(0xFF42328F)),
      const BookItem(id: 'b3', title: 'Sapiens', author: 'Yuval Noah Harari', category: 'History', quantity: 2, price: 20000, currency: 'SYP', description: 'A fascinating story of how humankind came to shape the world.', color: Color(0xFFB04FD0)),
      const BookItem(id: 'b4', title: '1984', author: 'George Orwell', category: 'Fiction', quantity: 0, price: 2.50, currency: 'USD', description: 'A timeless novel about freedom, truth and power.', color: Color(0xFF30245F)),
      const BookItem(id: 'b5', title: 'Atomic Habits', author: 'James Clear', category: 'Science', quantity: 5, price: 4.50, currency: 'USD', description: 'Small changes, remarkable results: a guide to lasting habits.', color: Color(0xFF9B45E6)),
      const BookItem(id: 'b6', title: 'Cosmos', author: 'Carl Sagan', category: 'Science', quantity: 2, price: 18000, currency: 'SYP', description: 'An accessible and inspiring exploration of the universe.', color: Color(0xFF4F2FD1)),
    ];

List<LibraryOrder> demoOrders(List<BookItem> books) {
  final now = DateUtils.dateOnly(DateTime.now());
  final byId = {for (final book in books) book.id: book};
  BorrowLine line(String id, int days) {
    final book = byId[id]!;
    return BorrowLine(bookId: id, title: book.title, returnDate: now.add(Duration(days: days)), price: book.price, currency: book.currency);
  }

  return [
    LibraryOrder(id: 1042, customer: 'Sara Ahmad', lines: [line('b2', 9), line('b3', 14)]),
    LibraryOrder(id: 1041, customer: 'Omar Khalil', lines: [line('b5', 6)], isPaid: true),
    LibraryOrder(id: 1040, customer: 'Lina Saleh', lines: [line('b6', 12)], status: OrderStatus.sent, isPaid: true),
  ];
}
