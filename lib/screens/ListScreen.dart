import 'package:flutter/material.dart';
import 'package:flutter_practice/Model/Prodcuts.dart';
import 'package:flutter_practice/custom_widget/CustomButton.dart';

class ListScreen extends StatefulWidget {
  const ListScreen({super.key});
  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  final categories = products.map((p) => p.category).toSet().toList();
  List<Product> searchedProducts = [];
  String selectedCategory = "All";

  List<Product> get filteredCategory{
    if(selectedCategory == "All"){
      return products;
    }
    return products.where((p) => p.category == selectedCategory).toList();
  }

  void filterCategory(String cat){
    setState(() {
      selectedCategory = cat;
      searchedProducts = filteredCategory;
    });
  }


  @override
  void initState() {
    super.initState();
    searchedProducts = products;
  }

  void searchProduct(String query){
    setState(() {
      if(query.isEmpty){
        searchedProducts = filteredCategory;
      }else{
        searchedProducts = filteredCategory.where((product) {
          return product.name.toLowerCase().contains(
              query.toString().toLowerCase());
        }).toList();
      }
    });
  }

  String getFirstCharOfEveryWord(String name){
    if(name.isEmpty){
      return "";
    }
    return name.trim().split(RegExp(r'\s+'))
        .map((word)=>word[0].toUpperCase()).join('');
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              SizedBox(height: 20,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                child: TextField(
                  onChanged: searchProduct,
                  decoration: InputDecoration(
                    hintText: "Search Products...",
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              SizedBox(height: 20,),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child:
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: CustomButton(
                          mHeight: 40,
                          mWidth: 80,
                          text: "All",
                          backgroundColor: selectedCategory == "All" ? Colors.yellow : Colors.blue,
                          onPressed: () => filterCategory("All"),
                        ),
                      ),

                      ...categories.map((category) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: CustomButton(
                            mHeight: 40,
                            mWidth: 120,
                            backgroundColor: selectedCategory == category
                                ? Colors.yellow
                                : Colors.blue,
                            text: category,
                            onPressed: () => filterCategory(category),
                          ),
                        );
                      }),
                    ]
                  ),

              ),
              Expanded(
                child: searchedProducts.isEmpty
                    ? const Center(
                  child: Text(
                    "Product Not Found",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
                    : ListView.builder(
                  itemCount: searchedProducts.length,
                  itemBuilder: (context, index) {
                    final product = searchedProducts[index];

                    return ListTile(
                      leading: CircleAvatar(
                        radius: 26.0,
                        child: Text(getFirstCharOfEveryWord(product.name)),
                      ),
                      title: Text(product.name),
                      subtitle: Text("Rs. ${product.price}"),
                    );
                  },
                ),
              )
          ])
        )
    );
  }
}
