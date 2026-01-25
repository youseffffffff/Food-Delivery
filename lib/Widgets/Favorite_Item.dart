import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../Models/product_item.dart';

class FavoriteItem extends StatefulWidget {
  final int index;
  final VoidCallback? onFavoritePressed;

  const FavoriteItem({
    super.key,
    required this.index,
    required this.onFavoritePressed,
  });

  @override
  State<FavoriteItem> createState() => _FavoriteItemState();
}

class _FavoriteItemState extends State<FavoriteItem> {
  @override
  Widget build(BuildContext context) {
    List<Item> favorite = Items.where((item) => item.isFavorite).toList();

    final Size size = MediaQuery.of(context).size;

    return Container(
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(8),

        elevation: 7,
        color: Colors.white,
        child: ListTile(
          leading: Image.asset(favorite[widget.index].url),
          title: Text(
            favorite[widget.index].name,
            style: Theme.of(context).textTheme.displayLarge,
          ),
          subtitle: Text(
            favorite[widget.index].price,
            style: Theme.of(context).textTheme.displayMedium,
          ),

          trailing: IconButton(
            onPressed: () {
              setState(() {
                Items = Items.map(
                  (item) => item.name == favorite[widget.index].name
                      ? item.copyWith(isFavorite: !item.isFavorite)
                      : item,
                ).toList();
                widget.onFavoritePressed!();
              });
            },
            icon: Icon(
              favorite[widget.index].isFavorite
                  ? Icons.favorite
                  : Icons.favorite_border,
              size: 30,
            ),
          ),
        ),
      ),
    );
  }
}
