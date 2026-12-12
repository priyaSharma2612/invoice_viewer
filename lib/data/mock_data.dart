import '../models/invoice_model.dart';

List<Invoice> getMockInvoices() {
  return [
    Invoice(
      id: "INV-001",
      customerName: "Rahul Sharma",
      date: "12 Dec 2026",
      items: [
        InvoiceItem(description: "Wireless Mouse", quantity: 2, price: 500.0),
        InvoiceItem(description: "Keyboard", quantity: 1, price: 1200.0),
      ],
    ),
    Invoice(
      id: "INV-002",
      customerName: "Priya Singh",
      date: "11 Dec 2026",
      items: [
        InvoiceItem(description: "Monitor", quantity: 1, price: 8000.0),
        InvoiceItem(description: "HDMI Cable", quantity: 1, price: 300.0),
      ],
    ),
    Invoice(
      id: "INV-003",
      customerName: "Amit Patel",
      date: "10 Dec 2026",
      items: [
        InvoiceItem(description: "Office Chair", quantity: 1, price: 4500.0),
      ],
    ),
  ];
}
