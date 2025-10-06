import 'package:go_router/go_router.dart';
import 'package:todo_colaborativo/features/about/about.dart';
import 'package:todo_colaborativo/features/home/presentation/pages/home.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      name: 'home',
      path: '/',
      builder: (context, state) => MyHomePage(title: 'Home Page'),
    ),
    GoRoute(
      name: 'about',
      path: '/about',
      builder: (context, state) => AboutPage(title: 'About'),
    ),
  ],
);