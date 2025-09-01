import '../repositories/invoice_repository.dart';

class GetStoreNames {
  final InvoiceRepository repository;

  GetStoreNames(this.repository);

  Future<List<String>> call() async {
    return await repository.getStoreNames();
  }
}