import '../../models/product_model.dart';
import '../mock/mock_lux_products.dart';
import '../mock/mock_products.dart';

class ProductRepository {
  List<Product> get _allProducts => [...mockProducts, ...mockLuxProducts];

  Future<List<Product>> getAllProducts() async {
    // TODO: replace with Supabase query
    return Future.value(_allProducts);
  }

  Future<List<Product>> getBestsellers() async {
    // TODO: replace with Supabase query
    return Future.value(
      _allProducts.where((product) => product.isBestseller).toList(),
    );
  }

  Future<List<Product>> getLuxProducts() async {
    // TODO: replace with Supabase query
    return Future.value(mockLuxProducts);
  }

  Future<Product> getProductById(String id) async {
    // TODO: replace with Supabase query
    final matchingProducts = _allProducts
        .where((item) => item.id == id)
        .toList();
    if (matchingProducts.isEmpty) {
      throw StateError('Product not found: $id');
    }
    return Future.value(matchingProducts.first);
  }

  Future<List<Product>> filterProducts({
    String? occasion,
    String? color,
    double? maxBudget,
  }) async {
    // TODO: replace with Supabase query
    final filteredProducts = _allProducts.where((product) {
      final matchesOccasion =
          occasion == null || product.occasionTags.contains(occasion);
      final matchesColor = color == null || product.colorTags.contains(color);
      final matchesBudget = maxBudget == null || product.price <= maxBudget;
      return matchesOccasion && matchesColor && matchesBudget;
    }).toList();

    return Future.value(filteredProducts);
  }
}
