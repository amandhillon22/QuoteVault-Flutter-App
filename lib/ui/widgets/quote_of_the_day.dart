import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_theme.dart';

class QuoteOfTheDayCard extends StatelessWidget {
  final String quote;
  final String author;
  final String authorTitle;
  final String authorImage;
  final int likes;
  final VoidCallback onLike;
  final VoidCallback onShare;
  final VoidCallback onBookmark;
  final bool isLiked;

  const QuoteOfTheDayCard({
    Key? key,
    required this.quote,
    required this.author,
    required this.authorTitle,
    required this.authorImage,
    required this.likes,
    required this.onLike,
    required this.onShare,
    required this.onBookmark,
    this.isLiked = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.surfaceColor, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.5),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.format_quote,
            size: 32,
            color: AppTheme.accentColor.withValues(alpha: 0.4),
          ),
          const SizedBox(height: 24),
          Text(
            quote,
            style: GoogleFonts.playfairDisplay(
              fontSize: 24,
              fontStyle: FontStyle.italic,
              color: AppTheme.textColor,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: AppTheme.surfaceColor,
                  border: Border.all(color: AppTheme.surfaceColor, width: 1),
                  image: DecorationImage(
                    image: NetworkImage(authorImage),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    author,
                    style: GoogleFonts.lato(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppTheme.textColor,
                    ),
                  ),
                  Text(
                    authorTitle.toUpperCase(),
                    style: GoogleFonts.lato(
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      color: AppTheme.accentColor,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          Divider(
            color: AppTheme.surfaceColor,
            thickness: 1,
            height: 24,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  _ActionButton(
                    icon: isLiked ? Icons.favorite : Icons.favorite_border,
                    label: '${likes}k',
                    onPressed: onLike,
                  ),
                  const SizedBox(width: 24),
                  _ActionButton(
                    icon: Icons.share,
                    onPressed: onShare,
                  ),
                ],
              ),
              IconButton(
                icon: const Icon(Icons.bookmark_border),
                color: AppTheme.accentColor,
                onPressed: onBookmark,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatefulWidget {
  final IconData icon;
  final String? label;
  final VoidCallback onPressed;

  const _ActionButton({
    required this.icon,
    this.label,
    required this.onPressed,
  });

  @override
  State<_ActionButton> createState() => _ActionButtonState();
}

class _ActionButtonState extends State<_ActionButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: Row(
          children: [
            Icon(
              widget.icon,
              color: _isHovered
                  ? AppTheme.textColor
                  : AppTheme.accentColor,
              size: 20,
            ),
            if (widget.label != null) ...[
              const SizedBox(width: 8),
              Text(
                widget.label!,
                style: GoogleFonts.lato(
                  fontSize: 12,
                  color: AppTheme.accentColor,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
