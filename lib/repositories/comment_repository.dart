import 'package:ostrum/models/comment_model.dart';
import 'package:ostrum/services/comment_services.dart';

abstract class CommentRepository {
  Future<List<CommentModel>> getComments();
}

class CommentRepositoryImpl implements CommentRepository{
  final CommentServices services;

  CommentRepositoryImpl(this.services);

  @override
  Future<List<CommentModel>> getComments(){
    return services.fetchComments();
  }
}