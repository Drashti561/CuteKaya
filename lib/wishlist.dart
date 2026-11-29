import 'package:flutter/material.dart';
import 'custom_scaffold.dart';
import 'product.dart';
import 'product_description.dart';
import 'package:cutekaya/services/wishlist_api.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  List<Product> favoriteItems = [];
  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    loadWishlist();
  }

  // =====================================================
  // LOAD WISHLIST FROM DATABASE
  // =====================================================
  Future<void> loadWishlist() async {
    if (!mounted) return;

    setState(() {
      isLoading = true;
      errorMessage = '';
    });

    try {
      final items = await WishlistApi.getWishlist();

      if (!mounted) return;

      setState(() {
        favoriteItems = items;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = e.toString();
        isLoading = false;
      });
    }
  }

  // =====================================================
  // REMOVE FROM WISHLIST DATABASE
  // =====================================================
  Future<void> removeWishlist(Product product) async {
    final productId = product.productId;

    if (productId == null || productId <= 0) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Product ID not found')));
      return;
    }

    try {
      await WishlistApi.removeWishlist(productId);

      if (!mounted) return;

      setState(() {
        favoriteItems.removeWhere((item) => item.productId == productId);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Removed from wishlist'),
          backgroundColor: Colors.black,
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  // =====================================================
  // ADD TO CART
  // =====================================================
  void addToBag(Product product) {
    final alreadyAdded = ProductDescriptionScreen.cartItems.any(
      (item) => item.productId == product.productId,
    );

    if (!alreadyAdded) {
      ProductDescriptionScreen.cartItems.add(product);
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          alreadyAdded
              ? '${product.title} is already in your bag'
              : '${product.title} added to bag',
        ),
        backgroundColor: Colors.black,
      ),
    );
  }

  // =====================================================
  // PRODUCT IMAGE
  // =====================================================
  Widget productImage(String image) {
    if (image.isEmpty) {
      return Container(
        height: 270,
        width: double.infinity,
        color: Colors.grey.shade100,
        child: const Icon(Icons.image_not_supported, size: 50),
      );
    }

    if (image.startsWith('http://') || image.startsWith('https://')) {
      return Image.network(
        image,
        height: 270,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: 270,
            color: Colors.grey.shade100,
            child: const Icon(Icons.image_not_supported, size: 50),
          );
        },
      );
    }

    return Image.asset(
      image,
      height: 270,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          height: 270,
          color: Colors.grey.shade100,
          child: const Icon(Icons.image_not_supported, size: 50),
        );
      },
    );
  }

  // =====================================================
  // WISHLIST PRODUCT CARD
  // =====================================================
  Widget wishlistCard(Product product) {
    return Container(
      margin: const EdgeInsets.only(bottom: 22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // PRODUCT IMAGE
          Stack(
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          ProductDescriptionScreen(product: product),
                    ),
                  );
                },
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(12),
                  ),
                  child: productImage(product.image),
                ),
              ),

              // REMOVE WISHLIST
              Positioned(
                top: 12,
                right: 12,
                child: InkWell(
                  onTap: () => removeWishlist(product),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.favorite,
                      color: Colors.red,
                      size: 22,
                    ),
                  ),
                ),
              ),

              // PRODUCT TAG
              if (product.tag != null && product.tag!.isNotEmpty)
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      product.tag!,
                      style: const TextStyle(
                        fontSize: 10,
                        letterSpacing: 1,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
            ],
          ),

          // PRODUCT DETAILS
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.title.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  product.subtitle,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 12,
                    letterSpacing: 0.5,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  product.price,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 16),

                // ADD TO BAG BUTTON
                SizedBox(
                  width: double.infinity,
                  height: 45,
                  child: ElevatedButton(
                    onPressed: () => addToBag(product),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    child: const Text(
                      'ADD TO BAG',
                      style: TextStyle(fontSize: 12, letterSpacing: 1.5),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // EMPTY WISHLIST
  // =====================================================
  Widget emptyWishlist() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite_border, size: 75, color: Colors.grey.shade400),

            const SizedBox(height: 20),

            const Text(
              'Your wishlist is empty',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 10),

            Text(
              'Save your favorite products here.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }

  // =====================================================
  // BUILD
  // =====================================================
  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      currentIndex: 2,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 25, 20, 8),
              child: Text(
                'CURATED FOR YOU',
                style: TextStyle(
                  fontSize: 11,
                  letterSpacing: 2.5,
                  color: Colors.grey,
                ),
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Saved Favorites',
                style: TextStyle(fontSize: 27, fontWeight: FontWeight.w600),
              ),
            ),

            const SizedBox(height: 20),

            // WISHLIST BODY
            Expanded(
              child: isLoading
                  ? const Center(
                      child: CircularProgressIndicator(color: Colors.black),
                    )
                  : errorMessage.isNotEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.error_outline, size: 45),

                          const SizedBox(height: 12),

                          const Text('Unable to load wishlist'),

                          const SizedBox(height: 12),

                          ElevatedButton(
                            onPressed: loadWishlist,
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    )
                  : favoriteItems.isEmpty
                  ? emptyWishlist()
                  : RefreshIndicator(
                      color: Colors.black,
                      onRefresh: loadWishlist,
                      child: ListView.builder(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        itemCount: favoriteItems.length,
                        itemBuilder: (context, index) {
                          return wishlistCard(favoriteItems[index]);
                        },
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
