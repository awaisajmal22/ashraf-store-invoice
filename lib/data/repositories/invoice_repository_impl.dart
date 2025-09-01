
import 'package:saleapp/data/datasources/local_datasource.dart';
import 'package:saleapp/data/models/invoice_model.dart';
import 'package:saleapp/domain/entities/invoice.dart';
import 'package:saleapp/domain/repositories/invoice_repository.dart';

class InvoiceRepositoryImpl implements InvoiceRepository {
  final LocalDataSource localDataSource;

  InvoiceRepositoryImpl(this.localDataSource);

  @override
  Future<void> addInvoice(Invoice invoice) async {
    final invoiceModel = InvoiceModel(
      id: invoice.id,
      storeName: invoice.storeName,
      invoiceId: invoice.invoiceId,
      amount: invoice.amount,
      date: invoice.date,
    );
    await localDataSource.insertInvoice(invoiceModel);
  }

  @override
  Future<List<Invoice>> getInvoices() async {
    final invoiceModels = await localDataSource.getInvoices();
    return invoiceModels;
  }

  @override
  Future<List<String>> getStoreNames() async {
    return await localDataSource.getStoreNames();
  }

  @override
  Future<void> updateInvoiceAmount(int id, double newAmount) async {
    await localDataSource.updateInvoiceAmount(id, newAmount);
  }
  @override
  Future<void> deleteInvoice(int id) async {
    await localDataSource.deleteInvoice(id);
  }
}