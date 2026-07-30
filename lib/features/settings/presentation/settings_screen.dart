import 'package:flutter/material.dart';
import '../../../shared/widgets/dashboard_card.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  @override Widget build(BuildContext context) => SafeArea(child: ListView(padding: const EdgeInsets.all(20), children: [
    Text('Settings', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800)), const SizedBox(height: 22),
    DashboardCard(child: Row(children: [const CircleAvatar(radius: 28, child: Icon(Icons.person_rounded, size: 30)), const SizedBox(width: 14), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Catalin', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)), const SizedBox(height: 3), const Text('catalin@invoicemate.app', style: TextStyle(color: Colors.white54, fontSize: 12))])])), const SizedBox(height: 20),
    const _SettingTile(icon: Icons.business_outlined, title: 'Business profile', subtitle: 'Details shown on invoices'), const _SettingTile(icon: Icons.payments_outlined, title: 'Payment methods', subtitle: 'Bank accounts and payment links'), const _SettingTile(icon: Icons.notifications_outlined, title: 'Notifications', subtitle: 'Invoice reminders and alerts'), const _SettingTile(icon: Icons.lock_outline_rounded, title: 'Security', subtitle: 'Password and account access'), const SizedBox(height: 14),
    Center(child: Text('Invoice Mate · v1.0.0', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.white38))),
  ]));
}
class _SettingTile extends StatelessWidget { const _SettingTile({required this.icon, required this.title, required this.subtitle}); final IconData icon; final String title, subtitle; @override Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 10), child: DashboardCard(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13), child: Row(children: [Icon(icon, color: Theme.of(context).colorScheme.primary), const SizedBox(width: 14), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.w700)), const SizedBox(height: 3), Text(subtitle, style: const TextStyle(color: Colors.white54, fontSize: 12))])), const Icon(Icons.chevron_right_rounded, color: Colors.white54)]))); }
