
import 'dart:io';

import 'package:saleapp/domain/entities/invoice.dart';
import 'package:saleapp/domain/usecases/generate_pdf.dart';
import 'package:dependencies/path_provider/path_provider.dart';
import 'package:dependencies/permission_handler/permission_handler.dart';
import 'package:dependencies/path_provider/path_provider.dart' as path_provider;
import 'package:dependencies/pdf/pdf.dart' as pw;
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:permission_handler/permission_handler.dart';
import '../../domain/entities/invoice.dart';
import '../../domain/usecases/generate_pdf.dart';

class PdfDataSource implements GeneratePdf {
  @override
  Future<File> call(List<Invoice> invoices, {String? singleInvoiceId}) async {
    final pdf = pw.Document();

    // Filter invoices if singleInvoiceId is provided
    final filteredInvoices = singleInvoiceId != null
        ? invoices.where((invoice) => invoice.invoiceId == singleInvoiceId).toList()
        : invoices;

    // Calculate total amount
    final totalAmount = filteredInvoices.fold<double>(
      0.0,
      (sum, invoice) => sum + invoice.amount,
    );

    // Create PDF content
    pdf.addPage(
      pw.MultiPage(
        build: (pw.Context context) => [
          pw.Header(level: 0, child: pw.Text('Ashraf Super Store')),
          pw.Table.fromTextArray(
            headers: ['Store Name', 'Invoice ID', 'Amount', 'Date'],
            data: [
              ...filteredInvoices.map((invoice) => [
                    invoice.storeName,
                    invoice.invoiceId,
                    '\$${invoice.amount.toStringAsFixed(2)}',
                    invoice.date,
                  ]),
              // Add total row with bold styling
              [
                pw.Text('Total', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                '',
                pw.Text('\$${totalAmount.toStringAsFixed(2)}',
                    style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                '',
              ],
            ],
            headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
            cellAlignment: pw.Alignment.centerLeft,
            cellStyle: const pw.TextStyle(fontSize: 12),
          ),
        ],
      ),
    );

    // Save PDF to storage
    Directory? dir;
    if (Platform.isAndroid) {
      // Request granular permissions for Android 13+ (API 33+)
      final permissions = [
        Permission.storage, // For older Android versions
        Permission.photos, // For Android 13+
        Permission.videos,
        Permission.audio,
      ];
      bool granted = true;
      for (var permission in permissions) {
        if (await permission.isDenied) {
          final status = await permission.request();
          if (!status.isGranted) {
            granted = false;
          }
        }
      }

      // Use external storage if permissions are granted, otherwise fallback to documents directory
      dir = granted
          ? await getExternalStorageDirectory()
          : await getApplicationDocumentsDirectory();
    } else {
      // iOS: Use documents directory (no permissions needed)
      dir = await getApplicationDocumentsDirectory();
    }

    final file = File('${dir!.path}/invoices_${DateTime.now().millisecondsSinceEpoch}.pdf');
    await file.writeAsBytes(await pdf.save());

    return file;
  }
}