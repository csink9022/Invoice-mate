import 'package:flutter/material.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../shared/services/invoice_repository.dart';
import '../../../shared/theme/app_theme.dart';
import '../../../shared/widgets/dashboard_card.dart';

class ExpensesScreen extends StatelessWidget {
  const ExpensesScreen({super.key});
  @override Widget build(BuildContext context) {
    final expenses = const InvoiceRepository().expenses;
    final total = expenses.fold<double>(0, (sum, expense) => sum + expense.amount);
    return SafeArea(child: Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Expenses', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800)), const SizedBox(height: 20),
      DashboardCard(color: const Color(0xFF1A211D), child: Row(children: [const CircleAvatar(backgroundColor: Color(0x2542D17B), foregroundColor: AppTheme.green, child: Icon(Icons.account_balance_wallet_rounded)), const SizedBox(width: 14), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('July spending', style: TextStyle(color: Colors.white70)), const SizedBox(height: 3), Text(formatCurrency(total), style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800))])])),
      const SizedBox(height: 20), Text('Recent expenses', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)), const SizedBox(height: 12),
      Expanded(child: ListView.separated(itemCount: expenses.length, separatorBuilder: (_, __) => const SizedBox(height: 10), itemBuilder: (_, index) { final expense = expenses[index]; return DashboardCard(padding: const EdgeInsets.all(16), child: Row(children: [const CircleAvatar(backgroundColor: Color(0x20FFFFFF), child: Icon(Icons.receipt_outlined)), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(expense.title, style: const TextStyle(fontWeight: FontWeight.w700)), const SizedBox(height: 3), Text('${expense.category} · ${expense.date.day}/${expense.date.month}', style: const TextStyle(color: Colors.white54, fontSize: 12))])), Text(formatCurrency(expense.amount), style: const TextStyle(fontWeight: FontWeight.w700))])); }))
    ])));
  }
}
