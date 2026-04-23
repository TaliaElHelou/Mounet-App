import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/home_screen.dart';
import 'screens/seasonal_produce_screen.dart';
import 'screens/notification_history_screen.dart';
import 'screens/all_listings_screen.dart';
import 'screens/listing_detail_screen.dart';
import 'screens/add_listing_screen.dart';
import 'screens/received_orders_screen.dart';
import 'screens/placed_orders_screen.dart';
import 'screens/all_products_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/storage_usage_screen.dart';
import 'screens/add_post_screen.dart';
import 'screens/all_chats_screen.dart';
import 'screens/chat_detail_screen.dart';
import 'screens/account_screen.dart';
import 'screens/delivery_screen.dart';
import 'screens/order_confirmation_screen.dart';

void main() {
  runApp(const MounetApp());
}

class MounetApp extends StatelessWidget {
  const MounetApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mounet',
      theme: ThemeData(
        primarySwatch: Colors.green,
        fontFamily: 'serif',
        scaffoldBackgroundColor: Colors.white,
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/home': (context) => const HomeScreen(),
        '/seasonal-produce': (context) => const SeasonalProduceScreen(),
        '/notification-history': (context) => const NotificationHistoryScreen(),
        '/all-listings': (context) => const AllListingsScreen(),
        '/listing-detail': (context) => const ListingDetailScreen(),
        '/add-listing': (context) => const AddListingScreen(),
        '/received-orders': (context) => const ReceivedOrdersScreen(),
        '/placed-orders': (context) => const PlacedOrdersScreen(),
        '/all-products': (context) => const AllProductsScreen(),
        '/product-detail': (context) => const ProductDetailScreen(),
        '/storage-usage': (context) => const StorageUsageScreen(),
        '/add-post': (context) => const AddPostScreen(),
        '/all-chats': (context) => const AllChatsScreen(),
        '/chat-detail': (context) => const ChatDetailScreen(),
        '/account': (context) => const AccountScreen(),
        '/delivery': (context) => const DeliveryScreen(),
        '/order-confirmation': (context) => const OrderConfirmationScreen(),
      },
    );
  }
}
