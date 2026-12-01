import 'package:flutter/material.dart';
import 'package:news_app/widgets/custom_category.dart';

class CategoryPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Categories"), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,

          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Expanded(
                    child: CustomCategory(text: "Sports", color: Colors.indigo),
                  ),

                  Expanded(
                    child: CustomCategory(
                      text: "Politics",
                      color: Colors.blueGrey,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Expanded(
                    child: CustomCategory(
                      text: "Business",
                      color: Colors.deepOrange,
                    ),
                  ),
                  Expanded(
                    child: CustomCategory(text: "Science", color: Colors.green),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
