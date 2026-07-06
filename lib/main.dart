import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shop_app/authenticaton/address_model.dart';
import 'package:shop_app/authenticaton/home_page.dart';
import 'package:shop_app/authenticaton/product.dart';
import 'package:shop_app/root_screen.dart';
import 'package:shop_app/sign_up.dart';
import 'package:shop_app/whatsapp_chat_screen.dart';
import 'package:shop_app/wishlist_model.dart';

void main()async{
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(AddressModelAdapter());
  Hive.registerAdapter(ProductAdapter());
  Hive.registerAdapter(WishlistModelAdapter());
  await Hive.openBox<AddressModel>('address');
  await Hive.openBox<WishlistModel>('wishlist');
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: RootScreen(),
    );
  }
}

