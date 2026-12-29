import 'package:flutter/material.dart';

final ValueNotifier<String> language = ValueNotifier<String>('en');

const Map<String, String> _ar = {
  'Shelf': 'رفّ', 'Your neighborhood library': 'مكتبتك القريبة منك',
  'Browse': 'تصفّح الكتب', 'Library': 'المكتبة', 'Orders': 'الطلبات',
  'Browse books': 'تصفّح الكتب', 'Find your next favorite read.': 'اعثر على كتابك القادم.',
  'Books available to borrow': 'كتاب متاح للاستعارة', 'Books available to borrow plural': 'كتب متاحة للاستعارة',
  'Search title or author': 'ابحث عن عنوان أو مؤلف', 'All books': 'كل الكتب', 'All': 'الكل',
  'Fiction': 'روايات', 'Science': 'علوم', 'History': 'تاريخ', 'Programming': 'برمجة',
  'Available': 'متاح', 'Out of stock': 'غير متوفر', 'left in stock': 'نسخ متاحة', 'Copies available': 'النسخ المتاحة',
  'Borrow': 'استعر', 'Selected': 'مختار', 'Book added to your request': 'أُضيف الكتاب إلى طلبك',
  'Your request': 'طلبك', 'Select books to get started': 'اختر كتباً للبدء',
  'Return by': 'موعد الإرجاع', 'Choose a date': 'اختر موعداً', 'Choose a return date': 'اختر موعد الإرجاع', 'Change date': 'تغيير الموعد',
  'Remove': 'إزالة', 'Your name': 'اسمك', 'Enter your name': 'أدخل اسمك',
  'Place borrowing request': 'إرسال طلب الاستعارة', 'Please select at least one book.': 'يرجى اختيار كتاب واحد على الأقل.',
  'Please enter your name.': 'يرجى إدخال اسمك.', 'Please set a return date for every book.': 'يرجى تحديد موعد إرجاع لكل كتاب.',
  'Request sent successfully': 'تم إرسال طلبك بنجاح', 'Order': 'طلب', 'books': 'كتب', 'book': 'كتاب',
  'Borrowing fee': 'رسوم الاستعارة', 'Choose a return date for every book in your request.': 'اختر موعد الإرجاع لكل كتاب في طلبك.',
  'No books match your search': 'لا توجد كتب تطابق بحثك',
  'New book': 'إضافة كتاب', 'Add books to your shelves and keep your stock up to date.': 'أضف الكتب إلى مكتبتك وتابع الكميات المتوفرة.',
  'Add a book': 'إضافة كتاب', 'Book title': 'عنوان الكتاب', 'Author': 'المؤلف', 'Category': 'التصنيف',
  'Price': 'السعر', 'Quantity': 'الكمية', 'Description': 'الوصف', 'Optional': 'اختياري',
  'Add to library': 'أضف إلى المكتبة', 'Book added to your library': 'تمت إضافة الكتاب إلى مكتبتك',
  'Please fill in all required fields.': 'يرجى تعبئة جميع الحقول المطلوبة.',
  'Enter a valid price.': 'أدخل سعراً صحيحاً.', 'Enter a quantity of at least 1.': 'أدخل كمية لا تقل عن نسخة واحدة.',
  'Your collection': 'مجموعتك', 'titles': 'عناوين', 'copies available': 'نسخ متاحة', 'No books yet': 'لا توجد كتب بعد',
  'Add your first book using the form above.': 'أضف كتابك الأول من النموذج أعلاه.', 'In stock': 'المتوفر',
  'Borrowing orders': 'طلبات الاستعارة', 'Manage requests, fulfilment and payments in one place.': 'تابع طلبات الاستعارة وتجهيزها والمدفوعات من مكان واحد.',
  'All orders': 'كل الطلبات', 'Preparing': 'قيد التحضير', 'Sent': 'تم الإرسال', 'Received': 'مستلمة',
  'No orders in this section': 'لا توجد طلبات في هذا القسم', 'Try another filter or check back later.': 'جرّب تصنيفاً آخر أو عد لاحقاً.',
  'Customer': 'العميل', 'Return dates': 'مواعيد الإرجاع', 'Mark as paid': 'تحديد كمدفوع',
  'Paid': 'مدفوع', 'Unpaid': 'غير مدفوع', 'Payment': 'الدفع', 'Update status': 'تحديث الحالة',
  'items': 'كتب', 'Return': 'الإرجاع', 'Due': 'موعد الإرجاع', 'Currency': 'العملة', 'USD': 'دولار', 'SYP': 'ل.س',
  'A journey of discovery, dreams and finding your own path.': 'رحلة لاكتشاف الذات والأحلام والعثور على طريقك الخاص.',
  'A practical guide to writing code that is clear and easy to maintain.': 'دليل عملي لكتابة شيفرة واضحة يسهل فهمها وصيانتها.',
  'A fascinating story of how humankind came to shape the world.': 'قصة مشوقة عن كيفية تشكيل البشر للعالم.',
  'A timeless novel about freedom, truth and power.': 'رواية خالدة عن الحرية والحقيقة والسلطة.',
  'Small changes, remarkable results: a guide to lasting habits.': 'تغييرات صغيرة ونتائج مدهشة: دليل لبناء عادات تدوم.',
  'An accessible and inspiring exploration of the universe.': 'استكشاف ملهم للكون بأسلوب يسهل على الجميع فهمه.',
  'English': 'الإنجليزية', 'Switch language': 'تبديل اللغة',
  'Dark mode': 'الوضع الليلي', 'Light mode': 'الوضع النهاري',
};

String translate(String value) => language.value == 'ar' ? (_ar[value] ?? value) : value;

String currencyLabel(String currency) {
  if (language.value == 'ar') {
    return switch (currency) {
      'USD' => 'دولار (\$)',
      'SYP' => 'ل.س (SYP)',
      _ => currency,
    };
  }
  return switch (currency) {
    'USD' => 'USD (\$)',
    'SYP' => 'SYP (ل.س)',
    _ => currency,
  };
}

extension Translate on String {
  String get tr => translate(this);
}

class T extends StatelessWidget {
  const T(this.data, {super.key, this.style, this.textAlign, this.maxLines, this.overflow});

  final String data;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<String>(
        valueListenable: language,
        builder: (context, _, __) => Text(translate(data), style: style, textAlign: textAlign, maxLines: maxLines, overflow: overflow),
      );
}
