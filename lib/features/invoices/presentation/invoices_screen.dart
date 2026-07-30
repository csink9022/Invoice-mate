import 'package:flutter/material.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../shared/models/invoice.dart';
import '../../../shared/services/invoice_repository.dart';
import '../../../shared/theme/app_theme.dart';
import '../../../shared/widgets/dashboard_card.dart';
import 'create_invoice_screen.dart';

class InvoicesScreen extends StatelessWidget {
  const InvoicesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final invoices = const InvoiceRepository().invoices;
    return SafeArea(child: Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [Expanded(child: Text('Invoices', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800))), IconButton.filled(onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CreateInvoiceScreen())), icon: const Icon(Icons.add_rounded))]),
      const SizedBox(height: 18),
      TextField(readOnly: true, decoration: const InputDecoration(prefixIcon: Icon(Icons.search_rounded), hintText: 'Search invoices')),
      const SizedBox(height: 18),
      Expanded(child: ListView.separated(itemCount: invoices.length, separatorBuilder: (_, __) => const SizedBox(height: 10), itemBuilder: (_, index) => _InvoiceTile(invoice: invoices[index]))),
    ])));
  }
}

class _InvoiceTile extends StatelessWidget {
  const _InvoiceTile({required this.invoice}); final Invoice invoice;
  @override
  Widget build(BuildContext context) { final color = invoice.status == InvoiceStatus.paid ? AppTheme.green : invoice.status == InvoiceStatus.overdue ? Colors.redAccent : Colors.orangeAccent;
    return DashboardCard(padding: const EdgeInsets.all(16), child: Row(children: [CircleAvatar(backgroundColor: color.withValues(alpha: .15), foregroundColor: color, child: const Icon(Icons.description_outlined)), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(invoice.clientName, style: const TextStyle(fontWeight: FontWeight.w700)), const SizedBox(height: 3), Text('${invoice.number} · Due ${invoice.dueDate.day}/${invoice.dueDate.month}', style: const TextStyle(color: Colors.white54, fontSize: 12))])), Column(crossAxisAlignment: CrossAxisAlignment.end, children: [Text(formatCurrency(invoice.amount), style: const TextStyle(fontWeight: FontWeight.w700)), const SizedBox(height: 4), Text(invoice.status.name.toUpperCase(), style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w800))]) ])); }
}
