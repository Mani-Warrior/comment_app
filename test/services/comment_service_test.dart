import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mocktail/mocktail.dart';
import 'package:ostrum/services/comment_services.dart';

class MockHttpClient extends Mock implements http.Client {}
class FakeUri extends Fake implements Uri {}

void main() {
  late MockHttpClient client;
  late CommentServices service;

  setUpAll(() {
    registerFallbackValue(FakeUri());
  });

  setUp(() {
    client = MockHttpClient();
    service = CommentServices(client);
  });

  test('fetchComments returns list when API success', () async {
    when(() => client.get(
      any(),
      headers: any(named: 'headers'),
    ))
      .thenAnswer((_) async => http.Response(
      jsonEncode([
        {
          "postId": 1,
          "id": 1,
          "name": "Test",
          "email": "test@mail.com",
          "body": "Test Body"
        }
      ]),
      200,
    ));

    final result = await service.fetchComments();

    expect(result.length, 1);
  });
}