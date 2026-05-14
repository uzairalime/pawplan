// Not persisted, not a Hive cache

import 'dart:math' as math;

import 'package:pawplan/data/models/data_models/base_model/base_model.dart';
import 'package:pawplan/data/store/store_ref.dart';
import 'package:rxdart/rxdart.dart';

/// Page of data, keys only
class DataPage<T extends AppBaseModel> {
  final int pageKey;

  /// This page's data's keys
  final List<String> keys;

  /// All page's data's keys
  final List<String> allKeys;

  final int? totalPages;
  final bool? hasNext;
  final bool? hasPrevious;

  final int limit;

  DataPage({
    required this.pageKey,
    required this.keys,
    required this.allKeys,
    required this.limit,
    this.totalPages,
    this.hasNext,
    this.hasPrevious,
  });

  int get length => keys.length;
  int get totalLength => allKeys.length;
  bool get isLast => hasNext != null ? !hasNext! : keys.length < limit;
  bool get isFirst => hasPrevious ?? (pageKey == 0);
  int? get previousPageKey =>
      hasPrevious != null
          ? (hasPrevious! ? pageKey - 1 : null)
          : (pageKey - 1 < 0 ? null : pageKey - 1);
  int? get nextPageKey => isLast ? null : pageKey + 1;

  void remove(String key) {
    keys.remove(key);
    allKeys.remove(key);
  }

  void removeAll() {
    keys.clear();
    allKeys.clear();
  }

  @override
  String toString() => 'Page($pageKey, length:$length, total:$totalLength';
}

class PaginationCache<T extends AppBaseModel> {
  final StoreRef<T> ref;
  // The pagination widgets only want new values, so no BehaviorSubject
  final PublishSubject<DataPage<T>> latest$ = PublishSubject<DataPage<T>>();
  final int pageLimit;

  int get itemsCount => latestPage?.length ?? 0;

  DataPage<T>? latestPage;

  PaginationCache(
    this.ref, {
    required this.pageLimit,
  });

  /// Emits the latest page to listeners and caches it for next pagination decisions.
  void addPageToSubject(DataPage<T> page) {
    latestPage = page;
    latest$.add(page);
  }

  /// Builds and publishes a normalized page snapshot from API pagination metadata.
  void addLatestPage(
    int pageKey,
    int? totalPages,
    List<String> keys, {
    bool? hasNext,
    bool? hasPrevious,
  }) {
    final bool? resolvedHasNext =
        hasNext ?? (totalPages != null ? (pageKey < totalPages - 1) : null);
    final bool resolvedHasPrevious = hasPrevious ?? pageKey > 0;
    DataPage<T> latestPage = DataPage<T>(
      pageKey: pageKey,
      keys: keys,
      allKeys: ref.getKeys() ?? keys,
      totalPages: totalPages,
      hasNext: resolvedHasNext,
      hasPrevious: resolvedHasPrevious,
      limit: pageLimit,
    );
    addPageToSubject(latestPage);
  }

  /// Re-emits first-page-sized data from current stored keys after local mutations.
  void refreshData() {
    if (!ref.hasKeys()) return;
    final allKeys = ref.getKeys() ?? [];
    final keys = allKeys.sublist(0, math.min(allKeys.length, pageLimit));
    final lPage = latestPage;
    DataPage<T> lNew = DataPage<T>(
      pageKey: lPage?.pageKey ?? 0,
      keys: keys,
      allKeys: allKeys,
      limit: pageLimit,
    );
    addPageToSubject(lNew);
  }

  /// Returns cached first page when keys already exist in local storage.
  DataPage<T>? getInitialData() {
    if (!ref.hasKeys()) return null;
    if (ref.getKeys()!.isEmpty) return null;
    final keys = ref.getKeys()!;
    return DataPage<T>(
      pageKey: 0,
      keys: keys,
      allKeys: keys,
      limit: pageLimit,
    );
  }
}

class LazyPaginationCache<T extends AppBaseModel> extends PaginationCache<T> {
  final PaginationCache<T> cache;
  /// Mirrors source cache updates but only emits while local lazy cache is empty.
  LazyPaginationCache(this.cache)
      : super(cache.ref, pageLimit: cache.pageLimit) {
    cache.latest$.listen((DataPage<T>? lPage) {
      if (lPage == null) return;
      addPageToSubject(lPage);
    });
  }

  @override
  /// Stores latest page, but suppresses emissions after lazy cache receives data.
  void addPageToSubject(DataPage<T> lPage) {
    latestPage = lPage;
    if (cache.itemsCount != 0) return;
    latest$.add(lPage);
  }
}
