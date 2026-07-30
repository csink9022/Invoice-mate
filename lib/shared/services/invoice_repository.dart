import '../models/client.dart';
import '../models/expense.dart';
import '../models/invoice.dart';

class InvoiceRepository {
  const InvoiceRepository();

  List<Invoice> get invoices => [
        Invoice(number: 'INV-2026-042', clientName: 'Northstar Studio', amount: 2450, dueDate: DateTime(2026, 7, 31), status: InvoiceStatus.pending),
        Invoice(number: 'INV-2026-041', clientName: 'Mira Collective', amount: 1800, dueDate: DateTime(2026, 7, 22), status: InvoiceStatus.paid),
        Invoice(number: 'INV-2026-040', clientName: 'Borough & Co.', amount: 960, dueDate: DateTime(2026, 7, 18), status: InvoiceStatus.overdue),
      ];

  List<Client> get clients => const [
        Client(name: 'Amelia Stone', email: 'amelia@northstar.studio', company: 'Northstar Studio', outstandingBalance: 2450),
        Client(name: 'Jon Bell', email: 'jon@miracollective.com', company: 'Mira Collective', outstandingBalance: 0),
        Client(name: 'Sofia Cruz', email: 'sofia@boroughco.com', company: 'Borough & Co.', outstandingBalance: 960),
      ];

  List<Expense> get expenses => [
        Expense(title: 'Creative Cloud', category: 'Software', amount: 59.99, date: DateTime(2026, 7, 28)),
        Expense(title: 'Client lunch', category: 'Meals', amount: 84.50, date: DateTime(2026, 7, 25)),
        Expense(title: 'Domain renewal', category: 'Business', amount: 18, date: DateTime(2026, 7, 20)),
      ];
}
