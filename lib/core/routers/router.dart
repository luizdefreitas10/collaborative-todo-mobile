import 'package:go_router/go_router.dart';
import 'package:todo_colaborativo/features/about/presentation/pages/about.dart';
import 'package:todo_colaborativo/features/home/presentation/pages/home.dart';

import '../../features/auth/presentation/pages/login_page.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      name: 'login',
      path: '/',
      builder: (context, state) => LoginPage(),
    ),
    GoRoute(
      name: 'home',
      path: '/home',
      builder: (context, state) => MyHomePage(title: 'Home Page'),
    ),
    GoRoute(
      name: 'about',
      path: '/about',
      builder: (context, state) => AboutPage(title: 'About'),
    ),
    
  ],
);