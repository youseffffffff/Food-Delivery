import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../Models/product_item.dart';
import '../Widgets/Favorite_Item.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  @override
  Widget build(BuildContext context) {
    List<Item> favorite = Items.where((item) => item.isFavorite).toList();

    if (favorite.isEmpty) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                "lib/assets/images/imgNoFavoriteListForFoodApp2.jpg",
                color: Colors.white.withOpacity(0.5),
                colorBlendMode: BlendMode.modulate,
              ),
              Text(
                "There Is No Favorite Item Here !",
                style: Theme.of(context).textTheme.displayMedium,
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,

      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 1,
          mainAxisExtent: 100,
        ),
        itemCount: favorite.length,
        itemBuilder: (context, index) => FavoriteItem(
          index: index,
          onFavoritePressed: () {
            setState(() {});
          },
        ),
      ),
    );
  }
}
