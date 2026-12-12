class InvoiceItem {
  final String description;
  final int quantity;
  final double price;

  InvoiceItem({
    required this.description,
    required this.quantity,
    required this.price,
  });

  double get total => quantity * price;
}

class Invoice {
  final String id;
  final String customerName;
  final String date;
  final List<InvoiceItem> items;
  bool isPaid;

  Invoice({
    required this.id,
    required this.customerName,
    required this.date,
    required this.items,
    this.isPaid = false,
  });

  double get grandTotal => items.fold(0, (sum, item) => sum + item.total);
}
