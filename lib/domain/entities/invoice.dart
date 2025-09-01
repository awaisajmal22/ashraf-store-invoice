class Invoice {
  final int? id;
  final String storeName;
  final String invoiceId;
  final double amount;
  final String date;

  Invoice({
    this.id,
    required this.storeName,
    required this.invoiceId,
    required this.amount,
    required this.date,
  });
}