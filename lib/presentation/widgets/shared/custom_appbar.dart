import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final titleStyle = Theme.of(context).textTheme.titleMedium;
    return SafeArea(
      bottom: false,
      left: false,
      child: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
        child: SizedBox(
          width: double.infinity,
          child: Row(
            children: [
              Icon(Icons.movie_outlined, size: 30, color: colors.primary),
              SizedBox(width: 5),
              Text('Peliculas TMDB', style: titleStyle),
              Spacer(),
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.search_rounded,
                  size: 30,
                  color: colors.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
