import 'package:flutter/material.dart';

import '../../../core/utils/currency_formatter.dart';
import '../../../features/reports/presentation/reports_screen.dart';
import '../../../shared/models/invoice.dart';
import '../../../shared/services/invoice_repository.dart';
import '../../../shared/theme/app_theme.dart';
import '../../../shared/widgets/dashboard_card.dart';
import '../../../shared/widgets/section_title.dart';
import '../../invoices/presentation/create_invoice_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key, required this.onNavigate});

  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    final invoices = const InvoiceRepository().invoices;
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 24),
        children: [
          const _ConstructionHeader(),
          const SizedBox(height: 10),
          const _WeatherCard(),
          const SizedBox(height: 10),
          const _WeeklyCard(),
          const SizedBox(height: 10),
          const Row(children: [
            Expanded(child: _MonthMetric(title: 'THIS MONTH', amount: 2048, detail: 'After CIS £409.60')),
            SizedBox(width: 12),
            Expanded(child: _MonthMetric(title: 'THIS YEAR', amount: 24576, detail: '↑ 24% vs last year')),
          ]),
          const SizedBox(height: 22),
          const SectionTitle(title: 'Quick Actions'),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 2.65,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              _QuickAction(label: 'Create Invoice', subtitle: 'New invoice', icon: Icons.note_add_rounded, color: const Color(0xFF27870B), onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CreateInvoiceScreen()))),
              _QuickAction(label: 'Invoices', subtitle: 'View all', icon: Icons.description_rounded, color: const Color(0xFF0069D9), onTap: () => onNavigate(1)),
              _QuickAction(label: 'Expenses', subtitle: 'Track & manage', icon: Icons.receipt_long_rounded, color: const Color(0xFFCF6100), onTap: () => onNavigate(3)),
              _QuickAction(label: 'Reports', subtitle: 'Income & tax', icon: Icons.pie_chart_rounded, color: const Color(0xFF6920A9), onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ReportsScreen()))),
            ],
          ),
          const SizedBox(height: 22),
          const SectionTitle(title: 'Statistics'),
          const SizedBox(height: 10),
          const _StatisticsCard(),
          const SizedBox(height: 22),
          SectionTitle(title: 'Recent invoices', actionLabel: 'View all', onAction: () => onNavigate(1)),
          const SizedBox(height: 8),
          ...invoices.map((invoice) => _InvoicePreview(invoice: invoice)),
        ],
      ),
    );
  }
}

class _ConstructionHeader extends StatelessWidget {
  const _ConstructionHeader();

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Container(
          height: 176,
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [Color(0xFF020B16), Color(0xFF061929)], begin: Alignment.topLeft, end: Alignment.bottomRight),
          ),
          child: Stack(children: [
            Positioned(
              right: 0,
              bottom: 0,
              child: SizedBox(
                height: 159,
                width: 159,
                child: Image.asset('assets/images/construction_handyman_header.png', fit: BoxFit.cover, alignment: Alignment.topCenter),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 15, 157, 16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  const Icon(Icons.menu_rounded, size: 23),
                  const SizedBox(width: 16),
                  RichText(text: TextSpan(style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800), children: const [TextSpan(text: 'Invoice '), TextSpan(text: 'Mate', style: TextStyle(color: AppTheme.green))])),
                ]),
                const Spacer(),
                const Text('Good morning,', style: TextStyle(fontSize: 13, color: Colors.white70)),
                const SizedBox(height: 2),
                const Text('Catalin 👋', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800)),
                const SizedBox(height: 3),
                const Text("Let's make today productive.", style: TextStyle(fontSize: 11, color: Colors.white70)),
              ]),
            ),
          ]),
        ),
      );
}

class _WeatherCard extends StatelessWidget {
  const _WeatherCard();
  @override Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 13),
    decoration: BoxDecoration(color: const Color(0xFFF6F7F8), borderRadius: BorderRadius.circular(15)),
    child: const Row(children: [Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Friday, 10 July', style: TextStyle(color: Color(0xFF1C2226), fontSize: 11)), SizedBox(height: 6), Row(children: [Icon(Icons.wb_sunny_rounded, color: Color(0xFFFFA000), size: 28), SizedBox(width: 10), Text('22°C', style: TextStyle(color: Color(0xFF172026), fontSize: 25, fontWeight: FontWeight.w800))])]), Spacer(), Icon(Icons.location_on_rounded, color: Color(0xFF1C2226), size: 16), SizedBox(width: 4), Text('High Wycombe', style: TextStyle(color: Color(0xFF1C2226), fontWeight: FontWeight.w600, fontSize: 11))]),
  );
}

