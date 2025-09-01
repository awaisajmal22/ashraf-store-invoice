
import 'package:dependencies/open_file/open_file.dart';
import 'package:dependencies/provider/provider.dart';
import 'package:dependencies/share_plus/share_plus.dart';
import 'package:flutter/material.dart';
import 'package:saleapp/data/datasources/pdf_datssource.dart';
import 'package:saleapp/domain/entities/invoice.dart';
import 'package:saleapp/presentation/providers/invoice_notifier.dart';
class InvoiceList extends StatelessWidget {
  final List<Invoice> invoices;

  const InvoiceList({super.key, required this.invoices});

  

  
  Future<void> _deleteInvoice(BuildContext context, int id) async {
    final invoiceNotifier = Provider.of<InvoiceNotifier>(context, listen: false);
    await invoiceNotifier.deleteInvoiceById(id);
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        itemCount: invoices.length,
        itemBuilder: (context, index) {
          final invoice = invoices[index];
          return ListTile(
            title: Text('${invoice.storeName} - ${invoice.invoiceId}'),
            subtitle: Text('Amount: \$${invoice.amount.toStringAsFixed(2)}\nDate: ${invoice.date}'),
            trailing:
               
               
                IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: invoice.id != null
                      ? () => _deleteInvoice(context, invoice.id!)
                      : null,
                  tooltip: 'Delete Invoice',
                ),
              
          );
        },
      ),
    );
  }
}