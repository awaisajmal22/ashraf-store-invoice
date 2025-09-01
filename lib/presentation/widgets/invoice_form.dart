import 'package:dependencies/intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:saleapp/presentation/providers/invoice_notifier.dart';

class InvoiceForm extends StatefulWidget {
  final InvoiceNotifier invoiceNotifier;

  const InvoiceForm({super.key, required this.invoiceNotifier});

  @override
  _InvoiceFormState createState() => _InvoiceFormState();
}

class _InvoiceFormState extends State<InvoiceForm> {
  final _formKey = GlobalKey<FormState>();
  final _storeNameController = TextEditingController();
  final _invoiceIdController = TextEditingController();
  final _amountController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  String? _selectedStoreName;

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _clearStoreName() {
    setState(() {
      _selectedStoreName = null;
      _storeNameController.clear();
    });
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final storeName = _selectedStoreName ?? _storeNameController.text;
      final invoiceId = _invoiceIdController.text;
      final amount = double.parse(_amountController.text);
      final date = DateFormat('yyyy-MM-dd').format(_selectedDate);

      widget.invoiceNotifier.addOrUpdateInvoice(
        storeName: storeName,
        invoiceId: invoiceId,
        amount: amount,
        date: date,
      );

      _invoiceIdController.clear();
      _storeNameController.clear();
      _amountController.clear();
      setState(() {
        _selectedDate = DateTime.now();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _selectedStoreName,
                    hint: const Text('Select Store Name'),
                    items:
                        widget.invoiceNotifier.storeNames
                            .map(
                              (name) => DropdownMenuItem(
                                value: name,
                                child: Text(name),
                              ),
                            )
                            .toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedStoreName = value;
                        if (value != null) {
                          _storeNameController.clear();
                        }
                      });
                    },
                    validator: (value) {
                      if (value == null && _storeNameController.text.isEmpty) {
                        return 'Please select or enter a store name';
                      }
                      return null;
                    },
                    isExpanded: true,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.clear),
                  tooltip: 'Clear Store Name',
                  onPressed: _clearStoreName,
                ),
              ],
            ),
            TextFormField(
              controller: _storeNameController,
              decoration: const InputDecoration(
                labelText: 'Or Enter New Store Name',
              ),
              enabled: _selectedStoreName == null,
              validator: (value) {
                if (_selectedStoreName == null &&
                    (value == null || value.isEmpty)) {
                  return 'Please enter a store name';
                }
                return null;
              },
            ),
            TextFormField(
              controller: _invoiceIdController,
              decoration: const InputDecoration(labelText: 'Invoice ID'),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter an invoice ID';
                }
                return null;
              },
            ),
            TextFormField(
              controller: _amountController,
              decoration: const InputDecoration(labelText: 'Amount'),
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter an amount';
                }
                if (double.tryParse(value) == null) {
                  return 'Please enter a valid number';
                }
                return null;
              },
            ),
            ListTile(
              title: Text(
                'Date: ${DateFormat('yyyy-MM-dd').format(_selectedDate)}',
              ),
              trailing: const Icon(Icons.calendar_today),
              onTap: () => _selectDate(context),
            ),
            ElevatedButton(
              onPressed: _submitForm,
              child: const Text('Add/Update Invoice'),
            ),
          ],
        ),
      ),
    );
  }
}
