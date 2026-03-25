import 'package:flutter/material.dart';
import 'package:ostrum/repositories/comment_repository.dart';
import 'package:ostrum/screens/home/home.dart';

class SplashScreen extends StatefulWidget {
  final CommentRepositoryImpl commentRepositoryImpl;
  const SplashScreen(this.commentRepositoryImpl, {super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState(){
    super.initState();
    navigateToHome();
  }

  void navigateToHome() {
    Future.delayed(Duration(seconds: 2),(){
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => HomeWrapper(widget.commentRepositoryImpl),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Icon(Icons.flight_outlined, size: 95,),
      ),
    );
  }
}
