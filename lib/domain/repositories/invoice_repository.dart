import 'package:saleapp/domain/entities/invoice.dart';

abstract class InvoiceRepository {
  Future<void> addInvoice(Invoice invoice);
  Future<List<Invoice>> getInvoices();
  Future<List<String>> getStoreNames();
  Future<void> updateInvoiceAmount(int id, double newAmount);
   Future<void> deleteInvoice(int id);
}