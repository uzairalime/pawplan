import 'dart:developer' show log;

import 'package:pawplan/core/base/base/mixins/pagination_mixin.dart';
import 'package:pawplan/data/models/data_models/base_model/base_model.dart';
import 'package:pawplan/utils/toast_message.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

abstract class BasePaginatedProvider<T extends AppBaseModel>
    with PaginationMixin<T> {
  @override
  final PagingController<int, String> pagingController =
      PagingController<int, String>(
        firstPageKey: 0,
        invisibleItemsThreshold: 4,
      );

  String? sort;
  String? keyword;

  BasePaginatedProvider({this.sort = 'recent', this.keyword});

  @override
  Future<void> fetchPage(int pageKey) async {
    try {
      await fetchPageData(pageKey);
    } catch (e, s) {
      log(
        'Error in fetchPage',
        name: runtimeType.toString(),
        error: e,
        stackTrace: s,
      );
      await ToastMessage.show(msg: e.toString());
    }
  }

  Future<void> fetchPageData(int pageKey);

  void applySorting(String newSort) {
    sort = newSort.isEmpty ? 'recent' : newSort;
    fetchPageData(0);
  }

  void applySearch(String? newKeyword) {
    keyword = newKeyword?.isEmpty == true ? null : newKeyword;
    fetchPageData(0);
  }
}
