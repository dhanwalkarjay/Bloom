import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../screens/category/category_screen.dart';
import '../../screens/home/home_screen.dart';
import '../../screens/onboarding/login_screen.dart';
import '../../screens/onboarding/otp_screen.dart';
import '../../screens/splash/splash_screen.dart';
import '../../screens/lux/lux_landing_screen.dart';
import '../../screens/product_detail/product_detail_screen.dart';
import '../../screens/bouquet_builder/bouquet_builder_screen.dart';
import '../../screens/cart/cart_screen.dart';
import '../../screens/addons/addons_screen.dart';
import '../../screens/address/address_select_screen.dart';
import '../../screens/delivery_slot/delivery_slot_screen.dart';
import '../../screens/payment/payment_screen.dart';
import '../../screens/order_confirmation/order_confirmation_screen.dart';
import '../../screens/order_tracking/order_tracking_screen.dart';
import '../../screens/order_history/order_history_screen.dart';
import '../../screens/profile/profile_screen.dart';
import '../../screens/support/support_screen.dart';
import '../../screens/reviews/reviews_screen.dart';
import '../../screens/florist/florist_dashboard_screen.dart';
import '../../screens/florist/florist_inventory_screen.dart';
import '../../screens/admin/admin_dashboard_screen.dart';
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
          builder: (context, state) => const LuxLandingScreen(),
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
          builder: (context, state) => const OrderHistoryScreen(),
        ),
        GoRoute(
          path: '/profile',
          name: 'profile',
          builder: (context, state) => const ProfileScreen(),
        ),
      ],
    ),
    GoRoute(
      path: '/product-detail/:id',
      name: 'productDetail',
      builder: (context, state) {
        final id = state.pathParameters['id'] ?? '';
        return ProductDetailScreen(id: id);
      },
    ),
    GoRoute(
      path: '/bouquet-builder',
      name: 'bouquetBuilder',
      builder: (context, state) => const BouquetBuilderScreen(),
    ),
    GoRoute(
      path: '/addons',
      name: 'addons',
      builder: (context, state) => const AddonsScreen(),
    ),
    GoRoute(
      path: '/cart',
      name: 'cart',
      builder: (context, state) => const CartScreen(),
    ),
    GoRoute(
      path: '/address-select',
      name: 'addressSelect',
      builder: (context, state) => const AddressSelectScreen(),
    ),
    GoRoute(
      path: '/delivery-slot',
      name: 'deliverySlot',
      builder: (context, state) => const DeliverySlotScreen(),
    ),
    GoRoute(
      path: '/payment',
      name: 'payment',
      builder: (context, state) => const PaymentScreen(),
    ),
    GoRoute(
      path: '/order-confirmation',
      name: 'orderConfirmation',
      builder: (context, state) => const OrderConfirmationScreen(),
    ),
    GoRoute(
      path: '/order-tracking',
      name: 'orderTracking',
      builder: (context, state) => const OrderTrackingScreen(),
    ),
    GoRoute(
      path: '/support',
      name: 'support',
      builder: (context, state) => const SupportScreen(),
    ),
    GoRoute(
      path: '/reviews',
      name: 'reviews',
      builder: (context, state) => const ReviewsScreen(),
    ),
    GoRoute(
      path: '/florist-dashboard',
      name: 'floristDashboard',
      builder: (context, state) => const FloristDashboardScreen(),
    ),
    GoRoute(
      path: '/florist-inventory',
      name: 'floristInventory',
      builder: (context, state) => const FloristInventoryScreen(),
    ),
    GoRoute(
      path: '/admin-dashboard',
      name: 'adminDashboard',
      builder: (context, state) => const AdminDashboardScreen(),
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
