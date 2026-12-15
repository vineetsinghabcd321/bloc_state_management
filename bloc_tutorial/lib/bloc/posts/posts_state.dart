import 'package:bloc_tutorial/bloc/model/posts_model.dart';
import 'package:bloc_tutorial/utils/enums.dart';
import 'package:equatable/equatable.dart';

class PostsState extends Equatable {
  final PostStatus postStatus;
  final List<PostModel> postList;
  final List<PostModel> temPostList;
  final String message;
  final String searchMessage;

  const PostsState({
    this.postStatus = PostStatus.loading,
    this.postList = const <PostModel>[],
    this.temPostList = const <PostModel>[],
    this.message = '',
    this.searchMessage = '',
  });

  PostsState copyWith({
    PostStatus? postStatus,
    List<PostModel>? postList,
    List<PostModel>? temPostList,
    String? message,
    String? searchMessage,
  }) {
    return PostsState(
      postStatus: postStatus ?? this.postStatus,
      postList: postList ?? this.postList,
      temPostList: temPostList ?? this.temPostList,
      message: message ?? this.message,
      searchMessage: searchMessage ?? this.searchMessage,
    );
  }

  @override
  List<Object?> get props => [
    postStatus,
    postList,
    message,
    temPostList,
    searchMessage,
  ];
}
