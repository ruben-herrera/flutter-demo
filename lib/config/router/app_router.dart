import 'package:app_demo/presentation/screens/screends.dart';
import 'package:go_router/go_router.dart';

// GoRouter configuration
final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => HomeScreen()),
    GoRoute(path: '/login', builder: (context, state) => LoginScreen()),
    GoRoute(path: '/products', builder: (context, state) => ProductListScreen()),
    GoRoute(path: '/products/add', builder: (context, state) => AddProductScreen()),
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
