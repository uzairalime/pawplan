import 'package:pawplan/data/store/key_value_storage.dart';
import 'package:pawplan/data/store/store_pagination.dart';
import 'package:pawplan/data/store/store_ref.dart';

abstract class BaseRepository {
  final KeyValueStorage keyValueStorage = KeyValueStorage();

  Future<void> initialize();
  Future<void> reset();

  /// Merges fetched page keys into the reference list and publishes page metadata.
  Future<void> populatePaginationResponse({
    required int pageKey,
    int? totalPages,
    required List<String> keys,
    required StoreRef ref,
    required PaginationCache cache,
    bool? hasNext,
    bool? hasPrevious,
  }) async {
    if (pageKey == 0) {
      await ref.putKeys(keys);
    } else {
      await ref.addKeys(keys, trailing: true);
    }
    cache.addLatestPage(
      pageKey,
      totalPages,
      keys,
      hasNext: hasNext,
      hasPrevious: hasPrevious,
    );
  }
}
