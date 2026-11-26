import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_math_fork/flutter_math.dart';
import '../models/models.dart';
import '../theme/navdeck_theme.dart';

/// Renders structured [ContentBlock] lists including inline `$...$` LaTeX math,
/// standalone display math formulas, Unicode/Hindi paragraphs, MCQ options,
/// subparts, tables, and local diagram images without horizontal overflow.
class QuestionBlockRenderer extends StatelessWidget {
  final List<ContentBlock> blocks;
  final double fontSize;

  const QuestionBlockRenderer({
    super.key,
    required this.blocks,
    this.fontSize = 16.0,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < blocks.length; i++) ...[
          _buildSingleBlock(context, blocks[i]),
          if (i < blocks.length - 1) const SizedBox(height: 12),
        ],
      ],
    );
  }

  Widget _buildSingleBlock(BuildContext context, ContentBlock block) {
    switch (block.type) {
      case 'math':
        return _buildDisplayMath(context, block.latex ?? block.text ?? '');
      case 'options':
        return _buildOptions(context, block.options ?? const []);
      case 'subparts':
        return _buildSubparts(context, block.subparts ?? const []);
      case 'list':
        return _buildList(context, block.items ?? const [], block.ordered);
      case 'table':
        return _buildTable(context, block.headers ?? const [], block.rows ?? const []);
      case 'image':
        return _buildImageBlock(context, block.assetPath, block.caption);
      case 'paragraph':
      default:
        return MathTextParagraph(
          text: block.text ?? block.latex ?? '',
          fontSize: fontSize,
        );
    }
  }

  Widget _buildDisplayMath(BuildContext context, String latex) {
    final cleaned = latex.trim().replaceAll(RegExp(r'^\$\$|\$\$$'), '');
    if (cleaned.isEmpty) return const SizedBox.shrink();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? NavDeckColors.darkCardAlt : NavDeckColors.warmCardAlt,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? NavDeckColors.darkBorder : NavDeckColors.borderSubtle,
        ),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Math.tex(
          cleaned,
          mathStyle: MathStyle.display,
          textStyle: TextStyle(
            fontSize: fontSize + 1,
            color: isDark ? NavDeckColors.darkInk : NavDeckColors.inkDark,
          ),
          onErrorFallback: (err) => SelectableText(
            cleaned,
            style: TextStyle(
              fontFamily: 'monospace',
              fontSize: fontSize,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOptions(BuildContext context, List<Map<String, String>> options) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: options.map((opt) {
        final key = opt['key'] ?? '';
        final text = opt['text'] ?? '';
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: isDark ? NavDeckColors.darkCardAlt : NavDeckColors.creamBg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isDark ? NavDeckColors.darkBorder : NavDeckColors.borderSubtle,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 28,
                height: 28,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: NavDeckColors.lavenderSoft,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  key,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                    color: NavDeckColors.lavender,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 3),
                  child: MathTextParagraph(
                    text: text,
                    fontSize: fontSize - 0.5,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSubparts(BuildContext context, List<Map<String, String>> subparts) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: subparts.map((sp) {
        final label = sp['label'] ?? '•';
        final text = sp['text'] ?? '';
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: NavDeckColors.sageSoft,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  label,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                    color: NavDeckColors.sageGreen,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: MathTextParagraph(
                  text: text,
                  fontSize: fontSize - 0.5,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildList(BuildContext context, List<String> items, bool ordered) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < items.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ordered ? '${i + 1}. ' : '• ',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: fontSize,
                  ),
                ),
                Expanded(
                  child: MathTextParagraph(
                    text: items[i],
                    fontSize: fontSize,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildTable(
    BuildContext context,
    List<String> headers,
    List<List<String>> rows,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colCount = headers.isNotEmpty
        ? headers.length
        : (rows.isNotEmpty ? rows.first.length : 0);
    if (colCount == 0) return const SizedBox.shrink();

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDark ? NavDeckColors.darkBorder : NavDeckColors.borderSubtle,
          ),
        ),
        child: DataTable(
          headingRowHeight: 40,
          dataRowMinHeight: 36,
          dataRowMaxHeight: 52,
          columnSpacing: 18,
          headingRowColor: WidgetStateProperty.all(
            isDark ? NavDeckColors.darkCardAlt : NavDeckColors.warmCardAlt,
          ),
          columns: [
            for (var c = 0; c < colCount; c++)
              DataColumn(
                label: Text(
                  c < headers.length ? headers[c] : 'Col ${c + 1}',
                  style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                ),
              ),
          ],
          rows: rows.map((r) {
            return DataRow(
              cells: [
                for (var c = 0; c < colCount; c++)
                  DataCell(
                    Text(
                      c < r.length ? r[c] : '',
                      style: const TextStyle(fontSize: 13),
                    ),
                  ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildImageBlock(BuildContext context, String? assetPath, String? caption) {
    if (assetPath == null || assetPath.trim().isEmpty) {
      return const SizedBox.shrink();
    }
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final file = File(assetPath);
    final isBundledFlutterAsset = assetPath.startsWith('assets/');

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isDark ? NavDeckColors.darkCardAlt : NavDeckColors.warmCardAlt,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isDark ? NavDeckColors.darkBorder : NavDeckColors.borderSubtle,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: file.existsSync()
                ? Image.file(
                    file,
                    fit: BoxFit.contain,
                    cacheWidth: 900,
                    errorBuilder: (ctx, err, st) => _missingAssetFallback(assetPath),
                  )
                : isBundledFlutterAsset
                    ? Image.asset(
                        assetPath,
                        fit: BoxFit.contain,
                        cacheWidth: 900,
                        errorBuilder: (ctx, err, st) =>
                            _missingAssetFallback(assetPath),
                      )
                    : _missingAssetFallback(assetPath),
          ),
          if (caption != null && caption.trim().isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              caption,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12.5,
                fontStyle: FontStyle.italic,
                color: isDark ? NavDeckColors.darkInkMuted : NavDeckColors.inkMuted,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _missingAssetFallback(String path) {
    return Container(
      padding: const EdgeInsets.all(16),
      alignment: Alignment.center,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.image_not_supported_outlined, size: 20, color: NavDeckColors.inkMuted),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              'Diagram asset not found ($path)',
              style: const TextStyle(fontSize: 12.5, color: NavDeckColors.inkMuted),
            ),
          ),
        ],
      ),
    );
  }
}

/// Renders text that may contain inline `$...$` LaTeX segments alongside standard
/// Unicode and Devanagari (Hindi) text without clipping.
class MathTextParagraph extends StatelessWidget {
  final String text;
  final double fontSize;

  const MathTextParagraph({
    super.key,
    required this.text,
    this.fontSize = 16.0,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? NavDeckColors.darkInk : NavDeckColors.inkDark;

    if (!text.contains(r'$')) {
      return Text(
        text,
        style: TextStyle(
          fontSize: fontSize,
          height: 1.52,
          color: textColor,
        ),
      );
    }

    final regex = RegExp(r'\$([^\$]+)\$');
    final spans = <InlineSpan>[];
    int lastEnd = 0;

    for (final match in regex.allMatches(text)) {
      if (match.start > lastEnd) {
        spans.add(
          TextSpan(
            text: text.substring(lastEnd, match.start),
          ),
        );
      }
      final formula = match.group(1)?.trim() ?? '';
      if (formula.isNotEmpty) {
        spans.add(
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 1),
              child: Math.tex(
                formula,
                mathStyle: MathStyle.text,
                textStyle: TextStyle(
                  fontSize: fontSize,
                  color: textColor,
                ),
                onErrorFallback: (_) => Text(
                  formula,
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontSize: fontSize - 1,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
            ),
          ),
        );
      }
      lastEnd = match.end;
    }

    if (lastEnd < text.length) {
      spans.add(TextSpan(text: text.substring(lastEnd)));
    }

    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontSize: fontSize,
          height: 1.55,
          color: textColor,
        ),
        children: spans,
      ),
    );
  }
}
