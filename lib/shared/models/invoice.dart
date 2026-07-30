enum InvoiceStatus { paid, pending, overdue }

class Invoice {
  const Invoice({required this.number, required this.clientName, required this.amount, required this.dueDate, required this.status});

  final String number;
  final String clientName;
  final double amount;
  final DateTime dueDate;
  final InvoiceStatus status;
}
