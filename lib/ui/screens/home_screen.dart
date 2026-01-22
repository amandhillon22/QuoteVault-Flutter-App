import 'package:flutter/material.dart';
import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/quote_model.dart';
import '../../providers/quotes_provider.dart';
import '../widgets/quote_of_the_day.dart';
import '../widgets/quote_card.dart';
import '../../core/services/share_service.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void dispose() {
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      ref.read(quotesProvider.notifier).updateFilter(search: query);
    });
  }
  void _showSnackBar(String message) {
     ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: GoogleFonts.manrope(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        backgroundColor: AppTheme.accentColor,
        duration: const Duration(seconds: 2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        margin: const EdgeInsets.all(16),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _onShare(Quote quote) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.surfaceColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: Icon(Icons.text_fields, color: AppTheme.textColor),
              title: Text('Share as Text', style: GoogleFonts.lato(color: AppTheme.textColor)),
              onTap: () {
                Navigator.pop(context);
                ShareService.shareText(quote: quote.content, author: quote.author);
              },
            ),
            ListTile(
              leading: Icon(Icons.image, color: AppTheme.textColor),
              title: Text('Share as Image', style: GoogleFonts.lato(color: AppTheme.textColor)),
              onTap: () {
                Navigator.pop(context);
                ShareService.shareImage(
                   context, 
                   quote: quote.content, 
                   author: quote.author, 
                   category: quote.category
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final quotesAsyncValue = ref.watch(quotesProvider);

    return Scaffold(
      backgroundColor: AppTheme.primaryColor,
      appBar: AppBar(
        backgroundColor: AppTheme.primaryColor,
        elevation: 0,
        title: Text(
          'QuoteVault',
          style: GoogleFonts.playfairDisplay(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
            color: AppTheme.textColor,
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: AppTheme.surfaceColor,
              border: Border.all(color: AppTheme.surfaceColor, width: 1),
            ),
            child: IconButton(
              icon: const Icon(Icons.notifications_none),
              color: AppTheme.textColor,
              onPressed: () {},
            ),
          ),
        ],
        flexibleSpace: Container(
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: AppTheme.surfaceColor,
                width: 1,
              ),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          // Search & Filters Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            color: AppTheme.primaryColor,
            child: Column(
              children: [
                // Search Bar
                TextField(
                  controller: _searchController,
                  onChanged: _onSearchChanged,
                  onSubmitted: (value) {
                    _debounce?.cancel();
                    ref.read(quotesProvider.notifier).updateFilter(search: value);
                  },
                  textInputAction: TextInputAction.search,
                  style: GoogleFonts.lato(color: AppTheme.textColor),
                  decoration: InputDecoration(
                    hintText: 'Search quotes...',
                    hintStyle: GoogleFonts.lato(color: AppTheme.textColor.withValues(alpha: 0.5)),
                    prefixIcon: Icon(Icons.search, color: AppTheme.accentColor),
                    suffixIcon: IconButton(
                       icon: Icon(Icons.clear, color: AppTheme.textColor.withValues(alpha: 0.5)),
                       onPressed: () {
                         _searchController.clear();
                         _onSearchChanged('');
                       },
                    ),
                    filled: true,
                    fillColor: AppTheme.surfaceColor,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                  ),
                ),
                const SizedBox(height: 16),
                // Categories
                SizedBox(
                  height: 40,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _CategoryChip(label: 'All', onTap: () => ref.read(quotesProvider.notifier).updateFilter(category: 'All')),
                      const SizedBox(width: 8),
                      _CategoryChip(label: 'Motivation', onTap: () => ref.read(quotesProvider.notifier).updateFilter(category: 'Motivation')),
                      const SizedBox(width: 8),
                      _CategoryChip(label: 'Love', onTap: () => ref.read(quotesProvider.notifier).updateFilter(category: 'Love')),
                      const SizedBox(width: 8),
                      _CategoryChip(label: 'Success', onTap: () => ref.read(quotesProvider.notifier).updateFilter(category: 'Success')),
                      const SizedBox(width: 8),
                      _CategoryChip(label: 'Wisdom', onTap: () => ref.read(quotesProvider.notifier).updateFilter(category: 'Wisdom')),
                      const SizedBox(width: 8),
                      _CategoryChip(label: 'Humor', onTap: () => ref.read(quotesProvider.notifier).updateFilter(category: 'Humor')),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          Expanded(
            child: quotesAsyncValue.when(
              data: (quotes) {
                if (quotes.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.search_off, size: 48, color: AppTheme.textColor.withValues(alpha: 0.5)),
                        const SizedBox(height: 16),
                        Text(
                          'No quotes found.',
                          style: GoogleFonts.lato(color: AppTheme.textColor),
                        ),
                      ],
                    ),
                  );
                }

                final notifier = ref.read(quotesProvider.notifier);
                final isFiltered = notifier.isFiltered;
                
                Quote? quoteOfTheDay;
                List<Quote> listQuotes = quotes;

                if (!isFiltered) {
                   // Deterministic daily quote
                   final startOfYear = DateTime(DateTime.now().year, 1, 1);
                   final dayOfYear = DateTime.now().difference(startOfYear).inDays;
                   final dailyIndex = dayOfYear % quotes.length;
                   quoteOfTheDay = quotes[dailyIndex];
                }

                return RefreshIndicator(
                  onRefresh: () => ref.read(quotesProvider.notifier).refresh(),
                  child: ListView(
                    padding: const EdgeInsets.only(left: 24, right: 24, top: 20),
                    children: [
                       if (quoteOfTheDay != null) ...[
                          Text(
                            'Quote of the Day',
                            style: GoogleFonts.playfairDisplay(
                              fontSize: 32,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.textColor,
                            ),
                          ),
                          const SizedBox(height: 32),
                          QuoteOfTheDayCard(
                            quote: '"${quoteOfTheDay.content}"',
                            author: quoteOfTheDay.author,
                            authorTitle: quoteOfTheDay.category,
                            authorImage: 'https://ui-avatars.com/api/?name=${Uri.encodeComponent(quoteOfTheDay.author)}&background=random',
                            likes: 0,
                            isLiked: quoteOfTheDay.isFavorite,
                            onLike: () {
                              ref.read(quotesProvider.notifier).toggleFavorite(quoteOfTheDay!.id);
                                if (!quoteOfTheDay!.isFavorite) {
                                    _showSnackBar('Added to favorites');
                                } else {
                                    _showSnackBar('Removed from favorites');
                                }
                            },
                            onShare: () => _onShare(quoteOfTheDay!),
                            onBookmark: () {
                              ref.read(quotesProvider.notifier).toggleFavorite(quoteOfTheDay!.id);
                                if (!quoteOfTheDay!.isFavorite) {
                                  _showSnackBar('Added to favorites');
                                } else {
                                  _showSnackBar('Removed from favorites');
                                }
                            },
                          ),
                          const SizedBox(height: 40),
                       ],

                      Text(
                        isFiltered ? 'Results' : 'Recent Feed',
                        style: GoogleFonts.lato(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.accentColor,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ...listQuotes.map((quote) {
                        // Optional: skip daily quote in list?
                        if (quoteOfTheDay != null && quote.id == quoteOfTheDay.id) return const SizedBox.shrink();

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 24),
                          child: QuoteCard(
                            quote: '"${quote.content}"',
                            author: quote.author,
                            isLiked: quote.isFavorite,
                            onLike: () => ref.read(quotesProvider.notifier).toggleFavorite(quote.id),
                            onShare: () => _onShare(quote),
                          ),
                        );
                      }).toList(),
                      const SizedBox(height: 100),
                    ],
                  ),
                );
              },
              loading: () => Center(child: CircularProgressIndicator(color: AppTheme.accentColor)),
              error: (error, stack) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Text(
                    'Error: $error',
                    style: GoogleFonts.lato(color: Colors.red),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _CategoryChip({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: AppTheme.surfaceColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppTheme.accentColor.withValues(alpha: 0.3)),
        ),
        child: Center(
          child: Text(
            label,
            style: GoogleFonts.lato(
              color: AppTheme.textColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
