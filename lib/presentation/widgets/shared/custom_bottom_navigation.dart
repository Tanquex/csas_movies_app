import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomBottomNavigation extends StatelessWidget {
  final currentIndex;
  const CustomBottomNavigation({super.key, this.currentIndex});

  void onItemTapped(BuildContext context, int index) {
    context.go('/home/$index');

  }

  @override
  Widget build(BuildContext context) {
    final colors=Theme.of(context).colorScheme;
    return BottomNavigationBar(
      currentIndex:currentIndex,
      onTap: (value) => onItemTapped(context, value),
      elevation: 0,
      selectedItemColor: colors.primary,
      items:[
        BottomNavigationBarItem(
          icon:Icon(Icons.home_max),
          activeIcon: Icon(Icons.home_outlined),
          label:'Inicio'

        ),
         BottomNavigationBarItem(
          icon:Icon(Icons.movie_creation_outlined),
          activeIcon: Icon(Icons.movie_outlined),
          label:'Populares'

        ),
         BottomNavigationBarItem(
          icon:Icon(Icons.favorite_outline_outlined),
          activeIcon: Icon(Icons.favorite_outlined),
          label:'Favoritos'

        )                 
      ]
    );
  }
}
