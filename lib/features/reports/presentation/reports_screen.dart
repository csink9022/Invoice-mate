import 'package:flutter/material.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../shared/theme/app_theme.dart';
import '../../../shared/widgets/dashboard_card.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});
  @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Reports')), body: SafeArea(child: ListView(padding: const EdgeInsets.all(20), children: [
    Text('Business overview', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)), const SizedBox(height: 8), const Text('July 2026 performance at a glance', style: TextStyle(color: Colors.white60)), const SizedBox(height: 22),
    Row(children: [Expanded(child: _Metric(label: 'Revenue', value: formatCurrency(12750), color: AppTheme.green)), const SizedBox(width: 12), Expanded(child: _Metric(label: 'Expenses', value: formatCurrency(162.49), color: Colors.orangeAccent))]), const SizedBox(height: 12),
    DashboardCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Income trend', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)), const SizedBox(height: 22), const _BarChart(), const SizedBox(height: 14), const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Week 1', style: TextStyle(color: Colors.white54)), Text('Week 2', style: TextStyle(color: Colors.white54)), Text('Week 3', style: TextStyle(color: Colors.white54)), Text('Week 4', style: TextStyle(color: Colors.white54))])])), const SizedBox(height: 12),
    DashboardCard(child: Row(children: [const CircleAvatar(backgroundColor: Color(0x2542D17B), foregroundColor: AppTheme.green, child: Icon(Icons.pie_chart_rounded)), const SizedBox(width: 14), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Net profit', style: TextStyle(color: Colors.white70)), Text(formatCurrency(12587.51), style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800))])), const Text('+14.1%', style: TextStyle(color: AppTheme.green, fontWeight: FontWeight.w800))]))
  ])));
}
class _Metric extends StatelessWidget { const _Metric({required this.label, required this.value, required this.color}); final String label, value; final Color color; @override Widget build(BuildContext context) => DashboardCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(Icons.circle, color: color, size: 12), const SizedBox(height: 10), Text(label, style: const TextStyle(color: Colors.white60)), const SizedBox(height: 4), Text(value, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16))])); }
class _BarChart extends StatelessWidget { const _BarChart(); @override Widget build(BuildContext context) => SizedBox(height: 115, child: Row(crossAxisAlignment: CrossAxisAlignment.end, mainAxisAlignment: MainAxisAlignment.spaceAround, children: const [_Bar(52), _Bar(78), _Bar(67), _Bar(108)])); }
class _Bar extends StatelessWidget { const _Bar(this.height); final double height; @override Widget build(BuildContext context) => Container(width: 30, height: height, decoration: BoxDecoration(color: AppTheme.green, borderRadius: BorderRadius.circular(10))); }
