import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {

  ListTile buildListTile({
    required String text,
    required IconData leading,
    String? subText,
    required IconData trailing,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(leading, color: Colors.deepOrange, size: 35),
      trailing: Icon(trailing, color: Colors.deepOrange),
      title: Text(text ,style: Theme.of(context).textTheme.displayMedium,),
      subtitle: Text(subText ?? "", style: Theme.of(context).textTheme.displaySmall),
      onTap: onTap,
    );
  }

  Column buildColumn({required String text, required int value}) {
    return Column(
      children: [
        Text(
          value.toString(),
           style: Theme.of(context).textTheme.displayLarge,
        ),
        Text(text, style: Theme.of(context).textTheme.displaySmall),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    return Center(
      child: Column(
        children: [
          SizedBox(height: size.height * 0.022),
          ClipRRect(
            borderRadius: BorderRadius.circular(500),
            child: Image.asset(
              "lib/assets/images/PhotoProfile.jpg",
              height: size.height * 0.23,
              width: size.width * 0.51,
              fit: BoxFit.cover,
            ),
          ),
          Text(
            "Yousef Al-otaibi",
            style: Theme.of(context).textTheme.displayLarge!.copyWith(
              color: Colors.blueGrey,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              buildColumn(text: "Orders", value: 50),
              buildColumn(text: "Favorites", value: 10),
            ],
          ),
          SizedBox(height: size.height * 0.022),

          Divider(),

          buildListTile(
            text: "Past Orders",
            leading: Icons.shopping_basket,
            trailing: Icons.arrow_forward_ios,
            onTap: () {},
          ),
          Divider(),

          buildListTile(
            text: "Settings",
            leading: Icons.settings,
            trailing: Icons.arrow_forward_ios,
            onTap: () {},
          ),
          Divider(),

        ],
      ),
    );
  }
}