class _WeeklyCard extends StatelessWidget {
  const _WeeklyCard();
  @override Widget build(BuildContext context) => SizedBox(height: 104, child: DashboardCard(padding: const EdgeInsets.all(17), child: Row(children: [Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('THIS WEEK', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800)), const SizedBox(height: 5), const Text('Amount to Receive', style: TextStyle(fontSize: 11, color: Colors.white70)), const SizedBox(height: 3), Text(formatCurrency(512), style: const TextStyle(fontSize: 29, color: AppTheme.green, fontWeight: FontWeight.w800)), const Text('After CIS £128.00', style: const TextStyle(fontSize: 11, color: Colors.white60))])), Container(width: 50, height: 50, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: .08)), child: const Icon(Icons.trending_up_rounded, color: AppTheme.green, size: 34))])));
}

class _MonthMetric extends StatelessWidget { const _MonthMetric({required this.title, required this.amount, required this.detail}); final String title, detail; final double amount; @override Widget build(BuildContext context) => SizedBox(height: 88, child: DashboardCard(padding: const EdgeInsets.all(14), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w800)), const SizedBox(height: 8), Text(formatCurrency(amount), style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800)), const SizedBox(height: 3), Text(detail, style: const TextStyle(fontSize: 10, color: AppTheme.green))]))); }

class _QuickAction extends StatelessWidget {
  const _QuickAction({required this.label, required this.subtitle, required this.icon, required this.color, required this.onTap});
  final String label;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(13),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(13),
        child: Padding(
          padding: const EdgeInsets.all(11),
          child: Row(children: [
            Icon(icon, size: 28),
            const SizedBox(width: 10),
            Expanded(child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12)),
              Text(subtitle, style: const TextStyle(fontSize: 10, color: Colors.white70)),
            ])),
          ]),
        ),
      ),
    );
  }
}

class _StatisticsCard extends StatelessWidget { const _StatisticsCard(); @override Widget build(BuildContext context) => DashboardCard(padding: const EdgeInsets.all(16), child: Row(children: [Expanded(child: _Stat(icon: Icons.pending_actions_rounded, label: 'Outstanding', value: '£3,410')), Expanded(child: _Stat(icon: Icons.check_circle_rounded, label: 'Paid this month', value: '£2,048')), Expanded(child: _Stat(icon: Icons.people_alt_rounded, label: 'Active clients', value: '12'))])); }
class _Stat extends StatelessWidget { const _Stat({required this.icon, required this.label, required this.value}); final IconData icon; final String label, value; @override Widget build(BuildContext context) => Column(children: [Icon(icon, color: AppTheme.green, size: 20), const SizedBox(height: 8), Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800)), const SizedBox(height: 3), Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 9, color: Colors.white60))]); }

class _InvoicePreview extends StatelessWidget { const _InvoicePreview({required this.invoice}); final Invoice invoice; @override Widget build(BuildContext context) { final color = invoice.status == InvoiceStatus.paid ? AppTheme.green : invoice.status == InvoiceStatus.overdue ? Colors.redAccent : Colors.orangeAccent; return Padding(padding: const EdgeInsets.only(bottom: 10), child: DashboardCard(padding: const EdgeInsets.all(14), child: Row(children: [CircleAvatar(backgroundColor: color.withValues(alpha: .15), foregroundColor: color, child: const Icon(Icons.description_outlined)), const SizedBox(width: 11), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(invoice.clientName, style: const TextStyle(fontWeight: FontWeight.w700)), const SizedBox(height: 3), Text(invoice.number, style: const TextStyle(color: Colors.white54, fontSize: 11))])), Column(crossAxisAlignment: CrossAxisAlignment.end, children: [Text(formatCurrency(invoice.amount), style: const TextStyle(fontWeight: FontWeight.w700)), const SizedBox(height: 3), Text(invoice.status.name.toUpperCase(), style: TextStyle(color: color, fontSize: 9, fontWeight: FontWeight.w800))])]))); }}
