import 'package:flutter/material.dart';
import 'product.dart';

class WriteReviewScreen extends StatefulWidget {
  final Product? product;

  const WriteReviewScreen({super.key, this.product});

  @override
  State<WriteReviewScreen> createState() => _WriteReviewScreenState();
}

class _WriteReviewScreenState extends State<WriteReviewScreen> {
  int _rating = 0;
  final TextEditingController _reviewController = TextEditingController();
  final TextEditingController _titleController = TextEditingController();

  Color get _darkNavy => const Color(0xFF131D31);
  Color get _textGrey => const Color(0xFF6B7280);
  Color get _borderColor => const Color(0xFFE5E7EB);

  @override
  void dispose() {
    _reviewController.dispose();
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: _darkNavy),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Write a Review',
          style: TextStyle(
            fontFamily: 'Serif',
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: _darkNavy,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // PRODUCT INFO
                if (widget.product != null)
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF7F8FA),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            color: Colors.white,
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: Image.asset(
                            widget.product!.image,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Icon(
                              Icons.image_outlined,
                              color: _textGrey,
                              size: 22,
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.product!.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontFamily: 'Serif',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: _darkNavy,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                widget.product!.subtitle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: _textGrey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF7F8FA),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      'No product selected',
                      style: TextStyle(fontSize: 13, color: _textGrey),
                    ),
                  ),

                const SizedBox(height: 28),

                // RATING
                const Text(
                  'YOUR RATING',
                  style: TextStyle(
                    fontSize: 11,
                    letterSpacing: 2.0,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF9E9DAA),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: List.generate(5, (index) {
                    return GestureDetector(
                      onTap: () => setState(() => _rating = index + 1),
                      child: Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: Icon(
                          index < _rating ? Icons.star : Icons.star_border,
                          size: 36,
                          color: index < _rating
                              ? const Color(0xFFB8860B)
                              : _textGrey,
                        ),
                      ),
                    );
                  }),
                ),

                const SizedBox(height: 28),

                // TITLE
                const Text(
                  'REVIEW TITLE',
                  style: TextStyle(
                    fontSize: 11,
                    letterSpacing: 2.0,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF9E9DAA),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    border: Border.all(color: _borderColor),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: TextField(
                    controller: _titleController,
                    style: TextStyle(fontSize: 14, color: _darkNavy),
                    decoration: InputDecoration(
                      hintText: 'Summarize your experience',
                      hintStyle: TextStyle(fontSize: 13, color: _textGrey),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // REVIEW
                const Text(
                  'YOUR REVIEW',
                  style: TextStyle(
                    fontSize: 11,
                    letterSpacing: 2.0,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF9E9DAA),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(color: _borderColor),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: TextField(
                    controller: _reviewController,
                    maxLines: 6,
                    style: TextStyle(fontSize: 14, color: _darkNavy),
                    decoration: InputDecoration(
                      hintText: 'Share your experience with this product...',
                      hintStyle: TextStyle(fontSize: 13, color: _textGrey),
                      border: InputBorder.none,
                      isDense: true,
                    ),
                  ),
                ),

                const SizedBox(height: 32),

                // SUBMIT
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_rating == 0) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Please select a rating'),
                            duration: Duration(seconds: 1),
                          ),
                        );
                        return;
                      }
                      if (_reviewController.text.trim().isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Please write your review'),
                            duration: Duration(seconds: 1),
                          ),
                        );
                        return;
                      }
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Thank you for your review!'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _darkNavy,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'SUBMIT REVIEW',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.verified_outlined, size: 12, color: _textGrey),
                      const SizedBox(width: 4),
                      Text(
                        'Verified reviews only',
                        style: TextStyle(fontSize: 11, color: _textGrey),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
