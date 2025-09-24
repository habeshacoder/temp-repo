
part of "post_bloc.dart";

abstract class PostState {}

class PostInitial extends PostState {}

class PostSuccess extends PostState {
  List<PostModel> posts;
  int statusCode;

  PostSuccess({required this.posts, required this.statusCode});
}

class PostFilure extends PostState {
  String message;
  int statusCode;

  PostFilure({required this.message, required this.statusCode});
}
