import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pruebatecnica/config/config.dart';

void main() => runApp(

  ProviderScope(child: MyApp())

);

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
  
    final appRouter = ref.watch(appRouterProvider);
    
    return MaterialApp.router(
      title: 'pruebaTecnica',
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter,
    );

  }
  
}