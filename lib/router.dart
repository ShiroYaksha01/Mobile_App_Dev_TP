import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'exercises/exercise1.dart';
import 'exercises/exercise2.dart';
import 'exercises/exercise3.dart';
import 'exercises/exercise4.dart';
import 'exercises/exercise5.dart';

final goRouter = GoRouter(
  initialLocation: '/home',
  routes: [
    GoRoute(
      path: '/home',
      builder: (context, state) => const DashboardScreen(),
      routes: [
        GoRoute(
          path: 'item/:id',
          builder: (context, state) {
            final id = state.pathParameters['id'] ?? 'unknown';
            return ItemDetailScreen(itemId: id);
          },
        ),
      ],
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: '/catalog',
      builder: (context, state) => const ProductCardScreen(),
    ),
    GoRoute(
      path: '/checkout',
      builder: (context, state) => const CheckoutScreen(),
    ),
  ],
);
