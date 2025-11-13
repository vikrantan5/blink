import 'package:flutter/material.dart';
import '../../../models/product_model.dart';
import 'product_card.dart';

class ProductGrid extends StatelessWidget {
  const ProductGrid({super.key});

  // Static product data for Phase 1
  static final List<ProductModel> products = [
    ProductModel(
      id: '1',
      name: 'Fortune Chakki Fresh Atta (100% Atta, 0% Maida)',
      imageUrl: 'https://cdn.grofers.com/cdn-cgi/image/f=auto,fit=scale-down,q=70,metadata=none,w=270/app/images/products/sliding_image/10491a.jpg',
      price: 227,
      mrp: 270,
      weight: '5 kg',
      rating: 4,
      reviewCount: 41167,
      deliveryTime: '8 MINS',
      category: 'Atta',
    ),
    ProductModel(
      id: '2',
      name: 'Aashirvaad Shudh Chakki Atta (100% Atta, 0% Maida)',
      imageUrl: 'https://cdn.grofers.com/cdn-cgi/image/f=auto,fit=scale-down,q=70,metadata=none,w=270/app/images/products/sliding_image/493962a.jpg',
      price: 239,
      mrp: 283,
      weight: '5 kg',
      rating: 5,
      reviewCount: 92408,
      deliveryTime: '8 MINS',
      category: 'Atta',
    ),
    ProductModel(
      id: '3',
      name: 'Ganesh Whole Wheat Chakki Atta',
      imageUrl: 'https://cdn.grofers.com/cdn-cgi/image/f=auto,fit=scale-down,q=70,metadata=none,w=270/app/images/products/sliding_image/479043a.jpg',
      price: 168,
      mrp: 200,
      weight: '5 kg',
      rating: 4,
      reviewCount: 9108,
      deliveryTime: '8 MINS',
      category: 'Atta',
    ),
    ProductModel(
      id: '4',
      name: 'Fortune Xpert Pro Immunity Edible Oil',
      imageUrl: 'https://cdn.grofers.com/cdn-cgi/image/f=auto,fit=scale-down,q=70,metadata=none,w=270/app/images/products/sliding_image/404268a.jpg',
      price: 169,
      mrp: 190,
      weight: '1 ltr',
      rating: 4,
      reviewCount: 3867,
      deliveryTime: '8 MINS',
      category: 'Oil',
    ),
    ProductModel(
      id: '5',
      name: 'Fortune Sunlite Refined Sunflower Oil',
      imageUrl: 'https://cdn.grofers.com/cdn-cgi/image/f=auto,fit=scale-down,q=70,metadata=none,w=270/app/images/products/sliding_image/404269a.jpg',
      price: 152,
      mrp: 185,
      weight: '800 g',
      rating: 4,
      reviewCount: 84249,
      deliveryTime: '8 MINS',
      category: 'Oil',
    ),
    ProductModel(
      id: '6',
      name: 'Ganesh Sooji/Rava',
      imageUrl: 'https://cdn.grofers.com/cdn-cgi/image/f=auto,fit=scale-down,q=70,metadata=none,w=270/app/images/products/sliding_image/479046a.jpg',
      price: 35,
      mrp: null,
      weight: '500 g',
      rating: 5,
      reviewCount: 15576,
      deliveryTime: '8 MINS',
      category: 'Sooji',
    ),
    ProductModel(
      id: '7',
      name: 'India Gate Basmati Rice Classic',
      imageUrl: 'https://cdn.grofers.com/cdn-cgi/image/f=auto,fit=scale-down,q=70,metadata=none,w=270/app/images/products/sliding_image/10203a.jpg',
      price: 285,
      mrp: 320,
      weight: '5 kg',
      rating: 4,
      reviewCount: 12450,
      deliveryTime: '8 MINS',
      category: 'Rice',
    ),
    ProductModel(
      id: '8',
      name: 'Tata Sampann Unpolished Toor Dal',
      imageUrl: 'https://cdn.grofers.com/cdn-cgi/image/f=auto,fit=scale-down,q=70,metadata=none,w=270/app/images/products/sliding_image/484199a.jpg',
      price: 135,
      mrp: 160,
      weight: '1 kg',
      rating: 4,
      reviewCount: 8932,
      deliveryTime: '8 MINS',
      category: 'Dal',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.65,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        return ProductCard(product: products[index]);
      },
    );
  }
}
