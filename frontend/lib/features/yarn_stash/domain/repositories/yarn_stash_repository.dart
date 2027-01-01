import 'package:frontend/core/error/failures.dart';
import '../entities/yarn_stash.dart';
import '../../data/models/yarn_stash_model.dart';

abstract class YarnStashRepository {
  Future<({YarnStash? yarn, Failure? failure})> createStash(YarnStashModel yarn);
}