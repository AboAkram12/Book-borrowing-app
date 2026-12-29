import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/localization/l10n.dart';
import '../../data/models.dart';

class BorrowScreen extends StatefulWidget {
  const BorrowScreen({super.key, required this.books, required this.onCreateOrder});

  final List<BookItem> books;
  final void Function(String customer, Map<BookItem, DateTime> selected) onCreateOrder;

  @override
  State<BorrowScreen> createState() => _BorrowScreenState();
}

class _BorrowScreenState extends State<BorrowScreen> {
  final _search = TextEditingController();
  final _customer = TextEditingController();
  final _selected = <String, DateTime>{};
  String _category = 'All';
  String? _hoveredBookId;
  final _categories = const ['All', 'Fiction', 'Science', 'History', 'Programming'];

  @override
  void dispose() {
    _search.dispose();
    _customer.dispose();
    super.dispose();
  }

  DateTime get _today => DateUtils.dateOnly(DateTime.now());

  List<BookItem> get _visibleBooks {
    final q = _search.text.trim().toLowerCase();
    return widget.books.where((book) {
      final matchesCategory = _category == 'All' || book.category == _category;
      final matchesSearch = q.isEmpty || book.title.toLowerCase().contains(q) || book.author.toLowerCase().contains(q);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  void _toggle(BookItem book) {
    if (book.quantity < 1) return;
    setState(() {
      if (_selected.containsKey(book.id)) {
        _selected.remove(book.id);
      } else {
        _selected[book.id] = _today.add(const Duration(days: 14));
      }
    });
  }

  Future<void> _chooseDate(BookItem book) async {
    final current = _selected[book.id];
    final date = await showDatePicker(
      context: context,
      initialDate: current != null && current.isAfter(_today) ? current : _today.add(const Duration(days: 14)),
      firstDate: _today.add(const Duration(days: 1)),
      lastDate: _today.add(const Duration(days: 180)),
      helpText: 'Choose a return date'.tr,
    );
    if (date != null && mounted) setState(() => _selected[book.id] = date);
  }

  String _date(DateTime date) => '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';

  void _submit() {
    if (_selected.isEmpty) {
      _message('Please select at least one book.');
      return;
    }
    if (_customer.text.trim().isEmpty) {
      _message('Please enter your name.');
      return;
    }
    final chosen = <BookItem, DateTime>{};
    for (final entry in _selected.entries) {
      final matching = widget.books.where((book) => book.id == entry.key);
      if (matching.isNotEmpty && matching.first.quantity > 0) chosen[matching.first] = entry.value;
    }
    if (chosen.isEmpty) {
      _message('Please select at least one book.');
      return;
    }
    widget.onCreateOrder(_customer.text.trim(), chosen);
    setState(() {
      _selected.clear();
      _customer.clear();
    });
    _message('Request sent successfully');
  }

  void _message(String text) => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: T(text), behavior: SnackBarBehavior.floating),
      );

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final wide = width >= 1050;
    final browse = _browsePanel(width, wide);
    final request = _requestPanel();
    return wide
        ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(flex: 7, child: SingleChildScrollView(padding: const EdgeInsets.fromLTRB(28, 26, 18, 32), child: browse)),
            SizedBox(width: 360, child: SingleChildScrollView(padding: const EdgeInsets.fromLTRB(10, 26, 24, 32), child: request)),
          ])
        : SingleChildScrollView(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [browse, const SizedBox(height: 20), request]));
  }

  Widget _browsePanel(double screenWidth, bool wide) {
    final books = _visibleBooks;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      T('Browse books', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.ink)),
      const SizedBox(height: 5),
      T('Find your next favorite read.', style: TextStyle(color: AppColors.muted, fontSize: 15)),
      const SizedBox(height: 20),
      TextField(
        controller: _search,
        onChanged: (_) => setState(() {}),
        decoration: InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search title or author'.tr),
      ),
      const SizedBox(height: 14),
      SizedBox(
        height: 40,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: _categories.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (context, index) {
            final value = _categories[index];
            return ChoiceChip(
              label: T(value),
              selected: _category == value,
              onSelected: (_) => setState(() => _category = value),
              selectedColor: AppColors.lilac,
              side: BorderSide(color: _category == value ? AppColors.purple : AppColors.border),
              labelStyle: TextStyle(color: _category == value ? AppColors.purple : AppColors.ink, fontWeight: FontWeight.w600),
              showCheckmark: false,
            );
          },
        ),
      ),
      const SizedBox(height: 17),
      Row(children: [
        Expanded(child: T('${widget.books.where((b) => b.quantity > 0).length} ${translate('Books available to borrow plural')}', style: TextStyle(color: AppColors.muted, fontSize: 13))),
        if (_selected.isNotEmpty) _pill('${_selected.length} ${translate('Selected')}', AppColors.lilac, AppColors.purple),
      ]),
      const SizedBox(height: 12),
      if (books.isEmpty)
        _empty('No books match your search', Icons.search_off_rounded)
      else
        LayoutBuilder(builder: (context, box) {
          final columns = box.maxWidth >= 740 ? 3 : box.maxWidth >= 480 ? 2 : 1;
          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: books.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: columns, crossAxisSpacing: 12, mainAxisSpacing: 12, mainAxisExtent: 250),
            itemBuilder: (context, index) => _bookCard(books[index]),
          );
        }),
    ]);
  }

  Widget _bookCard(BookItem book) {
    final selected = _selected.containsKey(book.id);
    final hovered = _hoveredBookId == book.id;
    final available = book.quantity > 0;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hoveredBookId = book.id),
      onExit: (_) {
        if (_hoveredBookId == book.id) {
          setState(() => _hoveredBookId = null);
        }
      },
      child: AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOutCubic,
      transform: Matrix4.translationValues(0, hovered ? -6 : 0, 0),
      transformAlignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: selected ? AppColors.purple : AppColors.border, width: selected ? 1.7 : 1),
        boxShadow: [
          if (selected || hovered)
            BoxShadow(
              color: AppColors.purple.withValues(alpha: hovered ? .14 : .08),
              blurRadius: hovered ? 20 : 16,
              offset: Offset(0, hovered ? 9 : 5),
            ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            width: 75,
            height: 112,
            decoration: BoxDecoration(
              gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [book.color, Color.lerp(book.color, AppColors.pink, .5)!]),
              borderRadius: BorderRadius.circular(10),
              boxShadow: [BoxShadow(color: book.color.withValues(alpha: .2), blurRadius: 12, offset: const Offset(0, 5))],
            ),
            child: Center(child: Icon(Icons.auto_stories_rounded, color: Colors.white, size: 30)),
          ),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _pill(book.category, AppColors.lilac, AppColors.purple),
            const SizedBox(height: 8),
            Text(book.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: AppColors.ink, fontWeight: FontWeight.w800, fontSize: 15)),
            const SizedBox(height: 3),
            Text(book.author, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: AppColors.muted, fontSize: 12)),
            const Spacer(),
            if (book.description.isNotEmpty)
              Text(book.description.tr, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: AppColors.muted, fontSize: 11, height: 1.25)),
            const SizedBox(height: 8),
            Row(children: [
              Expanded(child: Text('${book.price.toStringAsFixed(2)} ${currencyLabel(book.currency)}', style: TextStyle(color: AppColors.ink, fontWeight: FontWeight.w800, fontSize: 13))),
              Text(available ? '${book.quantity} ${translate('left in stock')}' : 'Out of stock'.tr, style: TextStyle(color: available ? AppColors.green : AppColors.red, fontSize: 10, fontWeight: FontWeight.w600)),
            ]),
            const SizedBox(height: 9),
            SizedBox(
              height: 35,
              width: double.infinity,
              child: selected
                  ? OutlinedButton.icon(onPressed: () => _toggle(book), icon: Icon(Icons.check, size: 16), label: T('Selected'), style: OutlinedButton.styleFrom(foregroundColor: AppColors.purple, side: BorderSide(color: AppColors.purple), padding: EdgeInsets.zero))
                  : FilledButton(onPressed: available ? () => _toggle(book) : null, style: FilledButton.styleFrom(backgroundColor: AppColors.purple, disabledBackgroundColor: AppColors.border, padding: EdgeInsets.zero), child: T(available ? 'Borrow' : 'Out of stock', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700))),
            ),
          ])),
        ]),
      ),
      ),
    );
  }

  Widget _requestPanel() {
    final entries = _selected.entries.toList();
    final totals = <String, double>{};
    for (final entry in entries) {
      final matching = widget.books.where((book) => book.id == entry.key);
      if (matching.isNotEmpty) {
        final book = matching.first;
        totals.update(book.currency, (value) => value + book.price, ifAbsent: () => book.price);
      }
    }
    final totalLabel = totals.entries
        .map((entry) => '${entry.value.toStringAsFixed(2)} ${currencyLabel(entry.key)}')
        .join(' · ');
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.border)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(Icons.shopping_bag_outlined, color: AppColors.purple),
          const SizedBox(width: 9),
          Expanded(child: T('Your request', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.ink))),
          _pill('${entries.length}', AppColors.lilac, AppColors.purple),
        ]),
        const SizedBox(height: 5),
        T('Choose a return date for every book in your request.', style: TextStyle(color: AppColors.muted, fontSize: 12, height: 1.4)),
        const SizedBox(height: 16),
        if (entries.isEmpty)
          Container(width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 22), decoration: BoxDecoration(color: AppColors.canvas, borderRadius: BorderRadius.circular(14)), child: Column(children: [Icon(Icons.menu_book_outlined, color: AppColors.muted.withValues(alpha: .7)), const SizedBox(height: 7), T('Select books to get started', style: TextStyle(color: AppColors.muted, fontSize: 13))]))
        else
          ...entries.map((entry) {
            final book = widget.books.where((b) => b.id == entry.key).firstOrNull;
            if (book == null) return const SizedBox.shrink();
            return Container(
              margin: const EdgeInsets.only(bottom: 9),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: AppColors.canvas, borderRadius: BorderRadius.circular(13)),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [Expanded(child: Text(book.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.ink))), IconButton(visualDensity: VisualDensity.compact, tooltip: 'Remove'.tr, onPressed: () => _toggle(book), icon: Icon(Icons.close, size: 18, color: AppColors.muted))]),
                InkWell(
                  onTap: () => _chooseDate(book),
                  borderRadius: BorderRadius.circular(9),
                  child: Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8), decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(9), border: Border.all(color: AppColors.border)), child: Row(children: [Icon(Icons.event_outlined, size: 17, color: AppColors.purple), const SizedBox(width: 7), Expanded(child: Text('${translate('Return by')}: ${_date(entry.value)}', style: TextStyle(fontSize: 12, color: AppColors.ink, fontWeight: FontWeight.w600))), T('Change date', style: TextStyle(fontSize: 10, color: AppColors.purple, fontWeight: FontWeight.w700))])),
                ),
              ]),
            );
          }),
        const SizedBox(height: 5),
        TextField(controller: _customer, textCapitalization: TextCapitalization.words, decoration: InputDecoration(prefixIcon: Icon(Icons.person_outline), hintText: 'Enter your name'.tr)),
        const SizedBox(height: 12),
        Row(children: [Expanded(child: T('Borrowing fee', style: TextStyle(color: AppColors.muted))), Text(totalLabel.isEmpty ? '—' : totalLabel, style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.ink))]),
        const SizedBox(height: 14),
        SizedBox(width: double.infinity, height: 48, child: DecoratedBox(decoration: BoxDecoration(gradient: entries.isEmpty ? null : AppColors.buttonGradient, color: entries.isEmpty ? AppColors.border : null, borderRadius: BorderRadius.circular(12)), child: FilledButton(onPressed: _submit, style: FilledButton.styleFrom(backgroundColor: Colors.transparent, shadowColor: Colors.transparent, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))), child: T('Place borrowing request', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700))))),
      ]),
    );
  }

  Widget _pill(String text, Color background, Color foreground) => Container(padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5), decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(20)), child: Text(translate(text), style: TextStyle(color: foreground, fontSize: 10, fontWeight: FontWeight.w700)));

  Widget _empty(String title, IconData icon) => Container(width: double.infinity, padding: const EdgeInsets.all(28), decoration: BoxDecoration(color: AppColors.surface, border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(18)), child: Column(children: [Icon(icon, color: AppColors.muted, size: 30), const SizedBox(height: 8), T(title, style: TextStyle(color: AppColors.muted))]));
}
