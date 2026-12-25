import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../models/facture.dart';

class PdfService {
  static Future<void> genererEtAfficher(Facture f) async {
    final pw.Document doc = pw.Document();

    doc.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                'FACTURE',
                style: pw.TextStyle(
                  fontSize: 28,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.blue800,
                ),
              ),
              pw.SizedBox(height: 8),
              pw.Text('N° ${f.numero}'),
              pw.Text('Date : ${f.date}'),
              pw.Divider(),
              pw.SizedBox(height: 12),
              pw.Text(
                'Maintenancier',
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
              ),
              pw.Text(f.maintenancier.nom),
              pw.Text(f.maintenancier.specialite),
              pw.Text('${f.maintenancier.quartier}, ${f.maintenancier.ville}'),
              pw.Text('Tél : +${f.maintenancier.telephone}'),
              pw.SizedBox(height: 16),
              pw.Text(
                'Client',
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
              ),
              pw.Text('${f.prenomClient} ${f.nomClient}'),
              pw.SizedBox(height: 24),
              pw.Container(
                color: PdfColors.blue50,
                padding: const pw.EdgeInsets.all(10),
                child: pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text(
                      'Prestation',
                      style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                    ),
                    pw.Text(
                      'Montant',
                      style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                    ),
                  ],
                ),
              ),
              pw.Padding(
                padding: const pw.EdgeInsets.all(10),
                child: pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text(f.prestation),
                    pw.Text('${f.montant.toStringAsFixed(0)} FCFA'),
                  ],
                ),
              ),
              pw.Divider(),
              pw.Align(
                alignment: pw.Alignment.centerRight,
                child: pw.Text(
                  'TOTAL : ${f.montant.toStringAsFixed(0)} FCFA',
                  style: pw.TextStyle(
                    fontSize: 16,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );

    await Printing.layoutPdf(onLayout: (format) async => doc.save());
  }
}