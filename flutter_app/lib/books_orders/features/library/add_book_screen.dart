import 'package:flutter/services.dart';
import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/localization/l10n.dart';
import '../../data/models.dart';

class AddBookScreen extends StatefulWidget {
  const AddBookScreen({super.key, required this.books, required this.onAddBook});

  final List<BookItem> books;
  final ValueChanged<BookItem> onAddBook;

  @override
  State<AddBookScreen> createState() => _AddBookScreenState();
}

class _AddBookScreenState extends State<AddBookScreen> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _author = TextEditingController();
  final _price = TextEditingController();
  final _quantity = TextEditingController(text: '1');
  final _description = TextEditingController();
  String _category = 'Fiction';
  String _currency = 'USD';

  static const _categories = ['Fiction', 'Science', 'History', 'Programming'];
  static const _coverColors = [Color(0xFF6E52D9), Color(0xFF42328F), Color(0xFFB04FD0), Color(0xFF4F2FD1), Color(0xFF9B45E6)];

  @override
  void dispose() {
    for (final controller in [_title, _author, _price, _quantity, _description]) {
      controller.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final book = BookItem(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: _title.text.trim(),
      author: _author.text.trim(),
      category: _category,
      quantity: int.parse(_quantity.text),
      price: double.parse(_price.text),
      currency: _currency,
      description: _description.text.trim(),
      color: _coverColors[widget.books.length % _coverColors.length],
    );
    widget.onAddBook(book);
    _formKey.currentState!.reset();
    _title.clear();
    _author.clear();
    _price.clear();
    _quantity.text = '1';
    _description.clear();
    setState(() {
      _category = 'Fiction';
      _currency = 'USD';
    });
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: T('Book added to your library'), behavior: SnackBarBehavior.floating));
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            T('New book', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.ink)),
            const SizedBox(height: 5),
            T('Add books to your shelves and keep your stock up to date.', style: TextStyle(fontSize: 14, color: AppColors.muted)),
            const SizedBox(height: 22),
            _summary(),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.border)),
              child: Form(key: _formKey, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [Container(width: 40, height: 40, decoration: BoxDecoration(color: AppColors.lilac, borderRadius: BorderRadius.circular(12)), child: Icon(Icons.menu_book_outlined, color: AppColors.purple)), const SizedBox(width: 12), Expanded(child: T('Add a book', style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.ink, fontSize: 18)))]),
                const SizedBox(height: 20),
                _pair(_textField(_title, 'Book title', Icons.title_rounded), _textField(_author, 'Author', Icons.person_outline)),
                const SizedBox(height: 15),
                _pair(_categoryField(), _priceField()),
                const SizedBox(height: 15),
                _quantityField(),
                const SizedBox(height: 15),
                TextFormField(controller: _description, maxLines: 3, textCapitalization: TextCapitalization.sentences, decoration: InputDecoration(labelText: '${'Description'.tr} (${ 'Optional'.tr})', alignLabelWithHint: true, prefixIcon: Padding(padding: EdgeInsets.only(bottom: 42), child: Icon(Icons.notes_outlined)))),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: AppColors.buttonGradient,
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: FilledButton.icon(
                      onPressed: _submit,
                      icon: Icon(Icons.add, color: Colors.white),
                      label: T(
                        'Add to library',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13),
                        ),
                      ),
                    ),
                  ),
                ),
              ])),
            ),
            const SizedBox(height: 24),
            Row(children: [Expanded(child: T('Your collection', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: AppColors.ink))), Text('${widget.books.length} ${translate('titles')}', style: TextStyle(color: AppColors.muted, fontSize: 13))]),
            const SizedBox(height: 11),
            if (widget.books.isEmpty) _emptyInventory() else ...widget.books.map(_bookRow),
          ]),
        ),
      ),
    );
  }

  Widget _summary() {
    final totalCopies = widget.books.fold<int>(0, (sum, book) => sum + book.quantity);
    return Row(children: [Expanded(child: _metric(Icons.library_books_outlined, '${widget.books.length}', 'titles')), const SizedBox(width: 12), Expanded(child: _metric(Icons.inventory_2_outlined, '$totalCopies', 'copies available'))]);
  }

  Widget _metric(IconData icon, String number, String caption) => Container(padding: const EdgeInsets.all(15), decoration: BoxDecoration(color: AppColors.lilac, borderRadius: BorderRadius.circular(15)), child: Row(children: [Icon(icon, color: AppColors.purple), const SizedBox(width: 11), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(number, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.ink)), T(caption, style: TextStyle(fontSize: 11, color: AppColors.muted))]) ]));

  Widget _textField(TextEditingController controller, String label, IconData icon) => TextFormField(controller: controller, textCapitalization: TextCapitalization.words, decoration: InputDecoration(labelText: label.tr, prefixIcon: Icon(icon)), validator: (value) => (value?.trim().isEmpty ?? true) ? 'Please fill in all required fields.'.tr : null);

  Widget _categoryField() => DropdownButtonFormField<String>(value: _category, decoration: InputDecoration(labelText: 'Category'.tr, prefixIcon: Icon(Icons.category_outlined)), items: [for (final item in _categories) DropdownMenuItem(value: item, child: T(item))], onChanged: (value) { if (value != null) setState(() => _category = value); });

  Widget _priceField() => TextFormField(
        controller: _price,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}'))],
        decoration: InputDecoration(
          labelText: 'Price'.tr,
          prefixIcon: Icon(Icons.sell_outlined),
          suffixIcon: PopupMenuButton<String>(
            tooltip: 'Currency'.tr,
            onSelected: (value) => setState(() => _currency = value),
            itemBuilder: (context) => [for (final value in ['USD', 'SYP']) PopupMenuItem(value: value, child: Text(currencyLabel(value)))],
            child: Padding(padding: const EdgeInsetsDirectional.only(start: 8, end: 10), child: Row(mainAxisSize: MainAxisSize.min, children: [Text(currencyLabel(_currency), style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.purple)), Icon(Icons.arrow_drop_down, color: AppColors.purple)])),
          ),
        ),
        validator: (value) {
          final price = double.tryParse(value?.trim() ?? '');
          return price == null || price < 0 ? 'Enter a valid price.'.tr : null;
        },
      );

  Widget _quantityField() => TextFormField(
        controller: _quantity,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(labelText: 'Quantity'.tr, prefixIcon: Icon(Icons.inventory_2_outlined), helperText: 'Copies available'.tr),
        validator: (value) {
          final quantity = int.tryParse(value ?? '');
          return quantity == null || quantity < 1 ? 'Enter a quantity of at least 1.'.tr : null;
        },
      );

  Widget _pair(Widget first, Widget second) => LayoutBuilder(builder: (context, box) => box.maxWidth >= 560 ? Row(children: [Expanded(child: first), const SizedBox(width: 14), Expanded(child: second)]) : Column(children: [first, const SizedBox(height: 14), second]));

  Widget _bookRow(BookItem book) => Container(
        margin: const EdgeInsets.only(bottom: 9),
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(color: AppColors.surface, border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(15)),
        child: Row(children: [
          Container(width: 42, height: 54, decoration: BoxDecoration(gradient: LinearGradient(colors: [book.color, Color.lerp(book.color, AppColors.pink, .4)!]), borderRadius: BorderRadius.circular(8)), child: Icon(Icons.auto_stories, color: Colors.white, size: 20)),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(book.title, style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.ink)), Text('${book.author} · ${translate(book.category)}', style: TextStyle(fontSize: 12, color: AppColors.muted)), Text('${book.price.toStringAsFixed(2)} ${currencyLabel(book.currency)}', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.purple))])),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [Text('${book.quantity}', style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.ink)), T('In stock', style: TextStyle(fontSize: 10, color: AppColors.muted))]),
        ]),
      );

  Widget _emptyInventory() => Container(width: double.infinity, padding: const EdgeInsets.all(22), decoration: BoxDecoration(color: AppColors.surface, border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(15)), child: Column(children: [Icon(Icons.library_books_outlined, color: AppColors.muted, size: 28), const SizedBox(height: 8), T('No books yet', style: TextStyle(fontWeight: FontWeight.w700)), const SizedBox(height: 4), T('Add your first book using the form above.', style: TextStyle(color: AppColors.muted, fontSize: 12))]));
}
