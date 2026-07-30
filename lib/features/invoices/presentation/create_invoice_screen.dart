import 'package:flutter/material.dart';
import '../../../shared/theme/app_theme.dart';

class CreateInvoiceScreen extends StatefulWidget { const CreateInvoiceScreen({super.key}); @override State<CreateInvoiceScreen> createState() => _CreateInvoiceScreenState(); }
class _CreateInvoiceScreenState extends State<CreateInvoiceScreen> {
  final _formKey = GlobalKey<FormState>();
  @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Create invoice')), body: SafeArea(child: Form(key: _formKey, child: ListView(padding: const EdgeInsets.all(20), children: [
    Text('Invoice details', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)), const SizedBox(height: 20),
    const TextField(decoration: InputDecoration(labelText: 'Client', hintText: 'Select a client', suffixIcon: Icon(Icons.keyboard_arrow_down_rounded))), const SizedBox(height: 14),
    const TextField(keyboardType: TextInputType.number, decoration: InputDecoration(labelText: 'Amount', prefixText: '\$ ')), const SizedBox(height: 14),
    const TextField(decoration: InputDecoration(labelText: 'Due date', hintText: 'Choose a due date', suffixIcon: Icon(Icons.calendar_today_outlined))), const SizedBox(height: 28),
    FilledButton.icon(style: FilledButton.styleFrom(backgroundColor: AppTheme.green, foregroundColor: Colors.black87, padding: const EdgeInsets.symmetric(vertical: 17)), onPressed: () { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Invoice draft saved'))); Navigator.pop(context); }, icon: const Icon(Icons.check_rounded), label: const Text('Save invoice')),
  ]))));
}
