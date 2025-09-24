import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ft_stuff/bloc/post.dart';

part 'post_event.dart';
part 'post_state.dart';

class PostBloc extends Bloc<PostEvent, PostState> {
  final Dio dio = Dio();
  PostBloc() : super(PostInitial()) {
    on<PostFetch>((event, emit) async {
      final res = await dio.get("https://jsonplaceholder.org/posts");

      debugPrint("response:  ${res.data}");
      debugPrint("extra:  ${res.extra}");
      debugPrint("status code:  ${res.statusCode}");
    });
  }
}
