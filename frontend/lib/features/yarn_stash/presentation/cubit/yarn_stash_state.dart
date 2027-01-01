import 'package:equatable/equatable.dart';
import 'package:frontend/features/yarn_stash/domain/entities/yarn_stash.dart';

abstract class YarnStashState extends Equatable {
  const YarnStashState();

  @override 
  List<Object?> get props => [];
}

class YarnStashInitial extends YarnStashState {
  const YarnStashInitial();
}

class YarnStashSubmitting extends YarnStashState {
  const YarnStashSubmitting();
}

class YarnStashCreated extends YarnStashState {
  final YarnStash yarn;
  const YarnStashCreated(this.yarn);

  @override
  List<Object?> get props => [yarn];
}

class YarnStashError extends YarnStashState {
  final String message;
  const YarnStashError(this.message);

  @override
  List<Object?> get props => [message];
}