import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/localization/l10n.dart';
import '../../data/models.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key, required this.orders, required this.onStatusChanged, required this.onPaidChanged});

  final List<LibraryOrder> orders;
  final void Function(LibraryOrder order, OrderStatus status) onStatusChanged;
  final void Function(LibraryOrder order, bool isPaid) onPaidChanged;

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  OrderStatus? _filter;

  String _statusName(OrderStatus status) => switch (status) {
        OrderStatus.preparing => 'Preparing',
        OrderStatus.sent => 'Sent',
        OrderStatus.received => 'Received',
      };

  Color _statusColor(OrderStatus status) => switch (status) {
        OrderStatus.preparing => AppColors.amber,
        OrderStatus.sent => AppColors.purple,
        OrderStatus.received => AppColors.green,
      };

  IconData _statusIcon(OrderStatus status) => switch (status) {
        OrderStatus.preparing => Icons.inventory_2_outlined,
        OrderStatus.sent => Icons.local_shipping_outlined,
        OrderStatus.received => Icons.check_circle_outline,
      };

  @override
  Widget build(BuildContext context) {
    final visible = widget.orders.where((order) => _filter == null || order.status == _filter).toList();
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            T('Borrowing orders', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.ink)),
            const SizedBox(height: 5),
            T('Manage requests, fulfilment and payments in one place.', style: TextStyle(fontSize: 14, color: AppColors.muted)),
            const SizedBox(height: 20),
            _summary(),
            const SizedBox(height: 20),
            Wrap(spacing: 8, runSpacing: 8, children: [
              _filterChip(null, 'All orders'),
              for (final status in OrderStatus.values) _filterChip(status, _statusName(status)),
            ]),
            const SizedBox(height: 15),
            if (visible.isEmpty)
              _empty()
            else
              ...visible.map(_orderCard),
          ]),
        ),
      ),
    );
  }

  Widget _summary() => LayoutBuilder(builder: (context, box) {
        final columns = box.maxWidth > 600;
        final content = [
          _metric('All orders', widget.orders.length, Icons.receipt_long_outlined, AppColors.purple),
          _metric('Preparing', widget.orders.where((order) => order.status == OrderStatus.preparing).length, Icons.inventory_2_outlined, AppColors.amber),
          _metric('Sent', widget.orders.where((order) => order.status == OrderStatus.sent).length, Icons.local_shipping_outlined, AppColors.purple),
          _metric('Received', widget.orders.where((order) => order.status == OrderStatus.received).length, Icons.check_circle_outline, AppColors.green),
        ];
        if (!columns) return Column(children: [Row(children: [Expanded(child: content[0]), const SizedBox(width: 9), Expanded(child: content[1])]), const SizedBox(height: 9), Row(children: [Expanded(child: content[2]), const SizedBox(width: 9), Expanded(child: content[3])])]);
        return Row(children: [for (var i = 0; i < content.length; i++) Expanded(child: Padding(padding: EdgeInsetsDirectional.only(end: i == content.length - 1 ? 0 : 10), child: content[i]))]);
      });

  Widget _metric(String label, int value, IconData icon, Color color) => Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(15), border: Border.all(color: AppColors.border)), child: Row(children: [Container(width: 37, height: 37, decoration: BoxDecoration(color: color.withValues(alpha: .10), borderRadius: BorderRadius.circular(11)), child: Icon(icon, color: color, size: 19)), const SizedBox(width: 10), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('$value', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: AppColors.ink)), T(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 10, color: AppColors.muted))]))]));

  Widget _filterChip(OrderStatus? status, String label) {
    final count = status == null ? widget.orders.length : widget.orders.where((order) => order.status == status).length;
    final selected = _filter == status;
    return ChoiceChip(
      label: Text('${translate(label)}  $count'),
      selected: selected,
      onSelected: (_) => setState(() => _filter = status),
      selectedColor: AppColors.lilac,
      backgroundColor: AppColors.surface,
      side: BorderSide(color: selected ? AppColors.purple : AppColors.border),
      labelStyle: TextStyle(color: selected ? AppColors.purple : AppColors.muted, fontWeight: FontWeight.w700, fontSize: 12),
      showCheckmark: false,
    );
  }

  Widget _orderCard(LibraryOrder order) {
    final statusColor = _statusColor(order.status);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(18), border: Border.all(color: AppColors.border)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(width: 42, height: 42, decoration: BoxDecoration(color: AppColors.lilac, borderRadius: BorderRadius.circular(13)), child: Icon(Icons.person_outline, color: AppColors.purple)),
          const SizedBox(width: 11),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(order.customer, style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.ink, fontSize: 15)), Text('#${order.id}  ·  ${order.itemCount} ${translate('items')}', style: TextStyle(color: AppColors.muted, fontSize: 12))])),
          _paymentButton(order),
        ]),
        const SizedBox(height: 15),
        Container(height: 1, color: AppColors.border),
        const SizedBox(height: 12),
        Row(children: [Icon(Icons.menu_book_outlined, size: 17, color: AppColors.muted), const SizedBox(width: 7), T('Return dates', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.muted))]),
        const SizedBox(height: 8),
        ...order.lines.map((line) => Padding(padding: const EdgeInsets.only(bottom: 6), child: Row(children: [Expanded(child: Text(line.title, style: TextStyle(fontSize: 13, color: AppColors.ink))), Text('${translate('Due')}  ${_date(line.returnDate)}', style: TextStyle(fontSize: 12, color: AppColors.muted)), const SizedBox(width: 8), Text('${line.price.toStringAsFixed(2)} ${currencyLabel(line.currency)}', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.ink))]))),
        const SizedBox(height: 12),
        Row(children: [
          Container(width: 31, height: 31, decoration: BoxDecoration(color: statusColor.withValues(alpha: .10), borderRadius: BorderRadius.circular(9)), child: Icon(_statusIcon(order.status), color: statusColor, size: 17)),
          const SizedBox(width: 9),
          Expanded(child: T(_statusName(order.status), style: TextStyle(color: statusColor, fontWeight: FontWeight.w700, fontSize: 13))),
          _statusDropdown(order),
        ]),
      ]),
    );
  }

  Widget _paymentButton(LibraryOrder order) {
    final color = order.isPaid ? AppColors.green : AppColors.amber;
    return OutlinedButton.icon(
      onPressed: () => widget.onPaidChanged(order, !order.isPaid),
      icon: Icon(order.isPaid ? Icons.check_circle : Icons.radio_button_unchecked, size: 16),
      label: T(order.isPaid ? 'Paid' : 'Mark as paid', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
      style: OutlinedButton.styleFrom(foregroundColor: color, side: BorderSide(color: color.withValues(alpha: .45)), padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8), visualDensity: VisualDensity.compact),
    );
  }

  Widget _statusDropdown(LibraryOrder order) => Container(
        padding: const EdgeInsetsDirectional.only(start: 9),
        decoration: BoxDecoration(color: AppColors.canvas, borderRadius: BorderRadius.circular(10), border: Border.all(color: AppColors.border)),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<OrderStatus>(
            value: order.status,
            borderRadius: BorderRadius.circular(12),
            icon: Icon(Icons.keyboard_arrow_down, size: 18),
            style: TextStyle(color: AppColors.ink, fontSize: 12, fontWeight: FontWeight.w600),
            items: [for (final status in OrderStatus.values) DropdownMenuItem(value: status, child: T(_statusName(status), style: TextStyle(fontSize: 12)))],
            onChanged: (status) { if (status != null && status != order.status) widget.onStatusChanged(order, status); },
          ),
        ),
      );

  String _date(DateTime date) => '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';

  Widget _empty() => Container(width: double.infinity, padding: const EdgeInsets.all(32), decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(18), border: Border.all(color: AppColors.border)), child: Column(children: [Icon(Icons.inbox_outlined, color: AppColors.muted, size: 34), const SizedBox(height: 9), T('No orders in this section', style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.ink)), const SizedBox(height: 5), T('Try another filter or check back later.', style: TextStyle(color: AppColors.muted, fontSize: 12))]));
}
