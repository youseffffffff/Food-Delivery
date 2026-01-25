import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../Models/product_item.dart';
import '../Widgets/Grid_View_Item.dart';

class ItemsPage extends StatefulWidget {
  const ItemsPage({super.key});

  @override
  State<ItemsPage> createState() => _ItemsPageState();
}

class _ItemsPageState extends State<ItemsPage> {
  @override
  Widget build(BuildContext context) {

    final Size size = MediaQuery.of(context).size;

    return Container(
      padding: EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  "lib/assets/images/imgLogoForFoodApp.jpg",
                  fit: BoxFit.cover,
                  width: size.width * 0.88,
                  height: size.height * 0.22,
                ),
              ),
            ),

            SizedBox(height: size.width * 0.01),

            GridView.builder(

              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),

              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(

                crossAxisCount: 2,
                crossAxisSpacing: size.width * 0.001,
                mainAxisSpacing: size.height * 0.001,
              ),

              itemCount: Items.length,
              itemBuilder: (context, index) =>
                  gridViewItem(index: index),
            ),
          ],
        ),
      ),
    );
  }
}
