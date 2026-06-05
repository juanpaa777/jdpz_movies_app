import 'package:flutter/material.dart';
import 'package:jdpz_movies_app/presentation/widgets/movies/movies_slidesshow.dart';
import 'package:jdpz_movies_app/presentation/widgets/widgets.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          floating: true,
          flexibleSpace: FlexibleSpaceBar(
            title: CustomAppBar(),
            titlePadding: EdgeInsets.zero,

            centerTitle: false,
          ),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            return Column(
              children: [
                MoviesSlidesshow(movies: []),
                Text('data'),
                Text('data'),
              ],
            );
          }, childCount: 1),
        ),
      ],
    );
  }
}
