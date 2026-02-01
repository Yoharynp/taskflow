import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:taskflow/src/features/board/presentation/screens/board_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/board',
  routes: [
    GoRoute(
      path: '/board',
      name: 'board',
      builder: (context, state) => const BoardScreen(),
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    body: Center(
      child: Text('Página no encontrada: ${state.uri}'),
    ),
  ),
);
