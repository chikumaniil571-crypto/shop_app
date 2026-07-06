import 'package:hive/hive.dart';
import 'package:shop_app/authenticaton/product.dart';
import 'package:shop_app/wishlist_model.dart';

class WishlistService {
  static final Box<WishlistModel> wishListBox=
      Hive.box<WishlistModel>('wishlist');
  static Future<void>add(Product product)async{
    bool exists=wishListBox.values.any((item)=>item.product.id==product.id,
    );
    if (!exists){
      await wishListBox.add(WishlistModel(product: product),
      );
    }
  }
    static Future<void>remove(Product product)async{
      final  key =wishListBox.keys.firstWhere((key)=>
      wishListBox.get(key)!.product.id==product.id,
      );
      await wishListBox.delete(key);
     }
}