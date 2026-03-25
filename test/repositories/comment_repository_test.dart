import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ostrum/models/comment_model.dart';
import 'package:ostrum/repositories/comment_repository.dart';
import 'package:ostrum/services/comment_services.dart';

class MockCommentService extends Mock implements CommentServices {}

void main() {
  late MockCommentService service;
  late CommentRepositoryImpl repository;

  setUp(() {
    service = MockCommentService();
    repository = CommentRepositoryImpl(service);
  });

  test('getComments returns comments from service', () async {
    final comments = [
      CommentModel(
        postId: 1,
        id: 1,
        name: "Test",
        email: "test@mail.com",
        body: "Body",
      )
    ];

    when(() => service.fetchComments()).thenAnswer((_) async => comments);

    final result = await repository.getComments();

    expect(result, comments);
  });
}