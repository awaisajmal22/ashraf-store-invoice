import 'package:saleapp/domain/repositories/invoice_repository.dart';

 class DeleteInvoice {
  final InvoiceRepository repository;

  DeleteInvoice(this.repository);
  Future<void> call(int id)async{
await repository.deleteInvoice(id);
  }
}