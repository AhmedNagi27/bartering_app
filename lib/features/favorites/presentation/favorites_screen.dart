import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_strings.dart';
import '../../products/data/product_providers.dart';
import '../../products/presentation/product_grid.dart';
import '../../widgets/page_header.dart';
import '../../widgets/states.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoriteProductsProvider);

    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(favoriteProductsProvider);
        await ref.read(favoriteProductsProvider.future);
      },
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: PageHeader(
              title: context.l10n.favoritesTitle,
              subtitle: context.l10n.favoritesSubtitle,
            ),
          ),
          favorites.when(
            loading: () => const SliverFillRemaining(
              hasScrollBody: false,
              child: LoadingState(),
            ),
            error: (_, _) => SliverFillRemaining(
              hasScrollBody: false,
              child: ErrorState(
                onRetry: () => ref.invalidate(favoriteProductsProvider),
              ),
            ),
            data: (products) => products.isEmpty
                ? SliverFillRemaining(
                    hasScrollBody: false,
                    child: EmptyState(
                      title: context.l10n.noFavorites,
                      message: context.l10n.noFavoritesHint,
                      icon: Icons.favorite_border_rounded,
                    ),
                  )
                : ProductSliverGrid(products: products),
          ),
        ],
      ),
    );
  }
}
