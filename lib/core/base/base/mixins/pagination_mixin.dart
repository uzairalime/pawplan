import 'dart:async';
import 'dart:developer';

import 'package:pawplan/data/models/data_models/base_model/base_model.dart';
import 'package:pawplan/data/store/key_value_storage.dart';
import 'package:pawplan/data/store/store_pagination.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
mixin PaginationMixin<T extends AppBaseModel> {
  PaginationCache<T> get paginationCache => throw UnimplementedError();

  PagingController<int, String> get pagingController =>
      throw UnimplementedError();

  StreamSubscription<DataPage<T>?>? _pageSubscription;

  final KeyValueStorage keyValueStorage = KeyValueStorage();

  int _samePageCount = 0;

  /// Initializes pagination listeners, restores cached first page, and fetches page 0.
  Future<void> setupPagination() async {
    _samePageCount = 0;
    final initialData = paginationCache.getInitialData();

    _pageSubscription = paginationCache.latest$.listen(_onPage);

    if (initialData != null) {
      pagingController.appendPage(initialData.keys, 1);
    }

    await fetchPage(0);

    pagingController.addPageRequestListener(_fetchPage);
  }

  /// Pushes cache page updates into the paging controller state.
  void _onPage(DataPage<T>? page) {
    pagingController.value = PagingState(
      nextPageKey: page?.nextPageKey,
      itemList: page?.allKeys,
    );
  }

  /// Requests the next page while guarding against repeated looped page requests.
  Future<void> _fetchPage(int pageKey, {bool ignoreFailSafe = false}) async {
    final page = paginationCache.latestPage;
    if (page != null && page.previousPageKey == pageKey) {
      _samePageCount++;
    } else {
      _samePageCount = 0;
    }

    if (_samePageCount >= 3 && !ignoreFailSafe) {
      log(
        'Fail safe pagination triggered — pageKey: $pageKey, count: $_samePageCount',
      );
      return;
    }

    final isLast = paginationCache.latestPage?.isLast ?? false;
    if (isLast && !ignoreFailSafe) return;

    await fetchPage(pageKey);
  }

  /// Call this inside your PageView controller listener
   Timer? _debounceTimer;
  /// Debounced helper to avoid firing multiple next-page checks during fast scrolling.
  void maybeFetchNextPageDebounced(int currentIndex, {int threshold = 2}) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 300), () {
      maybeFetchNextPage(currentIndex, threshold: threshold);
    });
  }
////
  /// Triggers next page fetch when current index is close to list end.
  void maybeFetchNextPage(int currentIndex, {int threshold = 2}) {
    final itemList = pagingController.itemList ?? [];

    if (currentIndex >= itemList.length - threshold) {
      final nextPageKey = pagingController.nextPageKey;
      if (nextPageKey != null) {
        fetchPage(nextPageKey);
      }
    }
  }

  /// Forces a refresh from page 0, bypassing duplicate-page fail-safe.
  Future<void> refreshPagination() async {
    return _fetchPage(0, ignoreFailSafe: true);
  }

  /// Cleans up subscriptions, controller resources, and pending debounce timers.
  void disposePagination() {
    _pageSubscription?.cancel();
    pagingController.dispose();
    _debounceTimer?.cancel();
  }

  /// Implemented by providers to perform one page network/cache fetch.
  Future<void> fetchPage(int pageKey) {
    throw UnimplementedError();
  }
}
