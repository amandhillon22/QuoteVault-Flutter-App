import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../data/models/quote_model.dart';
import '../data/repositories/quotes_repository.dart';

// Provider for Supabase client
final supabaseProvider = Provider((ref) => Supabase.instance.client);

// Provider for QuotesRepository
final quotesRepositoryProvider = Provider((ref) {
  return QuotesRepository(ref.watch(supabaseProvider));
});

// Notifier to manage the list of quotes
class QuotesNotifier extends AsyncNotifier<List<Quote>> {
  // Internal state for filters
  String? _currentCategory;
  String? _currentSearch;

  bool get isFiltered => (_currentCategory != null && _currentCategory != 'All') || (_currentSearch != null && _currentSearch!.isNotEmpty);
  String? get category => _currentCategory;


  @override
  Future<List<Quote>> build() async {
    return _fetchQuotes();
  }

  Future<List<Quote>> _fetchQuotes() {
    return ref.read(quotesRepositoryProvider).getQuotes(
      category: _currentCategory,
      searchQuery: _currentSearch,
    );
  }

  Future<void> updateFilter({String? category, String? search}) async {
    _currentCategory = category;
    _currentSearch = search;
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _fetchQuotes());
  }

  Future<void> toggleFavorite(String quoteId) async {
    final previousState = state;
    if (!previousState.hasValue) return;

    final oldQuotes = previousState.value!;
    final quoteIndex = oldQuotes.indexWhere((q) => q.id == quoteId);
    if (quoteIndex == -1) return;

    final quote = oldQuotes[quoteIndex];
    final wasFavorite = quote.isFavorite;
    final newIsFavorite = !wasFavorite;

    // Optimistic update
    final newQuotes = List<Quote>.from(oldQuotes);
    newQuotes[quoteIndex] = quote.copyWith(isFavorite: newIsFavorite);
    state = AsyncData(newQuotes);

    try {
      await ref.read(quotesRepositoryProvider).toggleFavorite(quoteId, wasFavorite);
    } catch (e) {
      // Revert on failure
      state = previousState;
      rethrow;
    }
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _fetchQuotes());
  }
}

final quotesProvider = AsyncNotifierProvider<QuotesNotifier, List<Quote>>(QuotesNotifier.new);
