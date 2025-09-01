
import 'package:flutter/foundation.dart';
import 'package:saleapp/data/models/invoice_model.dart';
import 'package:saleapp/domain/entities/invoice.dart';
import 'package:saleapp/domain/usecases/add_invoice.dart';
import 'package:saleapp/domain/usecases/delete_invoice.dart';
import 'package:saleapp/domain/usecases/get_invoices.dart';
import 'package:saleapp/domain/usecases/get_store_names.dart';
import 'package:saleapp/domain/usecases/update_invoice_amount.dart';

class InvoiceNotifier with ChangeNotifier {
  final AddInvoice addInvoice;
  final GetInvoices getInvoices;
  final GetStoreNames getStoreNames;
  final UpdateInvoiceAmount updateInvoiceAmount;
  final DeleteInvoice deleteInvoice;

  List<Invoice> _invoices = [];
  List<String> _storeNames = [];

  List<Invoice> get invoices => _invoices;
  List<String> get storeNames => _storeNames;

  InvoiceNotifier({
    required this.deleteInvoice,
    required this.addInvoice,
    required this.getInvoices,
    required this.getStoreNames,
    required this.updateInvoiceAmount,
  }) {
    _loadData();
  }

  Future<void> _loadData() async {
    _invoices = await getInvoices();
    // Sort invoices by storeName
    _invoices.sort((a, b) => a.storeName.compareTo(b.storeName));
    _storeNames = await getStoreNames();
    notifyListeners();
  }

  Future<void> addOrUpdateInvoice({
    required String storeName,
    required String invoiceId,
    required double amount,
    required String date,
  }) async {
    final existingInvoice = _invoices.firstWhere(
      (invoice) => invoice.storeName == storeName && invoice.invoiceId == invoiceId,
      orElse: () => InvoiceModel(
        storeName: storeName,
        invoiceId: invoiceId,
        amount: 0,
        date: date,
      ),
    );

    if (existingInvoice.id != null) {
      final newAmount = existingInvoice.amount + amount;
      await updateInvoiceAmount(existingInvoice.id!, newAmount);
    } else {
      final newInvoice = Invoice(
        storeName: storeName,
        invoiceId: invoiceId,
        amount: amount,
        date: date,
      );
      await addInvoice(newInvoice);
    }
    await _loadData();
  }
  Future<void> deleteInvoiceById(int id) async {
    await deleteInvoice(id);
    await _loadData();
  }
}