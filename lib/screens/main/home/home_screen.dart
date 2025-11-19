import 'package:flutter/material.dart';
import 'package:hellobajar/core/constants/app_constants.dart';
import 'package:hellobajar/providers/home_provider.dart';
import 'package:hellobajar/screens/main/home/components/animated_search_bar.dart';
import 'package:hellobajar/screens/main/home/components/auto_slider.dart';
import 'package:hellobajar/screens/main/home/components/categories_section.dart';
import 'package:hellobajar/screens/main/home/components/product_section.dart';
import 'package:hellobajar/widgets/loading_view.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeProvider>().loadHome();
    });
  }

  @override
  Widget build(BuildContext context) {
    final home = context.watch<HomeProvider>();
    
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: home.loading
            ? const LoadingView()
            : home.error != null
                ? _buildErrorView(home.error!)
                : RefreshIndicator(
                    onRefresh: () => context.read<HomeProvider>().loadHome(),
                    child: CustomScrollView(
                      slivers: [
                        // Header with Logo and Search Bar
                        SliverToBoxAdapter(
                          child: _buildHeader(context),
                        ),
                        
                        // Auto Slider
                        if (home.sliders.isNotEmpty)
                          SliverToBoxAdapter(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              child: AutoSlider(sliders: home.sliders),
                            ),
                          ),
                        
                        const SliverToBoxAdapter(child: SizedBox(height: 20)),
                        
                        // Categories Section
                        if (home.categories.isNotEmpty)
                          SliverToBoxAdapter(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              child: CategoriesSection(categories: home.categories),
                            ),
                          ),
                        
                        const SliverToBoxAdapter(child: SizedBox(height: 24)),
                        
                        // Featured Products
                        if (home.featuredProducts.isNotEmpty)
                          SliverToBoxAdapter(
                            child: ProductSection(
                              title: 'Featured Products',
                              products: home.featuredProducts,
                            ),
                          ),
                        
                        const SliverToBoxAdapter(child: SizedBox(height: 24)),
                        
                        // Best Offers
                        if (home.bestOffersProducts.isNotEmpty)
                          SliverToBoxAdapter(
                            child: ProductSection(
                              title: 'Best Offers',
                              products: home.bestOffersProducts,
                            ),
                          ),
                        
                        const SliverToBoxAdapter(child: SizedBox(height: 32)),
                      ],
                    ),
                  ),
      ),
    );
  }

Widget _buildHeader(BuildContext context) {
  return Container(
    padding: const EdgeInsets.all(16),
    child: Row(
      children: [
        Image.asset(
          AppConstants.appLogo,
          height: 40,
          width: 40,
          errorBuilder: (context, error, stackTrace) {
            return const Icon(Icons.shopping_bag, size: 40);
          },
        ),
        const SizedBox(width: 16),
        Expanded(
          child: const AnimatedSearchBar(),
        ),
      ],
    ),
  );
}

  Widget _buildErrorView(String error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              'Oops! Something went wrong',
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              error,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => context.read<HomeProvider>().loadHome(),
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


