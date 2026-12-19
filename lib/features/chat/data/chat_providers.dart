import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/supabase/supabase_provider.dart';
import 'chat_models.dart';
import 'chat_repository.dart';

final conversationsProvider = FutureProvider.autoDispose<List<Conversation>>((
  ref,
) {
  if (ref.watch(currentUserIdProvider) == null) return const [];
  return ref.watch(chatRepositoryProvider).conversations();
});

final conversationProvider = FutureProvider.autoDispose
    .family<Conversation, String>(
      (ref, id) => ref.watch(chatRepositoryProvider).conversation(id),
    );

final messagesProvider = StreamProvider.autoDispose
    .family<List<Message>, String>(
      (ref, id) => ref.watch(chatRepositoryProvider).messages(id),
    );

final unreadCountsProvider = FutureProvider.autoDispose<Map<String, int>>((
  ref,
) {
  if (ref.watch(currentUserIdProvider) == null) return const {};
  return ref.watch(chatRepositoryProvider).unreadCounts();
});

final hasReviewedProvider = FutureProvider.autoDispose.family<bool, String>((
  ref,
  offerId,
) {
  if (ref.watch(currentUserIdProvider) == null) return false;
  return ref.watch(chatRepositoryProvider).hasReviewed(offerId);
});
