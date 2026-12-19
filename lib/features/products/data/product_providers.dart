import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/supabase/supabase_provider.dart';
import 'product_models.dart';
import 'product_repository.dart';

class ProductPageState {
  const ProductPageState({
    this.items = const [],
    this.loading = true,
    this.loadingMore = false,
    this.error = false,
    this.errorDetails,
  });

  final List<Product> items;
  final bool loading;
  final bool loadingMore;
  final bool error;
  final Object? errorDetails;
}

class ProductPageNotifier extends StateNotifier<ProductPageState> {
  ProductPageNotifier(this._fetchPage) : super(const ProductPageState()) {
    refresh();
  }

  final Future<List<Product>> Function(int page) _fetchPage;
  int _nextPage = 0;
  bool _hasMore = true;

  Future<void> refresh() async {
    state = ProductPageState(items: state.items, loading: true, error: false);
    _nextPage = 0;
    _hasMore = true;

    try {
      final items = await _fetchPage(0);
      _nextPage = 1;
      _hasMore = items.length >= kPageSize;
      state = ProductPageState(items: items, loading: false);
    } catch (error) {
      state = ProductPageState(
        items: state.items,
        loading: false,
        error: true,
        errorDetails: error,
      );
    }
  }

  Future<void> loadMore() async {
    if (state.loading || state.loadingMore || !_hasMore) return;

    state = ProductPageState(
      items: state.items,
      loadingMore: true,
      error: state.error,
      errorDetails: state.errorDetails,
    );
    try {
      final items = await _fetchPage(_nextPage);
      _nextPage++;
      _hasMore = items.length >= kPageSize;
      state = ProductPageState(
        items: [...state.items, ...items],
        error: state.error,
        errorDetails: state.errorDetails,
      );
    } catch (error) {
      state = ProductPageState(
        items: state.items,
        error: true,
        errorDetails: error,
      );
    }
  }
}

final categoriesProvider = FutureProvider.autoDispose<List<Category>>(
  (ref) => ref.watch(productRepositoryProvider).categories(),
);

final productProvider = FutureProvider.autoDispose.family<Product, String>(
  (ref, id) => ref.watch(productRepositoryProvider).byId(id),
);

final ownerProductsProvider = FutureProvider.autoDispose
    .family<List<Product>, (String, bool)>((ref, args) {
      return ref
          .watch(productRepositoryProvider)
          .byOwner(args.$1, availableOnly: args.$2);
    });

final feedProvider =
    StateNotifierProvider<ProductPageNotifier, ProductPageState>((ref) {
      final repository = ref.watch(productRepositoryProvider);
      return ProductPageNotifier(repository.feed);
    });

final searchResultsProvider = StateNotifierProvider.autoDispose
    .family<ProductPageNotifier, ProductPageState, SearchQuery>((ref, query) {
      final repository = ref.watch(productRepositoryProvider);
      return ProductPageNotifier((page) => repository.search(query, page));
    });

final favoriteIdsProvider =
    AsyncNotifierProvider<FavoriteIdsNotifier, Set<String>>(
      FavoriteIdsNotifier.new,
    );

class FavoriteIdsNotifier extends AsyncNotifier<Set<String>> {
  @override
  Future<Set<String>> build() async {
    if (ref.watch(currentUserIdProvider) == null) return <String>{};
    return ref.watch(productRepositoryProvider).favoriteIds();
  }

  Future<void> toggle(String productId) async {
    if (ref.read(currentUserIdProvider) == null) {
      throw StateError('Sign in before saving favorites.');
    }

    final previous = state.valueOrNull ?? await future;
    final updated = {...previous};
    final isFavorite = !updated.contains(productId);
    if (isFavorite) {
      updated.add(productId);
    } else {
      updated.remove(productId);
    }
    state = AsyncData(updated);

    try {
      await ref
          .read(productRepositoryProvider)
          .setFavorite(productId, isFavorite);
      ref.invalidate(favoriteProductsProvider);
    } catch (error, stackTrace) {
      state = AsyncData(previous);
      Error.throwWithStackTrace(error, stackTrace);
    }
  }
}

final favoriteProductsProvider = FutureProvider.autoDispose<List<Product>>((
  ref,
) {
  if (ref.watch(currentUserIdProvider) == null) return const [];
  return ref.watch(productRepositoryProvider).favoriteProducts();
});
