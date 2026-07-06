import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shop_app/authenticaton/product.dart';
import 'package:shop_app/services/wishlist_service.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.white30,
      appBar: AppBar(
        title: Row(
          spacing: 5,
          children: [
            CircleAvatar(
              radius: 25,
              backgroundImage: AssetImage("assets/image/men.webp"),
            ),
            Column(
              spacing: 5,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [Text("shahid"), Text("shahid@gmail.com")],
            ),
          ],
        ),
      ),

      body: ValueListenableBuilder(
          valueListenable: WishlistService.wishListBox.listenable(),
          builder: (context, box, child){
            final items = box.values.toList();
            if(items.isEmpty){
              return const Center(
                child: Text("Wishlist Empty"),
              );
            }

            return SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: GridView.builder(
                  itemCount: items.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 3,
                    mainAxisExtent: 330,
                  ),
                  itemBuilder: (context, index) {

                    return Container(

                      decoration: BoxDecoration(
                        color: Colors.white30,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 20,
                        children: [
                          Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadiusGeometry.vertical(
                                  top: Radius.circular(20),
                                ),
                                child: Image(
                                  image: AssetImage(items[index].product.image),
                                  fit: BoxFit.cover,
                                  height: 150,
                                ),
                              ),
                              Positioned(
                                right: 10,
                                top: 10,
                                child: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      wishList[index].isFavorite =
                                      !wishList[index].isFavorite;
                                      if (wishList[index].isFavorite) {
                                        wishList.add(wishList[index]);
                                      } else {
                                        wishList.remove(wishList[index]);
                                      }
                                    });
                                  },
                                  icon: Icon(
                                    Icons.favorite,
                                    color: wishList[index].isFavorite
                                        ? Colors.red
                                        : Colors.grey,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 10,
                              children: [
                                Text(
                                  products[index].name,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Text(products[index].rating.toString()),

                                Text("\$${products[index].price}"),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            );
          })
    );
  }
}

