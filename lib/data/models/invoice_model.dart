
import 'package:saleapp/domain/entities/invoice.dart';

class InvoiceModel extends Invoice {
  InvoiceModel({
    int? id,
    required String storeName,
    required String invoiceId,
    required double amount,
    required String date,
  }) : super(id: id, storeName: storeName, invoiceId: invoiceId, amount: amount, date: date);

  factory InvoiceModel.fromMap(Map<String, dynamic> map) {
    return InvoiceModel(
      id: map['id'] as int?,
      storeName: map['storeName'] as String,
      invoiceId: map['invoiceId'] as String,
      amount: map['amount'] as double,
      date: map['date'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'storeName': storeName,
      'invoiceId': invoiceId,
      'amount': amount,
      'date': date,
    };
  }
}