import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/cart_provider.dart';
import 'providers/auth_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: MaterialApp(
        title: 'Food Delivery',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primaryColor: const Color.fromARGB(255, 242, 201, 76),
          scaffoldBackgroundColor: Colors.white,
        ),
        home: const ScaleWrapper(child: HomeScreen()),
      ),
    );
  }
}

class ScaleWrapper extends StatefulWidget {
  final Widget child;
  const ScaleWrapper({super.key, required this.child});

  @override
  State<ScaleWrapper> createState() => _ScaleWrapperState();
}

class _ScaleWrapperState extends State<ScaleWrapper> {
  @override
  Widget build(BuildContext context) {
    return InteractiveViewer(
      minScale: 1.0,
      maxScale: 1.0,
      scaleEnabled: false,
      panEnabled: true,
      child: widget.child,
    );
  }
}
