import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:mocktail/mocktail.dart';

import 'package:ostrum/models/comment_model.dart';
import 'package:ostrum/repositories/comment_repository.dart';
import 'package:ostrum/screens/home/cubit/home_cubit.dart';
import 'package:ostrum/screens/home/cubit/home_state.dart';

class MockCommentRepository extends Mock implements CommentRepository {}

class MockStorage extends Mock implements Storage {}


void _stubEmptyStorage(MockStorage storage) {
  when(() => storage.read(any())).thenReturn(null);
  when(() => storage.write(any(), any<dynamic>())).thenAnswer((_) async {});
  when(() => storage.delete(any())).thenAnswer((_) async {});
  when(() => storage.clear()).thenAnswer((_) async {});
  when(() => storage.close()).thenAnswer((_) async {});
}

void _stubStorageWithCache(MockStorage storage, Map<String, dynamic> cachedJson) {
  when(() => storage.read(any())).thenReturn(cachedJson);
  when(() => storage.write(any(), any<dynamic>())).thenAnswer((_) async {});
  when(() => storage.delete(any())).thenAnswer((_) async {});
  when(() => storage.clear()).thenAnswer((_) async {});
  when(() => storage.close()).thenAnswer((_) async {});
}


final _comments = [
  CommentModel(
    postId: 1,
    id: 1,
    name: 'Test',
    email: 'test@mail.com',
    body: 'Body',
  ),
];


void main() {
  late MockCommentRepository repository;
  late MockStorage storage;

  setUp(() {
    repository = MockCommentRepository();
    storage = MockStorage();
    _stubEmptyStorage(storage);
    HydratedBloc.storage = storage;
  });


  test('initial state is HomeState', () {
    when(() => repository.getComments()).thenAnswer((_) async => []);
    final cubit = HomeCubit(repository);
    expect(cubit.state, const HomeState());
    cubit.close();
  });

  blocTest<HomeCubit, HomeState>(
  'emits [isLoading true] then [comments] when hydrated bloc empty',
  setUp: () {
    _stubEmptyStorage(storage);
    when(() => repository.getComments()).thenAnswer((_) async => _comments);
  },
  build: () => HomeCubit(repository),
  act: (cubit) => cubit.fetchComments(),
  expect: () => [
    const HomeState(isLoading: true),
    HomeState(isLoading: false, comments: _comments),
  ],
);

  blocTest<HomeCubit, HomeState>(
    'emits [isLoading true] then [error] when repo throws',
    setUp: () {
      _stubEmptyStorage(storage);
      when(() => repository.getComments()).thenThrow(Exception('network'));
    },
    build: () => HomeCubit(repository),
    act: (cubit) => cubit.fetchComments(),
    expect: () => [
      const HomeState(isLoading: true),
      const HomeState(isLoading: false, error: 'Exception: network'),
    ],
  );

  blocTest<HomeCubit, HomeState>(
    'emits [isUpdating true] then [comments] when hydrated bloc not empty',
    setUp: () {
      _stubStorageWithCache(storage, {
        'isLoading': false,
        'isUpdating': false,
        'error': null,
        'comments': _comments.map((e) => e.toJson()).toList(),
      });
      when(() => repository.getComments()).thenAnswer((_) async => _comments);
    },
    build: () => HomeCubit(repository),
    act: (cubit) => cubit.fetchComments(),
    expect: () => [
      HomeState(isUpdating: true, comments: _comments),
      HomeState(isUpdating: false, comments: _comments),
    ],
    verify: (_) => verify(() => repository.getComments()).called(1),
  );

  blocTest<HomeCubit, HomeState>(
    'emits [isUpdating true] then [error, comments] when repo throws',
    setUp: () {
      _stubStorageWithCache(storage, {
        'isLoading': false,
        'isUpdating': false,
        'error': null,
        'comments': _comments.map((e) => e.toJson()).toList(),
      });
      when(() => repository.getComments()).thenThrow(Exception('network'));
    },
    build: () => HomeCubit(repository),
    act: (cubit) => cubit.fetchComments(),
    expect: () => [
      HomeState(isUpdating: true, comments: _comments),
      HomeState(
        isUpdating: false,
        comments: _comments,
        error: 'Exception: network',
      ),
    ],
  );


  blocTest<HomeCubit, HomeState>(
    'emits initial HomeState and clears storage',
    setUp: () {
      _stubEmptyStorage(storage);
      when(() => repository.getComments()).thenAnswer((_) async => _comments);
    },
    build: () => HomeCubit(repository),
    act: (cubit) => cubit.resetState(),
    expect: () => [const HomeState()],
    verify: (_) => verify(() => storage.delete(any())).called(1),
  );
}