import 'package:flutter/material.dart';
import 'package:jdpz_movies_app/config/helpers/huma_formats.dart';

class MovieRaiting extends StatelessWidget {
  final double voteAverage;
  const MovieRaiting({super.key, required this.voteAverage});

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme;
    return SizedBox(
      width: 200,
      child: Row(
        children: [
          Icon(Icons.star_half, color: Colors.yellow.shade800),
          const SizedBox(width: 3),
          Text(HumaFormats.number(voteAverage), style: textStyle.bodyMedium),
        ],
      ),
    );
  }
}
