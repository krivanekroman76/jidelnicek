import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../core/utils/number_utils.dart';
import 'recipe.dart';

/// Pure service builder for generating professional cooking recipe PDFs.
abstract final class RecipePdfBuilder {
  static Future<Uint8List> buildPdf(
    List<Recipe> recipes, {
    int? servings,
    bool includePhoto = true,
  }) async {
    final pdf = pw.Document();

    pw.Font regularFont;
    pw.Font boldFont;
    try {
      final regData = await rootBundle.load('assets/fonts/Roboto-Regular.ttf');
      final boldData = await rootBundle.load('assets/fonts/Roboto-Bold.ttf');
      regularFont = pw.Font.ttf(regData);
      boldFont = pw.Font.ttf(boldData);
    } catch (_) {
      regularFont = pw.Font.helvetica();
      boldFont = pw.Font.helveticaBold();
    }

    final theme = pw.ThemeData.withFont(
      base: regularFont,
      bold: boldFont,
    );

    for (final recipe in recipes) {
      final effectiveServings = servings ?? (recipe.servings > 0 ? recipe.servings : 4);
      final scalingFactor = effectiveServings / (recipe.servings > 0 ? recipe.servings : 4);
      final totalMinutes = recipe.totalMinutes;

      final groupedIngredients = <String?, List<dynamic>>{};
      for (final ing in recipe.ingredients) {
        groupedIngredients.putIfAbsent(ing.group, () => []).add(ing);
      }

      pdf.addPage(
        pw.MultiPage(
          theme: theme,
          pageFormat: PdfPageFormat.a4,
          margin: const pw.EdgeInsets.all(32),
          footer: (context) => pw.Container(
            alignment: pw.Alignment.centerRight,
            margin: const pw.EdgeInsets.only(top: 16),
            child: pw.Text(
              'Jídelníček • Strana ${context.pageNumber} / ${context.pagesCount}',
              style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
            ),
          ),
          build: (context) => [
            pw.Text(
              recipe.title,
              style: pw.TextStyle(
                fontSize: 22,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.indigo900,
              ),
            ),
            pw.SizedBox(height: 8),
            if (recipe.description.trim().isNotEmpty) ...[
              pw.Text(
                recipe.description,
                style: const pw.TextStyle(fontSize: 11, color: PdfColors.grey800),
              ),
              pw.SizedBox(height: 12),
            ],
            pw.Row(
              children: [
                _buildMetaChip('Porce: $effectiveServings'),
                if (recipe.prepMinutes > 0) ...[
                  pw.SizedBox(width: 8),
                  _buildMetaChip('Příprava: ${recipe.prepMinutes} min'),
                ],
                if (recipe.cookMinutes > 0) ...[
                  pw.SizedBox(width: 8),
                  _buildMetaChip('Vaření: ${recipe.cookMinutes} min'),
                ],
                if (totalMinutes > 0) ...[
                  pw.SizedBox(width: 8),
                  _buildMetaChip('Celkem: $totalMinutes min'),
                ],
              ],
            ),
            pw.SizedBox(height: 16),
            pw.Divider(color: PdfColors.indigo200),
            pw.SizedBox(height: 12),
            pw.Text(
              'Suroviny',
              style: pw.TextStyle(
                fontSize: 14,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.indigo800,
              ),
            ),
            pw.SizedBox(height: 6),
            for (final entry in groupedIngredients.entries) ...[
              if (entry.key != null && entry.key!.trim().isNotEmpty) ...[
                pw.Padding(
                  padding: const pw.EdgeInsets.only(top: 6, bottom: 2),
                  child: pw.Text(
                    entry.key!,
                    style: pw.TextStyle(
                      fontSize: 11,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.grey700,
                    ),
                  ),
                ),
              ],
              for (final ing in entry.value) ...[
                pw.Padding(
                  padding: const pw.EdgeInsets.symmetric(vertical: 3),
                  child: pw.Row(
                    children: [
                      pw.Container(
                        width: 10,
                        height: 10,
                        decoration: pw.BoxDecoration(
                          border: pw.Border.all(color: PdfColors.grey600, width: 1),
                        ),
                      ),
                      pw.SizedBox(width: 8),
                      pw.Expanded(
                        child: pw.Text(
                          ing.name,
                          style: const pw.TextStyle(fontSize: 11),
                        ),
                      ),
                      pw.Text(
                        '${NumberUtils.formatAmount(ing.amount * scalingFactor)} ${ing.unit.label}',
                        style: pw.TextStyle(
                          fontSize: 11,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
            pw.SizedBox(height: 16),
            pw.Divider(color: PdfColors.indigo200),
            pw.SizedBox(height: 12),
            pw.Text(
              'Postup přípravy',
              style: pw.TextStyle(
                fontSize: 14,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.indigo800,
              ),
            ),
            pw.SizedBox(height: 6),
            for (var i = 0; i < recipe.steps.length; i++) ...[
              pw.Padding(
                padding: const pw.EdgeInsets.symmetric(vertical: 4),
                child: pw.Row(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.SizedBox(
                      width: 20,
                      child: pw.Text(
                        '${i + 1}.',
                        style: pw.TextStyle(
                          fontSize: 11,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.indigo700,
                        ),
                      ),
                    ),
                    pw.Expanded(
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                            recipe.steps[i].text,
                            style: const pw.TextStyle(fontSize: 11),
                          ),
                          if (recipe.steps[i].timerMinutes != null) ...[
                            pw.SizedBox(height: 2),
                            pw.Text(
                              '(${recipe.steps[i].timerMinutes} min)',
                              style: pw.TextStyle(
                                fontSize: 10,
                                fontStyle: pw.FontStyle.italic,
                                color: PdfColors.indigo600,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      );
    }

    return pdf.save();
  }

  static pw.Widget _buildMetaChip(String text) {
    return pw.Container(
      padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: const pw.BoxDecoration(
        color: PdfColors.indigo50,
        borderRadius: pw.BorderRadius.all(pw.Radius.circular(4)),
      ),
      child: pw.Text(
        text,
        style: const pw.TextStyle(fontSize: 10, color: PdfColors.indigo900),
      ),
    );
  }
}
