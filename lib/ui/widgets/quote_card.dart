import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_theme.dart';

class QuoteCard extends StatelessWidget {
  final String quote;
  final String author;
  final bool isLiked;
  final VoidCallback onLike;
  final VoidCallback onShare;

  const QuoteCard({
    Key? key,
    required this.quote,
    required this.author,
    required this.isLiked,
    required this.onLike,
    required this.onShare,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppTheme.surfaceColor.withValues(alpha: 0.5),
          width: 1,
        ),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            quote,
            style: GoogleFonts.playfairDisplay(
              fontSize: 18,
              fontStyle: FontStyle.italic,
              color: AppTheme.textColor,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                author.toUpperCase(),
                style: GoogleFonts.lato(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.accentColor,
                  letterSpacing: 1.0,
                ),
              ),
              Row(
                children: [
                  GestureDetector(
                    onTap: onLike,
                    child: Icon(
                      isLiked ? Icons.favorite : Icons.favorite_border,
                      color: AppTheme.accentColor,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 16),
                  GestureDetector(
                    onTap: onShare,
                    child: Icon(
                      Icons.share,
                      color: AppTheme.accentColor,
                      size: 20,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
