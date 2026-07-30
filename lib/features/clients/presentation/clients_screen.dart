import 'package:flutter/material.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../shared/services/invoice_repository.dart';
import '../../../shared/theme/app_theme.dart';
import '../../../shared/widgets/dashboard_card.dart';

class ClientsScreen extends StatelessWidget {
  const ClientsScreen({super.key});
  @override Widget build(BuildContext context) {
    final clients = const InvoiceRepository().clients;
    return SafeArea(child: Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Clients', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800)),
      const SizedBox(height: 18), TextField(readOnly: true, decoration: const InputDecoration(prefixIcon: Icon(Icons.search_rounded), hintText: 'Search clients')), const SizedBox(height: 18),
      Expanded(child: ListView.separated(itemCount: clients.length, separatorBuilder: (_, __) => const SizedBox(height: 10), itemBuilder: (_, index) { final client = clients[index]; return DashboardCard(padding: const EdgeInsets.all(16), child: Row(children: [CircleAvatar(backgroundColor: AppTheme.green.withValues(alpha: .15), foregroundColor: AppTheme.green, child: Text(client.name.substring(0, 1), style: const TextStyle(fontWeight: FontWeight.w800))), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(client.name, style: const TextStyle(fontWeight: FontWeight.w700)), const SizedBox(height: 3), Text(client.company, style: const TextStyle(color: Colors.white54, fontSize: 12))])), if (client.outstandingBalance > 0) Column(crossAxisAlignment: CrossAxisAlignment.end, children: [const Text('Outstanding', style: TextStyle(color: Colors.white54, fontSize: 11)), Text(formatCurrency(client.outstandingBalance), style: const TextStyle(fontWeight: FontWeight.w700))]) ])); }))
    ])));
  }
}
