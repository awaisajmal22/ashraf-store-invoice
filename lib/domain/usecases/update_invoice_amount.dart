import '../repositories/invoice_repository.dart';

class UpdateInvoiceAmount {
  final InvoiceRepository repository;

  UpdateInvoiceAmount(this.repository);

  Future<void> call(int id, double newAmount) async {
    await repository.updateInvoiceAmount(id, newAmount);
  }
}