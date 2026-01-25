import 'package:flutter/material.dart';

class Item {
  final String name;
  final String price;
  final String url;
  final bool isFavorite;

  Item({required this.name, required this.price, required this.url, this.isFavorite = false});

  Item copyWith({
    String? name,
    String? price,
    String? url,
    bool? isFavorite,
  })
  {
    return Item(name: name?? this.name, price: price?? this.price, url: url?? this.url, isFavorite: isFavorite?? this.isFavorite);
  }

}


List<Item> Items = [

  Item(name: "Burger", price: "6 \$", url: "lib/assets/images/imgBurgerForFoodApp.jpg"),
  Item(name: "Pasta", price: "15 \$", url: "lib/assets/images/imgPastaForFoodApp.jpg"),
  Item(name: "Pizza", price: "10 \$", url: "lib/assets/images/imgPizzaForFoodApp.jpg"),
  Item(name: "Sushi", price: "12 \$", url: "lib/assets/images/imgSushiForFoodApp.jpg"),
  Item(name: "Salad", price: "8 \$", url: "lib/assets/images/imgSaladForFoodApp.jpg"),
  Item(name: "Steak", price: "20 \$", url: "lib/assets/images/imgSteakForFoodApp.jpg"),
];

