
import 'dart:io';

import 'package:saleapp/domain/entities/invoice.dart';

abstract class GeneratePdf {
  Future<File> call(List<Invoice> invoices, {String? singleInvoiceId});
}