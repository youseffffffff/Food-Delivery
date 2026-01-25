import 'package:flutter/material.dart';

class Item {
  final int id;
  final String name;
  final String price;
  final String url;
  final bool isFavorite;

  Item({ required this.id,required this.name, required this.price, required this.url, this.isFavorite = false});

  Item copyWith({
    String? name,
    String? price,
    String? url,
    bool? isFavorite,
    int? id,
  })
  {
    return Item( id: id?? this.id,name: name?? this.name, price: price?? this.price, url: url?? this.url, isFavorite: isFavorite?? this.isFavorite );
  }

}


List<Item> Items = [

  Item(id: 1,name: "Burger", price: "6 \$", url: "lib/assets/images/imgBurgerForFoodApp.jpg"),
  Item(id: 2,name: "Pasta", price: "15 \$", url: "lib/assets/images/imgPastaForFoodApp.jpg"),
  Item(id: 3,name: "Pizza", price: "10 \$", url: "lib/assets/images/imgPizzaForFoodApp.jpg"),
  Item(id: 4,name: "Sushi", price: "12 \$", url: "lib/assets/images/imgSushiForFoodApp.jpg"),
  Item(id: 5,name: "Salad", price: "8 \$", url: "lib/assets/images/imgSaladForFoodApp.jpg"),
  Item(id: 6,name: "Steak", price: "20 \$", url: "lib/assets/images/imgSteakForFoodApp.jpg"),
];

