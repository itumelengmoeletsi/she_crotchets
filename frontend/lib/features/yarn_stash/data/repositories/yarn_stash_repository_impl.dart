// implements yarn stash repository
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:frontend/core/error/failures.dart';
import 'package:frontend/core/network/dio_error_handler.dart';
import 'package:frontend/features/yarn_stash/domain/entities/yarn_stash.dart';
import 'package:frontend/features/yarn_stash/domain/repositories/yarn_stash_repository.dart';
import 'package:frontend/features/yarn_stash/data/datasources/yarn_stash_remote_datasource.dart';
import 'package:frontend/features/yarn_stash/data/models/yarn_stash_model.dart';

class YarnStashRepositoryImpl implements YarnStashRepository{
  final YarnStashRemoteDatasource remoteDataSource;
  
  const YarnStashRepositoryImpl(this.remoteDataSource);

  @override 
  Future<({YarnStash? yarn, Failure? failure})> createStash(YarnStashModel yarn) async {
    try {
      final createdStash = await remoteDataSource.createStash(yarn.toCreateJson());
      return (yarn: createdStash, failure: null);
    }

    on DioException catch (e) {
      return (yarn: null, failure: mapDioExceptionToFailure(e));
    }

    catch (e, stackTrace) {
      debugPrint('Unexpected error: $e\n$stackTrace');
      return (
        yarn: null,
        failure: ServerFailure(e.toString())
      );
    }
  }
}