
import 'package:csas_movies_app/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:csas_movies_app/presentation/views/views.dart';

class HomeScreen extends StatefulWidget {
  final int pageIndex;
  const HomeScreen({
    super.key, 
  required this.pageIndex});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with AutomaticKeepAliveClientMixin {

  late PageController pageController;

  @override
  void initState() {
    super.initState();
    pageController=PageController(keepPage: true);
    
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  final viewRoutes= <Widget> [
    const HomeView(),
    const PopularView(),
    const FavoritesView()

  ];


  @override
  Widget build(BuildContext context) {
    super.build(context);
    if(pageController.hasClients){
      pageController.animateToPage(
        widget.pageIndex, 
      duration: Duration(milliseconds: 300), 
      curve: Curves.easeInOut);
    }
    else{
      pageController=PageController(initialPage: widget.pageIndex);
    }
    return Scaffold(
      body:PageView(
        physics: NeverScrollableScrollPhysics(),
        controller: pageController,
        children: viewRoutes,

      ),
      bottomNavigationBar: CustomBottomNavigation(
        currentIndex: widget.pageIndex,

      ),
    );
  }
  
  @override

  bool get wantKeepAlive => true;
}