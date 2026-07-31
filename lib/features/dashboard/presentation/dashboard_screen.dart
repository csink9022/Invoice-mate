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
      child: LayoutBuilder(
        builder: (context, constraints) {
          final horizontalPadding = constraints.maxWidth >= 600 ? 24.0 : 16.0;

          return ListView(
            padding: EdgeInsets.fromLTRB(horizontalPadding, 16, horizontalPadding, 28),
            children: [
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 760),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const _ConstructionHeader(),
                      const SizedBox(height: 16),
                      const _WeatherCard(),
                      const SizedBox(height: 16),
                      const _WeeklyCard(),
                      const SizedBox(height: 12),
                      const _PeriodMetrics(),
                      const SizedBox(height: 28),
                      const SectionTitle(title: 'Quick Actions'),
                      const SizedBox(height: 12),
                      _QuickActions(onNavigate: onNavigate),
                      const SizedBox(height: 28),
                      const SectionTitle(title: 'Statistics'),
                      const SizedBox(height: 12),
                      const _StatisticsCard(),
                      const SizedBox(height: 28),
                      SectionTitle(
                        title: 'Recent invoices',
                        actionLabel: 'View all',
                        onAction: () => onNavigate(1),
                      ),
                      const SizedBox(height: 10),
                      ...invoices.map((invoice) => _InvoicePreview(invoice: invoice)),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ConstructionHeader extends StatelessWidget {
  const _ConstructionHeader();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: SizedBox(
        height: 204,
        child: Stack(
          children: [
            const Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF020B16), Color(0xFF092D31)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
            ),
            Positioned(
              right: -6,
              bottom: 0,
              width: 184,
              height: 184,
              child: Image.asset(
                'assets/images/construction_handyman_header.png',
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 158, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.menu_rounded, size: 24),
                      const SizedBox(width: 14),
                      Expanded(
                        child: RichText(
                          overflow: TextOverflow.ellipsis,
                          text: TextSpan(
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -.6,
                                ),
                            children: const [
                              TextSpan(text: 'Invoice '),
                              TextSpan(text: 'Mate', style: TextStyle(color: AppTheme.green)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Text(
                    'Good morning,',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.white70),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Catalin 👋',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          letterSpacing: -.7,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Let's make today productive.",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.white70),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WeatherCard extends StatelessWidget {
  const _WeatherCard();

  @override
  Widget build(BuildContext context) {
    const textColor = Color(0xFF172026);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F7F8),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        runSpacing: 12,
        children: const [
          _WeatherSummary(),
          _WeatherLocation(textColor: textColor),
        ],
      ),
    );
  }
}

class _WeatherSummary extends StatelessWidget {
  const _WeatherSummary();

  @override
  Widget build(BuildContext context) => const Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Friday, 10 July', style: TextStyle(color: Color(0xFF1C2226), fontSize: 12)),
          SizedBox(height: 6),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.wb_sunny_rounded, color: Color(0xFFFFA000), size: 30),
              SizedBox(width: 10),
              Text('22°C', style: TextStyle(color: Color(0xFF172026), fontSize: 26, fontWeight: FontWeight.w800)),
            ],
          ),
        ],
      );
}

class _WeatherLocation extends StatelessWidget {
  const _WeatherLocation({required this.textColor});

  final Color textColor;

  @override
  Widget build(BuildContext context) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.location_on_rounded, color: textColor, size: 17),
          const SizedBox(width: 4),
          Text('High Wycombe', style: TextStyle(color: textColor, fontWeight: FontWeight.w700, fontSize: 12)),
        ],
      );
}

class _WeeklyCard extends StatelessWidget {
  const _WeeklyCard();

  @override
  Widget build(BuildContext context) {
    return DashboardCard(
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('THIS WEEK', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: .5)),
                const SizedBox(height: 6),
                const Text('Amount to receive', style: TextStyle(fontSize: 12, color: Colors.white70)),
                const SizedBox(height: 3),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(formatCurrency(512), style: const TextStyle(fontSize: 30, color: AppTheme.green, fontWeight: FontWeight.w800)),
                ),
                const Text('After CIS £128.00', style: TextStyle(fontSize: 11, color: Colors.white60)),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: .08)),
            child: const Icon(Icons.trending_up_rounded, color: AppTheme.green, size: 32),
          ),
        ],
      ),
    );
  }
}

