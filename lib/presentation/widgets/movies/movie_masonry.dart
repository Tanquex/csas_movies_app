
import 'dart:math';

import 'package:csas_movies_app/domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class MovieMasonry extends StatefulWidget {
  final List<Movie> movies;
  final VoidCallback? loadNextPage;
  const MovieMasonry({super.key, required this.movies, this.loadNextPage});

  @override
  State<MovieMasonry> createState() => _MovieMasonryState();
}

class _MovieMasonryState extends State<MovieMasonry> {
  final scrollController=ScrollController();

  @override
  void initState() {
    super.initState();
    scrollController.addListener((){
      if(widget.loadNextPage==null) return;

      if(scrollController.position.pixels+100>=scrollController.position.maxScrollExtent){
        widget.loadNextPage!();
      }
    });
    
  }

  @override
  
  void dispose() {
    scrollController.dispose();
    
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
      child:MasonryGridView.count(
        controller:scrollController,
        crossAxisCount: 3, 
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        itemCount: widget.movies.length,
        itemBuilder: (context,index){
          final random=Random();
          return SizedBox(
            height: random.nextInt(100)+80 ,
            child: Placeholder(),
          );
        }),
    );
  }
}

//! git commit -m "add: Se agrega el menu y configuracion del estilo de peliculas populares"