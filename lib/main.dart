import 'package:flutter/material.dart';

// Auth Pages
import 'auth/login.dart';
import 'auth/signup_page.dart';

// Main Screens
import 'screens/navigation_screen.dart';
import 'home.dart';

// Trading Pages
import 'pages/trade_page.dart';
import 'pages/stock_details_page.dart';

// Models
import 'package:tradersplayground/models/stock_model.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const TRADERSPLAYGROUND());
}

class TRADERSPLAYGROUND extends StatelessWidget {
  const TRADERSPLAYGROUND({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        // Use system fonts to avoid external font loading issues
        textTheme: ThemeData.dark().textTheme.apply(
          fontFamily: 'system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif',
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => LoginPage(),
        '/signup': (context) => SignUpPage(),
        '/home': (context) => const NavigationScreen(),
        '/home1': (context) => const Home(),

        // 🧭 New routes for trading and details
        '/trade': (context) {
          final stock = ModalRoute.of(context)!.settings.arguments as Stock;
          return TradePage(stock: stock);
        },
        '/stock_details': (context) {
          final stock = ModalRoute.of(context)!.settings.arguments as Stock;
          return StockDetailsPage(stock: stock);
        },
      },
    );
  }
}