class _PeriodMetrics extends StatelessWidget {
  const _PeriodMetrics();

  @override
  Widget build(BuildContext context) => const Row(
        children: [
          Expanded(child: _MetricCard(title: 'THIS MONTH', amount: 2048, detail: 'After CIS £409.60')),
          SizedBox(width: 12),
          Expanded(child: _MetricCard(title: 'THIS YEAR', amount: 24576, detail: '↑ 24% vs last year')),
        ],
      );
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({required this.title, required this.amount, required this.detail});

  final String title;
  final double amount;
  final String detail;

  @override
  Widget build(BuildContext context) => DashboardCard(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: .35)),
            const SizedBox(height: 9),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(formatCurrency(amount), style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w800)),
            ),
            const SizedBox(height: 4),
            Text(detail, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 10, color: AppTheme.green)),
          ],
        ),
      );
}

class _QuickActions extends StatelessWidget {
  const _QuickActions({required this.onNavigate});

  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) => GridView.count(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        mainAxisExtent: 88,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          _QuickAction(label: 'Create Invoice', subtitle: 'New invoice', icon: Icons.note_add_rounded, color: const Color(0xFF27870B), onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CreateInvoiceScreen()))),
          _QuickAction(label: 'Invoices', subtitle: 'View all', icon: Icons.description_rounded, color: const Color(0xFF0069D9), onTap: () => onNavigate(1)),
          _QuickAction(label: 'Expenses', subtitle: 'Track & manage', icon: Icons.receipt_long_rounded, color: const Color(0xFFCF6100), onTap: () => onNavigate(3)),
          _QuickAction(label: 'Reports', subtitle: 'Income & tax', icon: Icons.pie_chart_rounded, color: const Color(0xFF6920A9), onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ReportsScreen()))),
        ],
      );
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({required this.label, required this.subtitle, required this.icon, required this.color, required this.onTap});

  final String label;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
        color: color,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
            child: Row(
              children: [
                Icon(icon, size: 27),
                const SizedBox(width: 9),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12)),
                      const SizedBox(height: 2),
                      Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 10, color: Colors.white70)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
}

class _StatisticsCard extends StatelessWidget {
  const _StatisticsCard();

  @override
  Widget build(BuildContext context) => DashboardCard(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 18),
        child: const Row(
          children: [
            Expanded(child: _Stat(icon: Icons.pending_actions_rounded, label: 'Outstanding', value: '£3,410')),
            _StatDivider(),
            Expanded(child: _Stat(icon: Icons.check_circle_rounded, label: 'Paid this month', value: '£2,048')),
            _StatDivider(),
            Expanded(child: _Stat(icon: Icons.people_alt_rounded, label: 'Active clients', value: '12')),
          ],
        ),
      );
}

class _StatDivider extends StatelessWidget {
  const _StatDivider();

  @override
  Widget build(BuildContext context) => Container(width: 1, height: 58, color: Colors.white.withValues(alpha: .08));
}

class _Stat extends StatelessWidget {
  const _Stat({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppTheme.green, size: 21),
          const SizedBox(height: 8),
          FittedBox(fit: BoxFit.scaleDown, child: Text(value, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800))),
          const SizedBox(height: 3),
          Text(label, maxLines: 2, overflow: TextOverflow.ellipsis, textAlign: TextAlign.center, style: const TextStyle(fontSize: 9, color: Colors.white60, height: 1.15)),
        ],
      );
}

class _InvoicePreview extends StatelessWidget {
  const _InvoicePreview({required this.invoice});

  final Invoice invoice;

  @override
  Widget build(BuildContext context) {
    final color = switch (invoice.status) {
      InvoiceStatus.paid => AppTheme.green,
      InvoiceStatus.overdue => Colors.redAccent,
      _ => Colors.orangeAccent,
    };

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: DashboardCard(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        child: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: color.withValues(alpha: .15),
              foregroundColor: color,
              child: const Icon(Icons.description_outlined),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(invoice.clientName, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 3),
                  Text(invoice.number, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white54, fontSize: 11)),
                ],
              ),
            ),
            const SizedBox(width: 10),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 86),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerRight, child: Text(formatCurrency(invoice.amount), style: const TextStyle(fontWeight: FontWeight.w700))),
                  const SizedBox(height: 3),
                  Text(invoice.status.name.toUpperCase(), maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: color, fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: .35)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
