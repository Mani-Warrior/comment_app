import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:ostrum/repositories/comment_repository.dart';
import 'package:ostrum/screens/home/cubit/home_state.dart';

import '../../../models/comment_model.dart';

class HomeCubit extends HydratedCubit<HomeState>{
  final CommentRepository repository;
  HomeCubit(this.repository):super(HomeState());


  Future<void> fetchComments() async {
    if (state.comments.isEmpty) {
      emit(state.copyWith(isLoading: true, isUpdating: false));
    }else{
      emit(state.copyWith(isUpdating: true));
    }
    try{
      final comments = await repository.getComments();
      print("Api called");
      emit(state.copyWith(isLoading: false, comments: comments, error: null, isUpdating: false));
    }catch(e){
      emit(state.copyWith(
        isLoading: false,
        error: e.toString(),
        isUpdating: false
      ));
    }
  }

  Future<void> resetState() async {
    emit(const HomeState());
    await clear();
  }

  @override
  HomeState? fromJson(Map<String, dynamic> json) {
    return HomeState(
      isLoading: json['isLoading'] ?? false,
      comments: (json['comments'] as List).map((e) => CommentModel.fromJson(e)).toList(),
      error: json['error'],
      isUpdating: json['isUpdating'] ?? false,
    );
  }

  @override
  Map<String, dynamic>? toJson(HomeState state) {
    return {
      'isLoading': state.isLoading,
      'comments': state.comments.map((e) => e.toJson()).toList(),
      'error': state.error,
      'isUpdating': state.isUpdating,
    };
  }
}