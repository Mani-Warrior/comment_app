import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ostrum/repositories/comment_repository.dart';
import 'package:ostrum/screens/home/cubit/home_cubit.dart';
import 'package:ostrum/screens/home/cubit/home_state.dart';

class HomeWrapper extends StatelessWidget {
  final CommentRepositoryImpl commentRepositoryImpl;
  const HomeWrapper(this.commentRepositoryImpl, {super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit(commentRepositoryImpl),
        child: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  
  @override
  void initState() {
    super.initState();
    context.read<HomeCubit>().fetchComments();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Comments", style: TextStyle(fontSize: 25),),
        actions: [
          BlocBuilder<HomeCubit, HomeState>(
            buildWhen: (previous, current) => previous.isUpdating != current.isUpdating,
            builder: (context, state) {
              return state.isUpdating == true ? Container(
                padding: EdgeInsets.symmetric(horizontal: 5, vertical: 3),
                child: Text("Updating...", style: TextStyle(fontSize: 12, color: Colors.blue),),
              ) : SizedBox.shrink();
            }
          ),
          IconButton(
              onPressed: () {
                context.read<HomeCubit>().resetState();
              },
              icon: Icon(Icons.delete_outline),
          )
        ],
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state.isLoading && state.comments.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.comments.isEmpty) {
            return Center(child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("No Comments"),
                SizedBox(height: 10,),
                ElevatedButton(
                  onPressed: () async{
                    await context.read<HomeCubit>().fetchComments();
                  },
                  child: Text("Refresh"),
                )
              ],
            ));
          }

          return RefreshIndicator(
            onRefresh: () async{
              await context.read<HomeCubit>().fetchComments();
            },
            child: ListView.builder(
              itemCount: state.comments.length,
              itemBuilder: (context, index) {
                final comment = state.comments[index];
                return CommentCard(name: comment.name, email: comment.email, body: comment.body);
              },
            ),
          );
        },
      ),
    );
  }
}

class CommentCard extends StatelessWidget {
  final String name;
  final String email;
  final String body;
  const CommentCard({super.key, required this.name, required this.email, required this.body});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey[100],
            ),
            child: Icon(Icons.person, color: Colors.grey, size: 50,),
          ),
          SizedBox(width: 8,),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  name,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                Text(email, style: TextStyle(fontSize: 15),),
                Text(
                  body,
                  style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

