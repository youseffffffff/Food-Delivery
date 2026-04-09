import 'package:flutter/material.dart';

class Item {
  final int id;
  final String name;
  final String price;
  final String url;
  final String Description;
  final double kcalories;
  final String size;
  final String time;
  final bool isFavorite;

  Item({
    required this.id,
    required this.name,
    required this.price,
    required this.url,
    this.isFavorite = false,
    required this.Description,
    required this.kcalories,
    required this.size,
    required this.time,
  });

  Item copyWith({
    String? name,
    String? price,
    String? url,
    bool? isFavorite,
    int? id,
    String? Description,
    double? kcalories,
    String? size,
  }) {
    return Item(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      url: url ?? this.url,
      isFavorite: isFavorite ?? this.isFavorite,
      Description: Description ?? this.Description,
      kcalories: kcalories ?? this.kcalories,
      size: size ?? this.size,
      time: time ?? this.time,
    );
  }
}

List<Item> Items = [
  Item(
    id: 1,
    name: "Burger",
    price: "6 \$",
    url: "lib/assets/images/imgBurgerForFoodApp.jpg",
    Description:
        "A burger is a sandwich consisting of one or more cooked patties of ground meat, usually beef, placed inside a sliced bread roll or bun. The patty may be pan-fried, grilled, smoked or flame-broiled. Burgers are often served with cheese, lettuce, tomato, onion, pickles, bacon, or chiles; condiments such as mustard, mayonnaise, ketchup, relish, or special sauces; and are frequently placed on sesame seed buns. A hamburger topped with cheese is called a cheeseburger.",
    kcalories: 500,
    size: "Medium",
    time: "20 min",
  ),
  Item(
    id: 2,
    name: "Pasta",
    price: "15 \$",
    url: "lib/assets/images/imgPastaForFoodApp.jpg",
    Description:
        "Pasta is a type of food typically made from an unleavened dough of wheat flour mixed with water or eggs, and formed into various shapes, then cooked by boiling or baking. It is a staple food of Italian cuisine and is widely consumed around the world. There are many different types of pasta, including spaghetti, macaroni, penne, fusilli, and lasagna, among others. Pasta can be served with a variety of sauces, such as marinara, Alfredo, pesto, and Bolognese, and can also be used in soups and salads.",
    kcalories: 400,
    size: "Medium",
    time: "15 min",
  ),
  Item(
    id: 3,
    name: "Pizza",
    price: "10 \$",
    url: "lib/assets/images/imgPizzaForFoodApp.jpg",
    Description:
        "Pizza is a popular Italian dish consisting of a usually round, flat base of leavened wheat-based dough topped with tomatoes, cheese, and often various other ingredients (such as anchovies, mushrooms, onions, olives, vegetables, meat, etc.) which is then baked at a high temperature, traditionally in a wood-fired oven. The term 'pizza' was first recorded in the 10th century in a Latin manuscript from the Southern Italian town of Gaeta in Lazio, on the border with Campania. Pizza has since become one of the most popular foods worldwide, with numerous regional variations and styles.",
    kcalories: 60,
    size: "Medium",
    time: "25 min",
  ),
  Item(
    id: 4,
    name: "Sushi",
    price: "12 \$",
    url: "lib/assets/images/imgSushiForFoodApp.jpg",
    Description:
        "Sushi is a traditional Japanese dish that typically consists of vinegared rice combined with various ingredients such as raw or cooked seafood, vegetables, and occasionally tropical fruits. The most common types of sushi include nigiri (hand-pressed rice topped with fish or other ingredients), maki (rolled sushi wrapped in seaweed), and sashimi (sliced raw fish served without rice). Sushi is often accompanied by condiments such as soy sauce, wasabi, and pickled ginger. It has become popular worldwide and is enjoyed for its fresh flavors and artistic presentation.",
    kcalories: 300,
    size: "Medium",
    time: "11 min",
  ),
  Item(
    id: 5,
    name: "Salad",
    price: "8 \$",
    url: "lib/assets/images/imgSaladForFoodApp.jpg",
    Description:
        "A salad is a dish consisting of a mixture of small pieces of food, usually featuring vegetables or fruits. Salads can be served cold or at room temperature and are often dressed with various types of sauces or dressings, such as vinaigrette or mayonnaise. Common ingredients in salads include lettuce, tomatoes, cucumbers, carrots, onions, and various herbs. Salads can also include proteins like chicken, fish, cheese, or nuts, making them a versatile and nutritious meal option.",
    kcalories: 100,
    size: "Medium",
    time: "5 min",
  ),
  Item(
    id: 6,
    name: "Steak",
    price: "20 \$",
    url: "lib/assets/images/imgSteakForFoodApp.jpg",
    Description:
        "Steak is a cut of meat, typically beef, that is sliced perpendicular to the muscle fibers. It is usually grilled, pan-fried, or broiled and can be cooked to varying degrees of doneness, from rare to well-done. Steaks are often seasoned with salt and pepper and may be marinated or served with sauces such as béarnaise or peppercorn sauce. Common types of steak include ribeye, sirloin, filet mignon, and T-bone. Steak is prized for its rich flavor and tenderness when cooked properly.",
    kcalories: 700,
    size: "Medium",
    time: "60 min",
  ),
];
