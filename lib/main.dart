import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ft_stuff/bloc/counter/counter_bloc.dart';
import 'package:ft_stuff/bloc/placeholder/post_bloc.dart';

void main() {
  runApp(Home());
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "My App",
      home: Scaffold(
        appBar: AppBar(title: Text("My App Bar")),
        body: MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => CounterBloc()),
            BlocProvider(create: (context) => PostBloc()),
          ],
          child: CounterPage(),
        ),
      ),
    );
  }
}

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BlocBuilder<PostBloc, PostState>(
          builder: (context, state) {
            if (state is PostSuccess) {
              return ListView.builder(
                itemCount: state.posts.length,
                itemBuilder: (context, index) => Text(state.posts[index].title),
              );
            }
            return Text("No post found, sorry");
          },
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            InkWell(
              onTap: () => context.read<PostBloc>().add(PostFetch()),
              child: Text("get posts"),
            ),

            InkWell(
              onTap: () => context.read<CounterBloc>().add(DecrementEvent()),
              child: Text("dec"),
            ),
          ],
        ),
      ],
    );
  }
}
