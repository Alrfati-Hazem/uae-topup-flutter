import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/network/api_result.dart';
import '../../../domain/entities/top_up_transaction.dart';
import '../../../domain/usecases/get_transactions_use_case.dart';

part 'transactions_cubit.freezed.dart';
part 'transactions_state.dart';

@injectable
class TransactionsCubit extends Cubit<TransactionsState> {
  final GetTransactionsUseCase _getTransactionsUseCase;

  static const int pageSize = 20;

  TransactionsCubit(this._getTransactionsUseCase)
    : super(const TransactionsState());

  late final PagingController<int, TopUpTransaction> pagingController =
      PagingController(getNextPageKey: _nextPageKey, fetchPage: _fetchPage);

  Future<void> refresh() async {
    pagingController.refresh();
  }

  int? _nextPageKey(PagingState<int, TopUpTransaction> pagingState) {
    final keys = pagingState.keys;
    if (keys == null) return 1;
    final lastPage = pagingState.pages?.lastOrNull;
    if (lastPage != null && lastPage.length < pageSize) return null;
    final total = state.totalCount;
    if (total != null && keys.length * pageSize >= total) return null;
    return keys.last + 1;
  }

  Future<List<TopUpTransaction>> _fetchPage(int page) async {
    final result = await _getTransactionsUseCase(page: page, limit: pageSize);
    switch (result) {
      case ApiSuccess(:final response):
        if (!isClosed) {
          emit(
            state.copyWith(
              totalCount: response.meta?.totalCount ?? state.totalCount,
              isFromCache: page == 1 ? response.isFromCache : state.isFromCache,
            ),
          );
        }
        return response.data;
      case ApiFailure(:final error):
        throw error;
    }
  }

  @override
  Future<void> close() {
    pagingController.dispose();
    return super.close();
  }
}
