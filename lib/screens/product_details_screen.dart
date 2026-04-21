import 'package:flutter/material.dart';

class ProductDetailsScreen extends StatelessWidget {
  final String productName;

  const ProductDetailsScreen({
    super.key,
    required this.productName,
  });

  IconData _getProductIcon(String name) {
    switch (name) {
      case 'لاب توب':
        return Icons.laptop;
      case 'هاتف ذكي':
        return Icons.phone_android;
      case 'سماعات':
        return Icons.headphones;
      case 'ساعة ذكية':
        return Icons.watch;
      case 'جهاز لوحي':
        return Icons.tablet;
      default:
        return Icons.shopping_bag;
    }
  }

  String _getProductPrice(String name) {
    switch (name) {
      case 'لاب توب':
        return '3,500 ريال';
      case 'هاتف ذكي':
        return '1,800 ريال';
      case 'سماعات':
        return '350 ريال';
      case 'ساعة ذكية':
        return '550 ريال';
      case 'جهاز لوحي':
        return '1,200 ريال';
      default:
        return 'غير محدد';
    }
  }

  double _getProductRating(String name) {
    switch (name) {
      case 'لاب توب':
        return 4.5;
      case 'هاتف ذكي':
        return 4.8;
      case 'سماعات':
        return 4.2;
      case 'ساعة ذكية':
        return 4.6;
      case 'جهاز لوحي':
        return 4.4;
      default:
        return 4.0;
    }
  }

  String _getProductDescription(String name) {
    switch (name) {
      case 'لاب توب':
        return 'لابتوب عالي الأداء مع معالج قوي وشاشة عالية الدقة، مناسب للألعاب والعمل.';
      case 'هاتف ذكي':
        return 'هاتف ذكي بشاشة AMOLED وكاميرا بدقة 108 ميجابكسل وبطارية تدوم طويلاً.';
      case 'سماعات':
        return 'سماعات لاسلكية مع عزل الضوضاء وجودة صوت عالية، تدعم البلوتوث 5.0.';
      case 'ساعة ذكية':
        return 'ساعة ذكية متعددة الوظائف، تقيس معدل ضربات القلب وعدد الخطوات.';
      case 'جهاز لوحي':
        return 'جهاز لوحي مثالي للدراسة والعمل، مع قلم رقمي وشاشة 10 بوصات.';
      default:
        return 'منتج عالي الجودة مع ضمان لمدة عام كامل.';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          productName,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                padding: const EdgeInsets.all(30),
                child: Icon(
                  _getProductIcon(productName),
                  size: 80,
                  color: Colors.green,
                ),
              ),
              const SizedBox(height: 20),

              Text(
                productName,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.green.shade200),
                ),
                child: Text(
                  'السعر: ${_getProductPrice(productName)}',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.green.shade700,
                  ),
                ),
              ),
              const SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ...List.generate(5, (index) {
                    return Icon(
                      index < _getProductRating(productName).floor()
                          ? Icons.star
                          : index < _getProductRating(productName)
                              ? Icons.star_half
                              : Icons.star_border,
                      color: Colors.amber,
                      size: 24,
                    );
                  }),
                  const SizedBox(width: 8),
                  Text(
                    '(${_getProductRating(productName).toStringAsFixed(1)})',
                    style: const TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      ' تفاصيل المنتج',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _getProductDescription(productName),
                      style: const TextStyle(
                        fontSize: 15,
                        height: 1.5,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Divider(),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.local_shipping, size: 18, color: Colors.grey),
                        const SizedBox(width: 8),
                        const Text('توصيل مجاني'),
                        const Spacer(),
                        const Icon(Icons.verified, size: 18, color: Colors.green),
                        const SizedBox(width: 8),
                        const Text('منتج أصلي'),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(
                          context,
                          ' تم إضافة "$productName" إلى السلة بنجاح!',
                        );
                      },
                      icon: const Icon(Icons.shopping_cart),
                      label: const Text('إضافة إلى السلة'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 55),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),

                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(
                          context,
                          ' تم إضافة "$productName" إلى المفضلة!',
                        );
                      },
                      icon: const Icon(Icons.favorite),
                      label: const Text('مفضلة'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 55),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              OutlinedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  side: BorderSide(color: Colors.grey.shade400),
                ),
                child: const Text(
                  ' رجوع',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}