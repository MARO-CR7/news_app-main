import 'package:flutter/material.dart';
import 'package:news_app/providers/article_provider.dart';
import 'package:news_app/screens/home_screen.dart';
import 'package:provider/provider.dart';

class CustomCategory extends StatelessWidget {
  final String text;
  final Color color;

  const new({super.key, required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        context.read<ArticleProvider>().dataModel = null;
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => HomeScreen(category: text)),
        );
      },

      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        clipBehavior: Clip.antiAlias,
        child: Container(
          color: color,
          alignment: .center,
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: .bold,
            ),
          ),
        ),
      ),
    );
  }
}
