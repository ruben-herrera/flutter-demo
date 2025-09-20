import 'package:app_demo/screens/screends.dart';
import 'package:go_router/go_router.dart';

// GoRouter configuration
final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => ProductListScreen()),
    GoRoute(
      path: '/product/:id',
      builder: (context, state) {
        // Access the 'id' parameter from state.pathParameters
        final String productId = state.pathParameters['id']!; 
        return DetailScreen(id: productId);
        
      },
    ),
  ],
);
