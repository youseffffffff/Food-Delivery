import 'package:flutter/material.dart';
import 'package:fooddelivery/Models/product_item.dart';
import 'package:fooddelivery/Widgets/Grid_View_Item.dart';

class ItemDetails extends StatefulWidget {
  final int ItemIndex;

  const ItemDetails({super.key, required this.ItemIndex});

  @override
  State<ItemDetails> createState() => _ItemDetailsState();
}

class _ItemDetailsState extends State<ItemDetails> {
  Widget buildColumn(String text1, String text2) {
    return Column(
      children: [
        Text(
          text1,
          style: Theme.of(context).textTheme.displaySmall!.copyWith(
            color: Colors.grey,
            fontWeight: FontWeight.w400,
          ),
        ),
        Text(
          text2,
          style: Theme.of(
            context,
          ).textTheme.displayMedium!.copyWith(color: Colors.black87),
        ),
      ],
    );
  }

  int counter = 1;

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Icon(Icons.arrow_left_rounded),
          color: Colors.white,
        ),
      ),
      body: Column(
        children: [
          Expanded(
            flex: 4,
            

            child: Container(
              

              child: gridViewItem(index: widget.ItemIndex, color: Colors.white),
            ),
          ),

          Expanded(
            flex: 1,

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                buildColumn(
                  "Kcal",
                  Items[widget.ItemIndex].kcalories.toString(),
                ),
                VerticalDivider(
                  endIndent: size.height * 0.003,
                  indent: size.height * 0.009,
                ),
                buildColumn("Size", Items[widget.ItemIndex].size),
                VerticalDivider(
                  endIndent: size.height * 0.003,
                  indent: size.height * 0.009,
                ),
                buildColumn("Time", Items[widget.ItemIndex].time),
              ],
            ),
          ),

          Expanded(
            flex: 5,

            child: SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Text(
                      Items[widget.ItemIndex].Description,
                      style: Theme.of(context).textTheme.displayMedium!
                          .copyWith(color: Colors.black54),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 1,

            child: Padding(
              padding: EdgeInsets.symmetric(
                vertical: size.height * 0.01,
                horizontal: size.width * 0.05,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      setState(() {
                        if (counter > 1) counter--;
                      });
                    },
                    child: Text(
                      "-",
                      style: Theme.of(context).textTheme.displayLarge!.copyWith(
                        color: Colors.black87,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Text(
                    counter.toString(),
                    style: Theme.of(context).textTheme.displayLarge!.copyWith(
                      color: Colors.black87,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      setState(() {
                        counter++;
                      });
                    },

                    child: Text(
                      "+",
                      style: Theme.of(context).textTheme.displayLarge!.copyWith(
                        color: Colors.black87,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            flex: 1,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton(
                  child: Text(
                    "Order",
                    style: Theme.of(
                      context,
                    ).textTheme.displayLarge!.copyWith(color: Colors.black54),
                  ),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
