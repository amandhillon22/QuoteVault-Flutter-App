import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import '../theme/app_theme.dart';

class ShareService {
  static final ScreenshotController _screenshotController = ScreenshotController();

  /// Shares the quote as plain text
  static Future<void> shareText({required String quote, required String author}) async {
    await Share.share('"$quote" - $author\n\nSent from QuoteVault');
  }

  /// Generates an image of the quote and shares it
  static Future<void> shareImage(
      BuildContext context, {
        required String quote,
        required String author,
        required String category,
      }) async {
    
    // Create a pixel ratio for high quality
    double pixelRatio = MediaQuery.of(context).devicePixelRatio;
    
    try {
      final Uint8List imageBytes = await _screenshotController.captureFromWidget(
        _ExportableQuoteCard(
          quote: quote,
          author: author,
          category: category,
        ),
        delay: const Duration(milliseconds: 10),
        pixelRatio: pixelRatio,
        context: context,
      );

      final directory = await getApplicationDocumentsDirectory();
      final imagePath = await File('${directory.path}/quote_share_${DateTime.now().millisecondsSinceEpoch}.png').create();
      await imagePath.writeAsBytes(imageBytes);

      // Share using share_plus
      // Note: check share_plus version, v10+ uses XFile
      await Share.shareXFiles([XFile(imagePath.path)], text: 'Check out this quote!');
      
    } catch (e) {
      debugPrint('Error sharing image: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to share image: $e')),
      );
    }
  }
}

/// A dedicated widget for the exported image.
/// This will look different/better than the on-screen card (e.g. square for Instagram).
class _ExportableQuoteCard extends StatelessWidget {
  final String quote;
  final String author;
  final String category;

  const _ExportableQuoteCard({
    required this.quote,
    required this.author,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1080, // High res square
      height: 1080,
      padding: const EdgeInsets.all(80),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.primaryColor,
            Color(0xFF2C2C2C), // slightly lighter
          ],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.format_quote, size: 100, color: AppTheme.accentColor),
          const SizedBox(height: 40),
          Text(
            quote,
            style: GoogleFonts.playfairDisplay(
              fontSize: 60,
              color: AppTheme.textColor,
              fontStyle: FontStyle.italic,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 60),
          Container(
            height: 2,
            width: 150,
            color: AppTheme.accentColor,
          ),
          const SizedBox(height: 40),
          Text(
            author.toUpperCase(),
            style: GoogleFonts.lato(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: AppTheme.textColor,
              letterSpacing: 2.0,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            category.toUpperCase(),
            style: GoogleFonts.lato(
              fontSize: 24,
              color: AppTheme.accentColor,
              letterSpacing: 1.5,
            ),
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'QuoteVault',
                style: GoogleFonts.manrope(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: Colors.white.withOpacity(0.5),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
