import 'package:flutter/material.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:ostrum/repositories/comment_repository.dart';
import 'package:ostrum/screens/splash/splash.dart';
import 'package:ostrum/services/comment_services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:http/http.dart' as http;

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: HydratedStorageDirectory(
      (await getApplicationDocumentsDirectory()).path,
    ),
  );
  final client = http.Client();
  final CommentServices services = CommentServices(client);
  final CommentRepositoryImpl commentRepositoryImpl = CommentRepositoryImpl(services);
  runApp(MyApp(commentRepositoryImpl));
}

class MyApp extends StatelessWidget {
  final CommentRepositoryImpl commentRepositoryImpl;
  const MyApp(this.commentRepositoryImpl, {super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      home: SplashScreen(commentRepositoryImpl),
    );
  }
}
