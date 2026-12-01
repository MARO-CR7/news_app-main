import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:news_app/providers/article_provider.dart';
import 'package:news_app/widgets/custom_search.dart';
import 'package:provider/provider.dart';

class SearchPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Search",
          style: TextStyle(color: Colors.white, fontWeight: .bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: .center,
        crossAxisAlignment: .center,
        children: [
          SearchBar(
            leading: Icon(Icons.search),
            hintText: "Search",
            onChanged: (value) {
              if (value.isNotEmpty) {
                context.read<ArticleProvider>().searchProvider(value);
              }
            },
          ),
          Expanded(
            child: Consumer<ArticleProvider>(
              builder: (context, value, child) {
                final articls = value.search?.articles;

                if (articls == null) {
                  return Center(child: CircularProgressIndicator());
                } else if (articls.isEmpty) {
                  return Text("None Data");
                } else {
                  return ListView.builder(
                    shrinkWrap: true,
                    itemCount: articls.length,
                    itemBuilder: (context, index) {
                      return CustomSearch(article: articls[index]);
                    },
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
