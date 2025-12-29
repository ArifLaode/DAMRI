import 'package:damri/Screens/Camera/process_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:damri/Screens/Homescreen/home.dart';
import 'package:damri/Screens/Camera/camera_screen.dart';
import 'package:damri/Screens/third.dart';

final GoRouter appRouter = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
          path: '/camera',
        builder: (context, state) => const CameraScreen(),
      ),
      GoRoute(path: '/third', builder: (context, state) => const ThirdScreen()),
      GoRoute(
          path: '/camera/process',
          builder: (context, state) {
            final qr = state.extra as String;
            return ProcessScreen(qr: qr);
          }
      )
    ]);
