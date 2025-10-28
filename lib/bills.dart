import 'package:flutter/material.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:pdf/pdf.dart';
import 'package:screenshot/screenshot.dart';

class Bills extends StatefulWidget {
  const Bills({super.key});

  @override
  State<Bills> createState() => _BillsState();
}

class _BillsState extends State<Bills> {
  final ScreenshotController screenshotController = ScreenshotController();
  final List<Map<String, dynamic>> tableData = [
    {
      'id': 1,
      'item': 'Notebook',
      'unit': 'Box',
      'quantity': 5,
      'rate': 100.0,
      'total': 5000.0,
    },
    {
      'id': 2,
      'item': 'Pen',
      'unit': 'Box',
      'quantity': 6,
      'rate': 80.0,
      'total': 480.0,
    },
  ];

  final double vatRate = 0.13;

  final double discountRate = 0.0;

  double get subtotal {
    return tableData.fold(0.0, (sum, item) => sum + (item['total'] as double));
  }

  double get vatAmount {
    return subtotal * vatRate;
  }

  double get discountAmount {
    return subtotal * discountRate;
  }

  double get grandTotal {
    return subtotal + vatAmount - discountAmount;
  }

  pw.Widget _kvRow(String label, String value, {bool isBold = false}) {
    final style = pw.TextStyle(
      fontSize: 12,
      fontWeight: isBold ? pw.FontWeight.bold : pw.FontWeight.normal,
    );
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: [pw.Text(label, style: style), pw.Text(value, style: style)],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 110,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Image(
              image: AssetImage('assets/images/images.png'),
              height: 40,
            ),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Universal Stationery Suppliers',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Balambu 12, kathmandu, Nepal',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
                ),
                Text(
                  'Email:universal@stationary.com',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
                ),
                Text(
                  'Phone: 01-2345678, 9801234567',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
                ),
                Text(
                  'www.universalstationery.com',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
                ),
              ],
            ),
          ],
        ),
      ),
      body: Screenshot(
        controller: screenshotController,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  RichText(
                    text: const TextSpan(
                      children: [
                        TextSpan(
                          text: 'Bill no.:',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        TextSpan(
                          text: '  Q-00123-2025',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.normal,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  RichText(
                    text: const TextSpan(
                      children: [
                        TextSpan(
                          text: 'Date:',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        TextSpan(
                          text: '  2024-06-15',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.normal,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: RichText(
                      text: const TextSpan(
                        children: [
                          TextSpan(
                            text: 'Bill to:',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          TextSpan(
                            text: ' Prince (9808706522)',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.normal,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  RichText(
                    text: const TextSpan(
                      children: [
                        TextSpan(
                          text: 'Customer ID:',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        TextSpan(
                          text: ' 12365478',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.normal,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  border: TableBorder.all(),
                  columns: const [
                    DataColumn(label: Text('#')),
                    DataColumn(label: Text('Item')),
                    DataColumn(label: Text('Unit')),
                    DataColumn(label: Text('Quantity')),
                    DataColumn(label: Text('Rate(Rs)')),
                    DataColumn(label: Text('Total Rs.')),
                  ],
                  rows:
                      tableData.map((item) {
                        return DataRow(
                          cells: [
                            DataCell(Text(item['id'].toString())),
                            DataCell(Text(item['item'])),
                            DataCell(Text(item['unit'])),
                            DataCell(Text(item['quantity'].toString())),
                            DataCell(Text(item['rate'].toString())),
                            DataCell(Text(item['total'].toString())),
                          ],
                        );
                      }).toList(),
                ),
              ),
              SizedBox(height: 20),
              Align(
                alignment: Alignment.centerLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Subtotal: ',
                          style: TextStyle(fontSize: 16),
                        ),
                        Text(
                          'Rs. ${subtotal.toStringAsFixed(2)}',
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    const Divider(thickness: 1, color: Colors.grey),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'VAT (${(vatRate * 100).toInt()}%):',
                          style: const TextStyle(fontSize: 16),
                        ),
                        Text(
                          'Rs. ${vatAmount.toStringAsFixed(2)}',
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    const Divider(thickness: 1, color: Colors.grey),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Discount (${(discountRate * 100).toInt()}%):',
                          style: const TextStyle(fontSize: 16),
                        ),
                        Text(
                          'Rs. ${discountAmount.toStringAsFixed(2)}',
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    const Divider(thickness: 1, color: Colors.grey),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Grand Total:',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Rs. ${grandTotal.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const Divider(thickness: 1, color: Colors.grey),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text.rich(
                    TextSpan(
                      children: [
                        const TextSpan(
                          text: 'By: ',
                          style: TextStyle(fontSize: 16),
                        ),
                        TextSpan(
                          text: 'Sanjeev Shrestha',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: const Color.fromARGB(255, 8, 8, 8),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text(
                    'Thank you for shopping with us!',
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text(
                      'We hope our stationery adds spark to your creativity!',
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
              FloatingActionButton(
                onPressed: () async {
                  final pdf = pw.Document();

                  pw.ImageProvider? logo;
                  try {
                    final assetLogo = await imageFromAssetBundle(
                      'assets/images/images.png',
                    );
                    logo = assetLogo;
                  } catch (_) {
                    logo = null;
                  }

                  final headers = [
                    '#',
                    'Item',
                    'Unit',
                    'Quantity',
                    'Rate(Rs)',
                    'Total Rs.',
                  ];
                  final dataRows =
                      tableData
                          .map(
                            (item) => [
                              item['id'].toString(),
                              item['item'].toString(),
                              item['unit'].toString(),
                              item['quantity'].toString(),
                              (item['rate'] as double).toStringAsFixed(2),
                              (item['total'] as double).toStringAsFixed(2),
                            ],
                          )
                          .toList();

                  pdf.addPage(
                    pw.MultiPage(
                      pageFormat: PdfPageFormat.a4.landscape,
                      margin: const pw.EdgeInsets.all(20),
                      build:
                          (context) => [
                            pw.Row(
                              mainAxisAlignment:
                                  pw.MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: pw.CrossAxisAlignment.center,
                              children: [
                                if (logo != null) pw.Image(logo, height: 40),
                                pw.Column(
                                  crossAxisAlignment: pw.CrossAxisAlignment.end,
                                  children: [
                                    pw.Text(
                                      'Universal Stationery Suppliers',
                                      style: pw.TextStyle(
                                        fontSize: 20,
                                        fontWeight: pw.FontWeight.bold,
                                      ),
                                    ),
                                    pw.Text('Balambu 12, kathmandu, Nepal'),
                                    pw.Text('Email: universal@stationary.com'),
                                    pw.Text('Phone: 01-2345678, 9801234567'),
                                    pw.Text('www.universalstationery.com'),
                                  ],
                                ),
                              ],
                            ),
                            pw.SizedBox(height: 16),
                            pw.Row(
                              mainAxisAlignment:
                                  pw.MainAxisAlignment.spaceBetween,
                              children: [
                                pw.RichText(
                                  text: pw.TextSpan(
                                    children: [
                                      pw.TextSpan(
                                        text: 'Bill no.: ',
                                        style: pw.TextStyle(
                                          fontSize: 14,
                                          fontWeight: pw.FontWeight.bold,
                                        ),
                                      ),
                                      const pw.TextSpan(
                                        text: 'Q-00123-2025',
                                        style: pw.TextStyle(fontSize: 14),
                                      ),
                                    ],
                                  ),
                                ),
                                pw.RichText(
                                  text: pw.TextSpan(
                                    children: [
                                      pw.TextSpan(
                                        text: 'Date: ',
                                        style: pw.TextStyle(
                                          fontSize: 14,
                                          fontWeight: pw.FontWeight.bold,
                                        ),
                                      ),
                                      const pw.TextSpan(
                                        text: '2024-06-15',
                                        style: pw.TextStyle(fontSize: 14),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            pw.SizedBox(height: 12),
                            pw.Row(
                              mainAxisAlignment:
                                  pw.MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              children: [
                                pw.Expanded(
                                  child: pw.RichText(
                                    text: pw.TextSpan(
                                      children: [
                                        pw.TextSpan(
                                          text: 'Bill to: ',
                                          style: pw.TextStyle(
                                            fontSize: 14,
                                            fontWeight: pw.FontWeight.bold,
                                          ),
                                        ),
                                        const pw.TextSpan(
                                          text: 'Prince (9808706522)',
                                          style: pw.TextStyle(fontSize: 14),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                pw.SizedBox(width: 16),
                                pw.RichText(
                                  text: pw.TextSpan(
                                    children: [
                                      pw.TextSpan(
                                        text: 'Customer ID: ',
                                        style: pw.TextStyle(
                                          fontSize: 14,
                                          fontWeight: pw.FontWeight.bold,
                                        ),
                                      ),
                                      const pw.TextSpan(
                                        text: '12365478',
                                        style: pw.TextStyle(fontSize: 14),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            pw.SizedBox(height: 16),
                            pw.Table.fromTextArray(
                              headers: headers,
                              data: dataRows,
                              headerStyle: pw.TextStyle(
                                fontWeight: pw.FontWeight.bold,
                              ),
                              headerDecoration: const pw.BoxDecoration(
                                color: PdfColors.grey300,
                              ),
                              cellAlignment: pw.Alignment.centerLeft,
                              border: pw.TableBorder.all(
                                color: PdfColors.grey600,
                                width: 0.5,
                              ),
                              cellStyle: const pw.TextStyle(fontSize: 10),
                            ),
                            pw.SizedBox(height: 16),
                            pw.Column(
                              crossAxisAlignment: pw.CrossAxisAlignment.stretch,
                              children: [
                                _kvRow(
                                  'Subtotal:',
                                  'Rs. ${subtotal.toStringAsFixed(2)}',
                                ),
                                pw.Divider(),
                                _kvRow(
                                  'VAT (${(vatRate * 100).toInt()}%):',
                                  'Rs. ${vatAmount.toStringAsFixed(2)}',
                                ),
                                pw.Divider(),
                                _kvRow(
                                  'Discount (${(discountRate * 100).toInt()}%):',
                                  'Rs. ${discountAmount.toStringAsFixed(2)}',
                                ),
                                pw.Divider(),
                                _kvRow(
                                  'Grand Total:',
                                  'Rs. ${grandTotal.toStringAsFixed(2)}',
                                  isBold: true,
                                ),
                              ],
                            ),
                            pw.SizedBox(height: 24),
                            pw.Center(
                              child: pw.RichText(
                                text: pw.TextSpan(
                                  children: [
                                    const pw.TextSpan(
                                      text: 'By: ',
                                      style: pw.TextStyle(fontSize: 12),
                                    ),
                                    pw.TextSpan(
                                      text: 'Sanjeev Shrestha',
                                      style: pw.TextStyle(
                                        fontSize: 12,
                                        fontWeight: pw.FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            pw.SizedBox(height: 8),
                            pw.Center(
                              child: pw.Text(
                                'Thank you for shopping with us!',
                                style: const pw.TextStyle(fontSize: 12),
                              ),
                            ),
                            pw.Center(
                              child: pw.Text(
                                'We hope our stationery adds spark to your creativity!',
                                style: const pw.TextStyle(fontSize: 12),
                              ),
                            ),
                          ],
                    ),
                  );

                  await Printing.layoutPdf(
                    onLayout: (PdfPageFormat format) async => pdf.save(),
                  );
                },
                child: const Icon(Icons.picture_as_pdf),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
