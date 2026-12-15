import 'package:bloc_tutorial/bloc/posts/posts_bloc.dart';
import 'package:bloc_tutorial/bloc/posts/posts_event.dart';
import 'package:bloc_tutorial/bloc/posts/posts_state.dart';
import 'package:bloc_tutorial/utils/enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PostsScreen extends StatefulWidget {
  const PostsScreen({super.key});

  @override
  State<PostsScreen> createState() => _PostsScreenState();
}

class _PostsScreenState extends State<PostsScreen> {
  void initState() {
    super.initState();
    context.read<PostsBloc>().add(PostFetched());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Posts Lists"), leading: BackButton()),
      body: BlocBuilder<PostsBloc, PostsState>(
        builder: (context, state) {
          switch (state.postStatus) {
            case PostStatus.loading:
              return CircularProgressIndicator();
            case PostStatus.success:
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextFormField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "Search  here",
                      ),
                      onChanged: (filterKey) {
                        context.read<PostsBloc>().add(SearchItem(filterKey));
                      },
                    ),
                  ),
                  Expanded(
                    child: state.searchMessage.isNotEmpty
                        ? Center(child: Text(state.searchMessage.toString()))
                        : ListView.builder(
                            itemBuilder: (BuildContext context, int index) {
                              if (state.temPostList.isNotEmpty) {
                                final item = state.temPostList[index];
                                return ListTile(
                                  title: Text(item.email.toString()),
                                  subtitle: Text(item.body.toString()),
                                );
                              } else {
                                final item = state.postList[index];
                                return ListTile(
                                  title: Text(item.email.toString()),
                                  subtitle: Text(item.body.toString()),
                                );
                              }
                            },

                            itemCount: state.temPostList.isEmpty
                                ? state.postList.length
                                : state.temPostList.length,
                          ),
                  ),
                ],
              );
            case PostStatus.failure:
              return Center(child: Text(state.message.toString()));
          }
        },
      ),
    );
  }
}
