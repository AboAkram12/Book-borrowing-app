import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'features/library/add_book_screen.dart';
import 'core/theme/app_colors.dart';
import 'features/borrowing/borrow_screen.dart';
import 'core/localization/l10n.dart';
import 'data/models.dart';
import 'features/orders/orders_screen.dart';

void main() => runApp(const ShelfApp());

class ShelfApp extends StatelessWidget {
  const ShelfApp({super.key, this.home});

  final Widget? home;

  ThemeData _theme(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    final surface = dark ? const Color(0xFF211D2D) : Colors.white;
    final canvas = dark ? const Color(0xFF15131D) : const Color(0xFFF8F7FC);
    final border = dark ? const Color(0xFF40394F) : const Color(0xFFE8E4F1);
    final lilac = dark ? const Color(0xFF342B4A) : const Color(0xFFF0EBFF);
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: canvas,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.purple,
        primary: AppColors.purple,
        surface: surface,
        brightness: brightness,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: surface,
        surfaceTintColor: surface,
        elevation: 0,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        indicatorColor: lilac,
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: surface,
        indicatorColor: lilac,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: canvas,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: AppColors.purple, width: 1.5),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: Listenable.merge([language, AppColors.darkMode]),
        builder: (context, _) {
          final lang = language.value;
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Shelf Library',
            theme: _theme(Brightness.light),
            darkTheme: _theme(Brightness.dark),
            themeMode: AppColors.isDark ? ThemeMode.dark : ThemeMode.light,
            locale: Locale(lang),
            supportedLocales: const [Locale('en'), Locale('ar')],
            localizationsDelegates: GlobalMaterialLocalizations.delegates,
            builder: (context, child) => Directionality(
              textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
              child: child ?? const SizedBox.shrink(),
            ),
            home: home ?? const HomeScreen(),
          );
        },
      );
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tab = 0;
  late final List<BookItem> _books = demoBooks();
  late final List<LibraryOrder> _orders = demoOrders(_books);

  void _addBook(BookItem book) => setState(() => _books.insert(0, book));

  void _createOrder(String customer, Map<BookItem, DateTime> selected) {
    final lines = <BorrowLine>[];
    for (final entry in selected.entries) {
      final bookIndex = _books.indexWhere((book) => book.id == entry.key.id);
      if (bookIndex < 0 || _books[bookIndex].quantity < 1) continue;
      final book = _books[bookIndex];
      lines.add(BorrowLine(
        bookId: book.id,
        title: book.title,
        returnDate: entry.value,
        price: book.price,
        currency: book.currency,
      ));
      _books[bookIndex] = book.copyWith(quantity: book.quantity - 1);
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

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: Listenable.merge([language, AppColors.darkMode]),
        builder: (context, _) => _buildScaffold(context),
      );

  Widget _buildScaffold(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 800;
    final pages = [
      BorrowScreen(books: _books, onCreateOrder: _createOrder),
      AddBookScreen(books: _books, onAddBook: _addBook),
      OrdersScreen(
        orders: _orders,
        onStatusChanged: _setStatus,
        onPaidChanged: _setPaid,
      ),
    ];
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 72,
        titleSpacing: 22,
        title: Row(mainAxisSize: MainAxisSize.min, children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              gradient: AppColors.buttonGradient,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(Icons.auto_stories_rounded,
                color: Colors.white, size: 22),
          ),
          const SizedBox(width: 11),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              T('Shelf',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 18,
                    color: AppColors.ink,
                  )),
              T('Your neighborhood library',
                  style: TextStyle(fontSize: 11, color: AppColors.muted)),
            ],
          ),
        ]),
        actions: [
          if (wide) ...[
            OutlinedButton.icon(
              onPressed: _toggleLanguage,
              icon: Icon(Icons.language, size: 18),
              label: T(language.value == 'en' ? 'English' : 'العربية',
                  style: TextStyle(fontWeight: FontWeight.w700)),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.ink,
                side: BorderSide(color: AppColors.border),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(width: 8),
            OutlinedButton.icon(
              onPressed: _toggleTheme,
              icon: Icon(AppColors.isDark ? Icons.light_mode : Icons.dark_mode,
                  size: 18),
              label: T(AppColors.isDark ? 'Light mode' : 'Dark mode',
                  style: TextStyle(fontWeight: FontWeight.w700)),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.ink,
                side: BorderSide(color: AppColors.border),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(width: 18),
          ] else ...[
            IconButton(
              tooltip: translate('Switch language'),
              onPressed: _toggleLanguage,
              icon: Text(language.value == 'en' ? 'EN' : 'ع',
                  style: TextStyle(
                      color: AppColors.ink, fontWeight: FontWeight.w700)),
            ),
            IconButton(
              tooltip: translate(
                  AppColors.isDark ? 'Light mode' : 'Dark mode'),
              onPressed: _toggleTheme,
              icon: Icon(AppColors.isDark ? Icons.light_mode : Icons.dark_mode,
                  color: AppColors.ink),
            ),
            const SizedBox(width: 6),
          ],
        ],
      ),
      body: Row(children: [
        if (wide)
          NavigationRail(
            selectedIndex: _tab,
            onDestinationSelected: (value) => setState(() => _tab = value),
            labelType: NavigationRailLabelType.all,
            backgroundColor: AppColors.surface,
            indicatorColor: AppColors.lilac,
            destinations: _destinations(),
          ),
        Expanded(child: IndexedStack(index: _tab, children: pages)),
      ]),
      bottomNavigationBar: wide
          ? null
          : NavigationBar(
              selectedIndex: _tab,
              onDestinationSelected: (value) => setState(() => _tab = value),
              destinations: [
                NavigationDestination(
                    icon: Icon(Icons.auto_stories_outlined),
                    selectedIcon: Icon(Icons.auto_stories),
                    label: 'Browse'.tr),
                NavigationDestination(
                    icon: Icon(Icons.add_box_outlined),
                    selectedIcon: Icon(Icons.add_box),
                    label: 'Library'.tr),
                NavigationDestination(
                    icon: Icon(Icons.receipt_long_outlined),
                    selectedIcon: Icon(Icons.receipt_long),
                    label: 'Orders'.tr),
              ],
            ),
    );
  }

  void _toggleLanguage() =>
      language.value = language.value == 'en' ? 'ar' : 'en';

  void _toggleTheme() => AppColors.darkMode.value = !AppColors.isDark;

  List<NavigationRailDestination> _destinations() => [
        NavigationRailDestination(
            icon: Icon(Icons.auto_stories_outlined),
            selectedIcon: Icon(Icons.auto_stories),
            label: T('Browse')),
        NavigationRailDestination(
            icon: Icon(Icons.add_box_outlined),
            selectedIcon: Icon(Icons.add_box),
            label: T('Library')),
        NavigationRailDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long),
            label: T('Orders')),
      ];
}
