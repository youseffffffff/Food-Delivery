import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fooddelivery/Models/product_item.dart';

class gridViewItem extends StatefulWidget {
  final int index;
  final Color color;

  const gridViewItem({super.key, required this.index, required this.color});

  @override
  State<gridViewItem> createState() => _gridViewItemState();
}

class _gridViewItemState extends State<gridViewItem> {
  @override
  Widget build(BuildContext context) {
    final item = Items[widget.index];
    final size = MediaQuery.of(context).size;

    return LayoutBuilder(
      builder: (context, Constrains) => Container(
        child: Padding(
          padding: EdgeInsets.all(10.0),
          child: Container(
            decoration: BoxDecoration(
              color: widget.color,
              borderRadius: BorderRadius.circular(16),
            ),

            child: Column(
              children: [
                Expanded(
                  flex: 12,
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: widget.color,

                          borderRadius: BorderRadius.circular(20),
                        ),

                        child: Image.asset(

                          item.url,
                          height: Constrains.maxHeight * 0.8,
                          width: Constrains.maxWidth * 0.8,
                        ),
                      ),

                      Align(
                        alignment: Alignment.topRight,

                        child: IconButton(
                          onPressed: () {
                            setState(() {
                              Items[widget.index] = Items[widget.index]
                                  .copyWith(
                                    isFavorite: !Items[widget.index].isFavorite,
                                  );
                            });
                          },
                          icon: Icon(
                            item.isFavorite
                                ? Icons.favorite
                                : Icons.favorite_border,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 2,

                  child: Text(
                    item.name,
                    style: Theme.of(context).textTheme.displayMedium!.copyWith(
                      color: Colors.black54,
                      height: Constrains.maxHeight * 0.001,
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,

                  child: Text(
                    item.price,
                    style: Theme.of(context).textTheme.displaySmall!.copyWith(
                      height: Constrains.maxHeight * 0.001,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
