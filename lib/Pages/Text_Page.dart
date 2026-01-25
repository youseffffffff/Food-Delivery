import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;


class API_TextPage extends StatefulWidget {
  const API_TextPage({super.key});

  @override
  State<API_TextPage> createState() => _API_TextPageState();
}

class _API_TextPageState extends State<API_TextPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("API Page"),
        centerTitle: true,
      ),
      body: FutureBuilder<List<clsBuyer>>(
        future: fetchBuyers(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          final buyers = snapshot.data!;

          return ListView.builder(
            itemCount: buyers.length,
            itemBuilder: (context, index) {
              final b = buyers[index];
              return ListTile(
                title: Text("Buyer ID: ${b.buyerID}"),
                subtitle: Text("Person ID: ${b.personID}"),
              );
            },
          );
        },
      ),
    );
  }
}




// =======================
// Model: clsBuyer
// =======================
class clsBuyer {
  final int buyerID;
  final int personID;

  clsBuyer({
    required this.buyerID,
    required this.personID,
  });

  factory clsBuyer.fromJson(Map<String, dynamic> json) {
    return clsBuyer(
      buyerID: json['buyerID'],
      personID: json['personID'],
    );
  }
}

// =======================
// Function: Fetch Buyers
// =======================
Future<List<clsBuyer>> fetchBuyers() async {
  final url = Uri.parse("http://10.0.2.2:5113/api/Buyers/GetAllBuyers");

  final response = await http.get(url);

  if (response.statusCode == 200) {
    final List<dynamic> data = jsonDecode(response.body);

    return data.map((item) => clsBuyer.fromJson(item)).toList();
  } else {
    throw Exception("Failed to load buyers. Status: ${response.statusCode}");
  }
}