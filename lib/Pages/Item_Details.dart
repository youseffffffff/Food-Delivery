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
          Row(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  height: size.height * 0.4,
                  child: gridViewItem(index: widget.ItemIndex),
                ),
              ),
            ],
          ),
          Row(children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  Items[widget.ItemIndex].name,
                  style: Theme.of(context)
                      .textTheme
                      .displayLarge!
                      .copyWith(color: Colors.black54),
                ),
              ),
            ),
            


        
        

          ],)




        ],
      ),
    );
  }
}
