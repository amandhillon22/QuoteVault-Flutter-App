import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/quote_model.dart';

class QuoteService {
  final _supabase = Supabase.instance.client;

  // Fetch all quotes and check if they are favorited by the current user
  Future<List<Quote>> fetchQuotes() async {
    final user = _supabase.auth.currentUser;
    if (user == null) return [];

    // 1. Fetch all quotes
    final quotesResponse = await _supabase.from('quotes').select();

    // 2. Fetch user's favorites to mark them in the UI
    final favoritesResponse = await _supabase
        .from('favorites')
        .select('quote_id')
        .eq('user_id', user.id);

    final List<String> favoriteIds = (favoritesResponse as List)
        .map((f) => f['quote_id'].toString())
        .toList();

    return (quotesResponse as List)
        .map((q) => Quote.fromJson(q, favoriteIds: favoriteIds))
        .toList();
  }

  // Toggle Favorite logic
  Future<bool> toggleFavorite(Quote quote) async {
    final user = _supabase.auth.currentUser;
    if (user == null) return false;

    if (quote.isFavorite) {
      // Remove from favorites
      await _supabase
          .from('favorites')
          .delete()
          .eq('user_id', user.id)
          .eq('quote_id', quote.id);
      return false;
    } else {
      // Add to favorites
      await _supabase.from('favorites').insert({
        'user_id': user.id,
        'quote_id': quote.id,
      });
      return true;
    }
  }
}