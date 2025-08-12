import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pruebatecnica/presentation/screens/screens.dart';
import 'package:pruebatecnica/presentation/providers/authProvider/authProvider.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authProvider);

  return GoRouter(
    initialLocation: '/login',
    redirect: (context, state) {
      final isLoggedIn = authState.isLoggedIn;
      final loggingIn = state.matchedLocation == '/login';

      if (!isLoggedIn && !loggingIn) {
        return '/login';
      }

      if (isLoggedIn && loggingIn) {
        return '/home';
      }

      return null;
    },

    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
      GoRoute(
        path: '/patient/list',
        builder: (context, state) => const ListPatientScreen(),
      ),
      GoRoute(
        path: '/doctor/create',
        builder: (context, state) => const CreateDoctorScreen(),
      ),
      GoRoute(
        path: '/patient/edit',
        builder: (context, state) => const EditPatientScreen(),
      ),
      GoRoute(
        path: '/doctor/list',
        builder: (context, state) => const ListDoctorScreen(),
      ),
      
    ],
  );
});
