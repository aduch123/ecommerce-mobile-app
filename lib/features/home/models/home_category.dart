import '../data/category_assets.dart';

class HomeCategory {
  final String label;
  final String? apiValue;
  final String asset;
  final int colorValue;

  const HomeCategory({
    required this.label,
    required this.apiValue,
    required this.asset,
    required this.colorValue,
  });
}

const homeCategories = [
  HomeCategory(
    label: 'Electronics',
    apiValue: 'electronics',
    asset: CategoryAssets.electronics,
    colorValue: 0xFFE5F7F1,
  ),
  HomeCategory(
    label: 'Jewelry',
    apiValue: 'jewelery',
    asset: CategoryAssets.jewelry,
    colorValue: 0xFFFCEFD8,
  ),
  HomeCategory(
    label: 'Men',
    apiValue: "men's clothing",
    asset: CategoryAssets.men,
    colorValue: 0xFFE6F2FF,
  ),
  HomeCategory(
    label: 'Women',
    apiValue: "women's clothing",
    asset: CategoryAssets.women,
    colorValue: 0xFFFCE8F2,
  ),
];