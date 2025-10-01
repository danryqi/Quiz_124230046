import 'package:flutter/material.dart';
import 'package:kuis_prakmobile_124230046/models/food_list.dart';
import 'package:url_launcher/url_launcher.dart';

class ListFoodDetail extends StatelessWidget {
  final Food listfood;
  final inputC = TextEditingController();

  ListFoodDetail({super.key,  required this.listfood});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          elevation: 0,
          title: Text(
            'DETAIL PAGE',
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 18,
            ),
          ),
          centerTitle: true,
          iconTheme: const IconThemeData(  
          ), 
        ),


      body: Container(
        width: double.infinity,
        height: double.infinity, 
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    listfood.image,
                    fit: BoxFit.contain,
                    width: double.infinity,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  listfood.name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                ),
                const SizedBox(height: 16),
                Text(
                  '${listfood.price}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Kalori : ${listfood.calories}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                ),
                const SizedBox(height: 14),
                Text(
                  "Kategori : ${listfood.category}",
                ),
                const SizedBox(height: 22),
                const Text(
                  "Deskripsi Menu",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  listfood.description,
                ),
                const SizedBox(height: 16),
                Text(
                  'Komposisi : ${listfood.ingredients}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                ),
                const SizedBox(height: 22),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 30),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: const BorderSide(color: Colors.white24),
                      ),
                    ),
                    onPressed: () async {
                      if (await canLaunchUrl(Uri.parse(listfood.recipeUrl))) {
                        await launchUrl(Uri.parse(listfood.recipeUrl));
                      }
                    },
                    child: const Text(
                      "RESEP DISINI",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                _inputField(),
              ],
            ),
          ),
        ),
      ),
    );
  }


  Widget _inputField() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 10),
      child: TextFormField(
        controller: inputC,
        style: const TextStyle(fontWeight: FontWeight.bold),
        decoration: InputDecoration(
          hintText: "Jumlah Pesan",
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }
}
