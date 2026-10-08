import 'package:flutter/material.dart';
import 'package:cutekaya/custom_scaffold.dart';
import 'package:cutekaya/product.dart';
import 'package:cutekaya/product_description.dart';

class CategoryProductsScreen extends StatelessWidget {
  final String categoryName;

  const CategoryProductsScreen({super.key, required this.categoryName});

  List<Product> _getProducts() {
    switch (categoryName) {
      case 'Hair Care':
        return [
          Product(
            image: 'assets/images/hair_serum.png',
            title: 'Smooth & Shine Hair Serum',
            subtitle: 'HAIR OIL & SERUMS',
            price: '₹220.00',
            description:
                'A lightweight hair serum that tames frizz and adds mirror-like shine.',
            tag: 'SALE',
          ),
          Product(
            image: 'assets/images/Anti_Dandruff.png',
            title: 'Anti-Dandruff Scalp Shampoo',
            subtitle: 'DRY & ITCHY SCALP',
            price: '₹280.00',
            description:
                'Gentle clarifying shampoo to soothe dry, itchy scalp.',
          ),
          Product(
            image: 'assets/images/Spa_Concept.png',
            title: 'Spa Concept Scalp Shampoo',
            subtitle: 'DRY & ITCHY SCALP',
            price: '₹480.00',
            description:
                'A luxurious scalp shampoo for deep cleansing and nourishment.',
          ),
          Product(
            image: 'assets/images/Keratin_Shampoo.png',
            title: 'Keratin Shampoo',
            subtitle: 'SULFATE-FREE',
            price: '₹750.00',
            description:
                'Gentle keratin-infused shampoo for smooth, strong hair.',
          ),
          Product(
            image: 'assets/images/Hair_Mask.png',
            title: 'Keratin Hair Mask',
            subtitle: 'SULFATE-FREE',
            price: '₹750.00',
            description:
                'Gentle keratin-infused hair mask for smooth, strong hair.',
          ),
          Product(
            image: 'assets/images/Onion_Oil.png',
            title: 'Onion Oil',
            subtitle: 'SULFATE-FREE',
            price: '₹350.00',
            description:
                'Nourishing onion oil for hair growth and scalp health.',
          ),
        ];

      case 'Skin Care':
        return [
          Product(
            image: 'assets/images/Skin_Rejuvenating.png',
            title: 'Skin Rejuvenating Face Wash',
            subtitle: 'GLYCOLIC & SALICYLIC',
            price: '₹290.00',
            description:
                'A daily face wash with gentle exfoliants for a fresh glow.',
          ),
          Product(
            image: 'assets/images/Night_Cream.png',
            title: 'Midnight Jasmine Cream',
            subtitle: 'NIGHT RECOVERY COMPLEX',
            price: '₹380.00',
            description:
                'Overnight repair cream infused with botanical extracts.',
          ),
          Product(
            image: 'assets/images/Ubtan_Facewash.png',
            title: 'Ubtan Face Wash',
            subtitle: 'AYURVEDIC BLEND',
            price: '₹250.00',
            description:
                'Traditional ubtan formula for a naturally radiant complexion.',
          ),
          Product(
            image: 'assets/images/Glow_Facewash.png',
            title: 'Creamy Glow Face Wash',
            subtitle: 'Mordern Botanical Blend',
            price: '₹350.00',
            description:
                'A creamy face wash that gently cleanses and brightens the skin.',
          ),
          Product(
            image: 'assets/images/Herbal_Facewash.png',
            title: 'Herbal Face Wash',
            subtitle: 'AYURVEDIC BLEND',
            price: '₹280.00',
            description:
                'A herbal face wash with natural extracts for a refreshing cleanse.',
          ),
          Product(
            image: 'assets/images/Hydra_Serum.png',
            title: 'Hyaluronic Serum',
            subtitle: 'HYDRATION BOOST',
            price: '₹750.00',
            description: 'Hyaluronic Serum for deep hydration and plump skin.',
          ),
          Product(
            image: 'assets/images/Niacinamide.png',
            title: 'Niacinamide Serum',
            subtitle: 'BRIGHTENING COMPLEX',
            price: '₹650.00',
            description:
                'Niacinamide Serum for brightening and evening out skin tone.',
          ),
          Product(
            image: 'assets/images/Vitamin_C.png',
            title: 'Vitamin C Serum',
            subtitle: 'ANTIOXIDANT BOOST',
            price: '₹850.00',
            description:
                'Vitamin C Serum for brightening and protecting the skin from environmental damage.',
          ),
        ];

      case 'Bath & Body':
        return [
          Product(
            image: 'assets/images/Neem_Soap.png',
            title: 'Neem Purifying Soap',
            subtitle: 'AYURVEDIC CARE',
            price: '₹180.00',
            description: 'Handmade neem soap to cleanse and purify your skin.',
          ),
          Product(
            image: 'assets/images/Body_lotion.png',
            title: 'Flocare Body Lotion',
            subtitle: 'MARINE MINERAL BALANCE',
            price: '₹360.00',
            description:
                'Hydrating body lotion with marine minerals for soft, smooth skin.',
          ),
          Product(
            image: 'assets/images/Aloevera.png',
            title: 'Aloevera Glicerin Soap',
            subtitle: 'MARINE MINERAL BALANCE',
            price: '₹260.00',
            description:
                'Gentle aloe vera glycerin soap for soothing and moisturizing the skin.',
          ),
          Product(
            image: 'assets/images/Honey&Almond.png',
            title: 'Honey & Almond Glicerin Soap',
            subtitle: 'MARINE MINERAL BALANCE',
            price: '₹260.00',
            description:
                'Gentle Honey & Almond glycerin soap for soothing and moisturizing the skin.',
          ),
        ];
      default:
        return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    final products = _getProducts();

    return CustomScaffold(
      currentIndex: 1,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),

              // Header
              Text(
                categoryName.toUpperCase(),
                style: const TextStyle(
                  fontSize: 9,
                  letterSpacing: 2.2,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF8B8997),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                categoryName,
                style: const TextStyle(
                  fontFamily: 'Georgia',
                  fontSize: 26,
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF151824),
                ),
              ),
              const SizedBox(height: 8),
              Container(width: 32, height: 1.2, color: const Color(0xFFD4D4DC)),
              const SizedBox(height: 20),

              Text(
                '${products.length} products',
                style: const TextStyle(fontSize: 12, color: Color(0xFF8B8997)),
              ),
              const SizedBox(height: 20),

              // Grid
              if (products.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 80),
                  child: Center(
                    child: Text(
                      'No products in this category',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                )
              else
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 20,
                  childAspectRatio: 0.54,
                  children: products
                      .map((p) => _buildProductCard(context, p))
                      .toList(),
                ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProductCard(BuildContext context, Product product) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDescriptionScreen(product: product),
          ),
        );
      },
      behavior: HitTestBehavior.opaque,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              AspectRatio(
                aspectRatio: 1.0,
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFF7F8FC),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Image.asset(
                        product.image,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) => Center(
                          child: Icon(
                            Icons.image_not_supported_outlined,
                            color: Colors.grey.shade400,
                            size: 32,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              if (product.tag != null)
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 3,
                    ),
                    color: const Color(0xFF151824),
                    child: Text(
                      product.tag!.toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 8.5,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            product.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF161A28),
              height: 1.25,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            product.subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 8.5,
              letterSpacing: 0.8,
              color: Color(0xFF8B8997),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            product.price,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Color(0xFF151824),
            ),
          ),
        ],
      ),
    );
  }
}
