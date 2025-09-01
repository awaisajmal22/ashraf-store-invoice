import 'package:dependencies/open_file/open_file.dart';
import 'package:dependencies/provider/provider.dart';
import 'package:dependencies/share_plus/share_plus.dart';
import 'package:flutter/material.dart';
import 'package:saleapp/data/datasources/pdf_datssource.dart';
import 'package:saleapp/domain/entities/invoice.dart';
import 'package:saleapp/presentation/providers/invoice_notifier.dart';
import 'package:saleapp/presentation/widgets/invoice_form.dart';
import 'package:saleapp/presentation/widgets/invoice_list.dart';

class InvoiceHomePage extends StatelessWidget {
  const InvoiceHomePage({super.key});

  Future<void> _handlePdfAction(
    BuildContext context,
    PdfDataSource pdfDataSource,
    List<Invoice> invoices,
    String action,
  ) async {
    try {
      final file = await pdfDataSource(invoices);
      if (action == 'view') {
        await OpenFile.open(file.path);
      } else if (action == 'share') {
        await Share.shareXFiles([XFile(file.path)], text: 'Invoice PDF');
      } else if (action == 'download') {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('PDF downloaded to ${file.path}')),
        );
      }
    } catch (e) {
      print(e.toString());
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final invoiceNotifier = Provider.of<InvoiceNotifier>(context);
    final pdfDataSource = Provider.of<PdfDataSource>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Invoice App'),
        actions: [
          IconButton(
            icon: const Icon(Icons.picture_as_pdf),
            tooltip: 'View All Invoices PDF',
            onPressed:
                () => _handlePdfAction(
                  context,
                  pdfDataSource,
                  invoiceNotifier.invoices,
                  'view',
                ),
          ),
          IconButton(
            icon: const Icon(Icons.share),
            tooltip: 'Share All Invoices PDF',
            onPressed:
                () => _handlePdfAction(
                  context,
                  pdfDataSource,
                  invoiceNotifier.invoices,
                  'share',
                ),
          ),
          IconButton(
            icon: const Icon(Icons.download),
            tooltip: 'Download All Invoices PDF',
            onPressed:
                () => _handlePdfAction(
                  context,
                  pdfDataSource,
                  invoiceNotifier.invoices,
                  'download',
                ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed:
            () => _handlePdfAction(
              context,
              pdfDataSource,
              invoiceNotifier.invoices,
              'view',
            ),
        tooltip: 'View PDF',
        child: const Icon(Icons.picture_as_pdf),
      ),
      body: Column(
        children: [
          InvoiceForm(invoiceNotifier: invoiceNotifier),
          Expanded(child: InvoiceList(invoices: invoiceNotifier.invoices)),
        ],
      ),
    );
  }
}
