import 'package:hive/hive.dart';
import 'package:shop_app/authenticaton/product.dart';

part 'wishlist_model.g.dart';

@HiveType(typeId:2)
class WishlistModel{
  @HiveField(0)
  final Product product;

  WishlistModel({
    required this.product
});
}