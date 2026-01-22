import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/quote_model.dart';

class QuotesRepository {
  final SupabaseClient _supabase;

  QuotesRepository(this._supabase);

  Future<List<Quote>> getQuotes({String? searchQuery, String? category}) async {
    final userId = _supabase.auth.currentUser?.id;

    // Start building the query
    var query = _supabase.from('quotes').select();

    // specific categories
    if (category != null && category.isNotEmpty && category != 'All') {
      query = query.eq('category', category);
    }
    
    // search text
    if (searchQuery != null && searchQuery.isNotEmpty) {
      // search in content or author
      // Note: Supabase 'or' syntax: .or('column.eq.value,other_column.eq.value')
      // For ilike logic: .or('content.ilike.%query%,author.ilike.%query%')
      query = query.or('content.ilike.%$searchQuery%,author.ilike.%$searchQuery%');
    }

    // execute
    final List<Map<String, dynamic>> quotesData = await query.order('created_at', ascending: false);

    Set<String> favoriteIds = {};
    if (userId != null) {
      try {
        final List<Map<String, dynamic>> favoritesData = await _supabase
            .from('favorites')
            .select('quote_id')
            .eq('user_id', userId);
        
        favoriteIds = favoritesData.map((e) => e['quote_id'] as String).toSet();
      } catch (e) {
        // silently fail for favorites if table issues
      }
    }

    return quotesData.map((data) {
      final quote = Quote.fromJson(data);
      return quote.copyWith(isFavorite: favoriteIds.contains(quote.id));
    }).toList();
  }

  Future<void> toggleFavorite(String quoteId, bool isCurrentlyFavorite) async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) {
      throw Exception('User must be logged in to manage favorites');
    }

    if (isCurrentlyFavorite) {
      // Remove from favorites
      await _supabase
          .from('favorites')
          .delete()
          .eq('user_id', userId)
          .eq('quote_id', quoteId);
    } else {
      // Add to favorites
      await _supabase
          .from('favorites')
          .insert({
        'user_id': userId,
        'quote_id': quoteId,
      });
    }
  }
}
