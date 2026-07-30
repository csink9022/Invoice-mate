import 'package:flutter_test/flutter_test.dart';
import 'package:invoice_mate/app/invoice_mate_app.dart';

void main() {
  testWidgets('renders the Invoice Mate dashboard', (tester) async {
    await tester.pumpWidget(const InvoiceMateApp());
    expect(find.text('Catalin'), findsOneWidget);
    expect(find.text('Quick actions'), findsOneWidget);
  });
}
