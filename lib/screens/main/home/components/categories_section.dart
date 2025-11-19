
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:hellobajar/core/utils/image_helper.dart';
import 'package:hellobajar/data/models/category_model.dart';

class CategoriesSection extends StatelessWidget {
  final List<CategoryModel> categories;
  
  const CategoriesSection({super.key, required this.categories});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'Categories',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const Spacer(),
              // TextButton(
              //   onPressed: () {
              //     // Navigate to all categories
              //   },
              //   // child: const Text(
              //   //   'View All',
              //   //   style: TextStyle(color: Colors.black),
              //   // ),
              // ),
            ],
          ),
          const SizedBox(height: 16),
          _buildCategoryGrid(context),
        ],
      ),
    );
  }
    Widget _buildCategoryGrid(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 1.0,
        crossAxisSpacing: 8,
        mainAxisSpacing: 12,
      ),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        return _CategoryCard(category: categories[index]);
      },
    );
  }


}

class _CategoryCard extends StatelessWidget {
  final CategoryModel category;
  
  const _CategoryCard({required this.category});

  @override
  Widget build(BuildContext context) {
    final url = ImageHelper.getFullImageUrl(category.image);
    
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/category-products', arguments: category);
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey[300]!, width: 0.5),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              child: CachedNetworkImage(
                imageUrl: url,
                height: 50,
                width: 50,
                fit: BoxFit.contain,
                placeholder: (context, url) => Container(
                  height: 50,
                  width: 50,
                  color: Colors.grey[100],
                  child: const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  height: 50,
                  width: 50,
                  color: Colors.grey[100],
                  child: const Icon(Icons.category, color: Colors.grey),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: Text(
                category.name,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


