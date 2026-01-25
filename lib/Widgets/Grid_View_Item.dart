import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fooddelivery/Models/product_item.dart';

class gridViewItem extends StatefulWidget {
  final int index;

  const gridViewItem({super.key, required this.index});

  @override
  State<gridViewItem> createState() => _gridViewItemState();
}

class _gridViewItemState extends State<gridViewItem> {
  @override
  Widget build(BuildContext context) {
    final item = Items[widget.index];
    //final size = MediaQuery.of(context).size;
    final Constrains = MediaQuery.of(context);

    return LayoutBuilder(
      builder: (context, Constrains) => Container(
        child: Padding(
          padding: EdgeInsets.all(10.0),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),

            child: Column(
              children: [
                Stack(
                  alignment: Alignment.topCenter,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Image.asset(
                        item.url,
                        height: Constrains.maxHeight * 0.6,
                        width: Constrains.maxWidth * 0.6,
                      ),
                    ),

                    Align(
                      alignment: Alignment.topRight,
                      child: IconButton(
                        onPressed: () {
                          setState(() {
                            Items[widget.index] = Items[widget.index].copyWith(
                              isFavorite: !Items[widget.index].isFavorite,
                            );
                          });
                        },
                        icon: Icon(
                          item.isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: Colors.deepOrange,
                        ),
                      ),
                    ),
                  ],
                ),
                Text(
                  item.name,
                  style: Theme.of(
                    context,
                  ).textTheme.displayMedium!.copyWith(color: Colors.black54),
                ),
                Text(
                  item.price,
                  style: Theme.of(context).textTheme.displaySmall,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
