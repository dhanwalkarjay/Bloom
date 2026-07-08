import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../screens/category/category_screen.dart';
import '../../screens/home/home_screen.dart';
import '../../screens/onboarding/login_screen.dart';
import '../../screens/onboarding/otp_screen.dart';
import '../../screens/splash/splash_screen.dart';
import '../../widgets/common/bottom_nav_bar.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      name: 'splash',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/onboarding',
      name: 'onboarding',
      builder: (context, state) =>
          const PlaceholderRouteScreen(routeName: 'onboarding'),
    ),
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/otp-verify',
      name: 'otpVerify',
      builder: (context, state) {
        final phone = state.uri.queryParameters['phone'] ?? '';
        return OtpScreen(phoneNumber: phone);
      },
    ),
    ShellRoute(
      builder: (context, state, child) => MainShell(child: child),
      routes: [
        GoRoute(
          path: '/home',
          name: 'home',
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: '/lux-landing',
          name: 'luxLanding',
          builder: (context, state) =>
              const PlaceholderRouteScreen(routeName: 'luxLanding'),
        ),
        GoRoute(
          path: '/category',
          name: 'category',
          builder: (context, state) {
            final occasion = state.uri.queryParameters['occasion'];
            return CategoryScreen(occasion: occasion);
          },
        ),
        GoRoute(
          name: 'categoryOccasion',
          path: '/category/:occasion',
          builder: (context, state) {
            final occasion = state.pathParameters['occasion'];
            return CategoryScreen(occasion: occasion);
          },
        ),
        GoRoute(
          path: '/order-history',
          name: 'orderHistory',
          builder: (context, state) =>
              const PlaceholderRouteScreen(routeName: 'orderHistory'),
        ),
        GoRoute(
          path: '/profile',
          name: 'profile',
          builder: (context, state) =>
              const PlaceholderRouteScreen(routeName: 'profile'),
        ),
      ],
    ),
    GoRoute(
      path: '/product-detail/:id',
      name: 'productDetail',
      builder: (context, state) =>
          const PlaceholderRouteScreen(routeName: 'productDetail'),
    ),
    GoRoute(
      path: '/bouquet-builder',
      name: 'bouquetBuilder',
      builder: (context, state) =>
          const PlaceholderRouteScreen(routeName: 'bouquetBuilder'),
    ),
    GoRoute(
      path: '/addons',
      name: 'addons',
      builder: (context, state) =>
          const PlaceholderRouteScreen(routeName: 'addons'),
    ),
    GoRoute(
      path: '/cart',
      name: 'cart',
      builder: (context, state) =>
          const PlaceholderRouteScreen(routeName: 'cart'),
    ),
    GoRoute(
      path: '/address-select',
      name: 'addressSelect',
      builder: (context, state) =>
          const PlaceholderRouteScreen(routeName: 'addressSelect'),
    ),
    GoRoute(
      path: '/delivery-slot',
      name: 'deliverySlot',
      builder: (context, state) =>
          const PlaceholderRouteScreen(routeName: 'deliverySlot'),
    ),
    GoRoute(
      path: '/payment',
      name: 'payment',
      builder: (context, state) =>
          const PlaceholderRouteScreen(routeName: 'payment'),
    ),
    GoRoute(
      path: '/order-confirmation',
      name: 'orderConfirmation',
      builder: (context, state) =>
          const PlaceholderRouteScreen(routeName: 'orderConfirmation'),
    ),
    GoRoute(
      path: '/order-tracking',
      name: 'orderTracking',
      builder: (context, state) =>
          const PlaceholderRouteScreen(routeName: 'orderTracking'),
    ),
    GoRoute(
      path: '/support',
      name: 'support',
      builder: (context, state) =>
          const PlaceholderRouteScreen(routeName: 'support'),
    ),
    GoRoute(
      path: '/reviews',
      name: 'reviews',
      builder: (context, state) =>
          const PlaceholderRouteScreen(routeName: 'reviews'),
    ),
    GoRoute(
      path: '/florist-dashboard',
      name: 'floristDashboard',
      builder: (context, state) =>
          const PlaceholderRouteScreen(routeName: 'floristDashboard'),
    ),
    GoRoute(
      path: '/florist-inventory',
      name: 'floristInventory',
      builder: (context, state) =>
          const PlaceholderRouteScreen(routeName: 'floristInventory'),
    ),
    GoRoute(
      path: '/admin-dashboard',
      name: 'adminDashboard',
      builder: (context, state) =>
          const PlaceholderRouteScreen(routeName: 'adminDashboard'),
    ),
  ],
);

class MainShell extends StatelessWidget {
  const MainShell({super.key, required this.child});

  final Widget child;

  int _navigationIndexForLocation(String location) {
    if (location.startsWith('/lux-landing')) {
      return 1;
    }
    if (location.startsWith('/category')) {
      return 2;
    }
    if (location.startsWith('/order-history')) {
      return 3;
    }
    if (location.startsWith('/profile')) {
      return 4;
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    final currentIndex = _navigationIndexForLocation(location);

    return Scaffold(
      body: child,
      bottomNavigationBar: CustomBottomNavBar(currentIndex: currentIndex),
    );
  }
}

class PlaceholderRouteScreen extends StatelessWidget {
  const PlaceholderRouteScreen({super.key, required this.routeName});

  final String routeName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text(routeName)));
  }
}
