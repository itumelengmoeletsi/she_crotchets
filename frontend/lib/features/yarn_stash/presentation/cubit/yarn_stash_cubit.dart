import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/features/yarn_stash/domain/repositories/yarn_stash_repository.dart';
import 'package:frontend/features/yarn_stash/data/models/yarn_stash_model.dart';
import 'yarn_stash_state.dart';

class YarnStashCubit extends Cubit<YarnStashState> {
  final YarnStashRepository _repository;
  YarnStashCubit(this._repository) : super(const YarnStashInitial());

  Future<void> submitNewStash(YarnStashModel yarn) async {
    emit(const YarnStashSubmitting());
    final result = await _repository.createStash(yarn);

    if (result.failure != null) {
      (YarnStashError(result.failure!.message));
    } else if (result.yarn != null) {
      emit(YarnStashCreated(result.yarn!));
    }
  }
}