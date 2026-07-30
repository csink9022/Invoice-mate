import 'package:flutter/material.dart';

import '../features/dashboard/presentation/dashboard_screen.dart';
import '../features/expenses/presentation/expenses_screen.dart';
import '../features/invoices/presentation/create_invoice_screen.dart';
import '../features/invoices/presentation/invoices_screen.dart';
import '../features/settings/presentation/settings_screen.dart';
import '../shared/theme/app_theme.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  void _selectTab(int index) => setState(() => _selectedIndex = index);

  void _createInvoice() {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CreateInvoiceScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      DashboardScreen(onNavigate: _selectTab),
      const InvoicesScreen(),
      const SizedBox.shrink(),
      const ExpensesScreen(),
      const SettingsScreen(),
    ];
    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          height: 64,
          color: const Color(0xFF030D17),
          child: Row(children: [
            Expanded(child: _BottomItem(label: 'Home', icon: Icons.home_rounded, selected: _selectedIndex == 0, onTap: () => _selectTab(0))),
            Expanded(child: _BottomItem(label: 'Invoices', icon: Icons.description_outlined, selected: _selectedIndex == 1, onTap: () => _selectTab(1))),
            Expanded(child: Center(child: Transform.translate(offset: const Offset(0, -15), child: Material(color: AppTheme.green, shape: const CircleBorder(), child: InkWell(onTap: _createInvoice, customBorder: const CircleBorder(), child: const SizedBox(width: 50, height: 50, child: Icon(Icons.add_rounded, size: 31, color: Colors.white))))))),
            Expanded(child: _BottomItem(label: 'Expenses', icon: Icons.receipt_long_outlined, selected: _selectedIndex == 3, onTap: () => _selectTab(3))),
            Expanded(child: _BottomItem(label: 'More', icon: Icons.more_horiz_rounded, selected: _selectedIndex == 4, onTap: () => _selectTab(4))),
          ]),
        ),
      ),
    );
  }
}

class _BottomItem extends StatelessWidget {
  const _BottomItem({required this.label, required this.icon, required this.selected, required this.onTap});
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
        onTap: onTap,
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, size: 21, color: selected ? AppTheme.green : Colors.white),
          const SizedBox(height: 2),
          Text(label, style: TextStyle(fontSize: 9, fontWeight: selected ? FontWeight.w800 : FontWeight.w500, color: selected ? AppTheme.green : Colors.white)),
        ]),
      );
}
