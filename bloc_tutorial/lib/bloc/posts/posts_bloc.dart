import 'dart:math';

import 'package:bloc_tutorial/bloc/model/posts_model.dart';
import 'package:bloc_tutorial/bloc/posts/posts_event.dart';
import 'package:bloc_tutorial/bloc/posts/posts_state.dart';
import 'package:bloc_tutorial/repository/post_repository.dart';
import 'package:bloc_tutorial/utils/enums.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PostsBloc extends Bloc<PostsEvent, PostsState> {
  List<PostModel> tempPostList = [];
  PostsBloc() : super(const PostsState()) {
    on<PostFetched>(fetchPostApi);
    on<SearchItem>(_filterList);
  }

  void fetchPostApi(PostFetched event, Emitter<PostsState> emit) async {
    await PostRepository()
        .fetchPost()
        .then((value) {
          emit(
            state.copyWith(
              postStatus: PostStatus.success,
              message: 'success',
              postList: value,
            ),
          );
        })
        .onError((error, stackTrace) {
          print(error);
          print(stackTrace);
          emit(
            state.copyWith(
              postStatus: PostStatus.failure,
              message: error.toString(),
            ),
          );
        });
  }

  void _filterList(SearchItem event, Emitter<PostsState> emit) {
    if (event.stSearch.isEmpty) {
      emit(state.copyWith(temPostList: [], searchMessage: ''));
    } else {
      tempPostList = state.postList
          .where(
            (element) => element.email
                .toString()
                .toLowerCase()
                .toString()
                .contains(event.stSearch.toString().toLowerCase()),
          )
          .toList();
      // tempPostList = state.posts.where((map)=>map.userId.toString() == event.stSearch).toList();
      if (tempPostList.isEmpty) {
        emit(
          state.copyWith(
            temPostList: tempPostList,
            searchMessage: 'No data found',
          ),
        );
      } else {
        emit(state.copyWith(temPostList: tempPostList, searchMessage: ''));
      }
    }
  }
}
