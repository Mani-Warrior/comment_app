import 'package:flutter_test/flutter_test.dart';
import 'package:ostrum/models/comment_model.dart';

void main() {
  final json = {
    "postId": 1,
    "id": 2,
    "name": "Test Name",
    "email": "test@mail.com",
    "body": "Test Body"
  };

  test('CommentModel fromJson', () {
    final model = CommentModel.fromJson(json);

    expect(model.postId, 1);
    expect(model.id, 2);
    expect(model.name, "Test Name");
    expect(model.email, "test@mail.com");
    expect(model.body, "Test Body");
  });

  test('CommentModel toJson', () {
    final model = CommentModel(
      postId: 1,
      id: 2,
      name: "Test Name",
      email: "test@mail.com",
      body: "Test Body",
    );

    final result = model.toJson();

    expect(result['postId'], 1);
    expect(result['id'], 2);
    expect(result['name'], "Test Name");
    expect(result['email'], "test@mail.com");
    expect(result['body'], "Test Body");
  });
}