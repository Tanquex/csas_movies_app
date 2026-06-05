import 'package:card_swiper/card_swiper.dart';
import 'package:csas_movies_app/domain/domain.dart';
import 'package:flutter/material.dart';

class MoviesSlideshow extends StatelessWidget {

  final List<Movie> movies;
  const MoviesSlideshow({
    super.key,
    required this.movies
    });

  @override
  Widget build(BuildContext context) {
    final color= Theme.of(context).colorScheme;
    
    return movies.isNotEmpty ? SizedBox(
      height: 200,
      width:double.infinity,
      child: Swiper(
        itemCount: movies.length,
        itemBuilder: (context, index) => Placeholder(),
        ),
    ): SizedBox();
  }
}

//! git commit -m "fix: configuracion de la pantalla principal"