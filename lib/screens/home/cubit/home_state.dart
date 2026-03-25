import 'package:equatable/equatable.dart';

import '../../../models/comment_model.dart';

class HomeState extends Equatable{
  final bool isLoading;
  final List<CommentModel> comments;
  final String? error;
  final bool isUpdating;
  const HomeState({
    this.isLoading = false,
    this.comments = const [],
    this.error,
    this.isUpdating = false,
  });
  HomeState copyWith({
    bool? isLoading,
    List<CommentModel>? comments,
    String? error,
    bool? isUpdating,
  }){
    return HomeState(
      isLoading: isLoading ?? this.isLoading,
      comments: comments ?? this.comments,
      error: error,
      isUpdating: isUpdating ?? this.isUpdating,
    );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [isLoading, comments, error, isUpdating];
}