import 'package:dependencies/provider/provider.dart';
import 'package:flutter/material.dart';
import 'package:saleapp/data/datasources/local_datasource.dart';
import 'package:saleapp/data/datasources/pdf_datssource.dart';
import 'package:saleapp/data/repositories/invoice_repository_impl.dart';
import 'package:saleapp/domain/usecases/add_invoice.dart';
import 'package:saleapp/domain/usecases/delete_invoice.dart';
import 'package:saleapp/domain/usecases/get_invoices.dart';
import 'package:saleapp/domain/usecases/get_store_names.dart';
import 'package:saleapp/domain/usecases/update_invoice_amount.dart';
import 'package:saleapp/presentation/pages/invoice_home_page.dart';
import 'package:saleapp/presentation/providers/invoice_notifier.dart';
void main() {
  final localDataSource = LocalDataSource.instance;
  final invoiceRepository = InvoiceRepositoryImpl(localDataSource);
  final addInvoice = AddInvoice(invoiceRepository);
  final getInvoices = GetInvoices(invoiceRepository);
  final getStoreNames = GetStoreNames(invoiceRepository);
  final updateInvoiceAmount = UpdateInvoiceAmount(invoiceRepository);
  final pdfDataSource = PdfDataSource();
  final deleteInvoice = DeleteInvoice(invoiceRepository);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => InvoiceNotifier(
            deleteInvoice: deleteInvoice,
            addInvoice: addInvoice,
            getInvoices: getInvoices,
            getStoreNames: getStoreNames,
            updateInvoiceAmount: updateInvoiceAmount,
          ),
        ),
        Provider(create: (_) => pdfDataSource),
      ],
      child: const InvoiceApp(),
    ),
  );
}

class InvoiceApp extends StatelessWidget {
  const InvoiceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Invoice App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const InvoiceHomePage(),
    );
  }
}