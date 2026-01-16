import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/src/model/product.dart';
import 'package:flutter_ecommerce_app/src/themes/light_color.dart';
import 'package:flutter_ecommerce_app/src/wigets/title_text.dart';

class ProductCard extends StatefulWidget {
  final Product? product;
  
  const ProductCard({Key? key, this.product}) : super(key: key);

  @override
  _ProductCardState createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  late Product model;
  
  @override
  void initState() {
    super.initState();
    model = widget.product ?? Product(
      id: 0,
      name: "Unknown Product",
      category: "Unknown",
      image: "",
      price: 0.0,
      isliked: false,
      isSelected: false,
    );
  }

  // FUNGSI: Format harga ke Rupiah secara manual
  String _formatPrice(double price) {
    // Konversi ke integer (karena Rupiah tanpa desimal)
    int priceInt = price.toInt();
    
    // Format dengan titik pemisah ribuan
    String priceStr = priceInt.toString();
    String result = '';
    int counter = 0;
    
    // Format dari belakang ke depan
    for (int i = priceStr.length - 1; i >= 0; i--) {
      counter++;
      result = priceStr[i] + result;
      if (counter == 3 && i != 0) {
        result = '.$result';
        counter = 0;
      }
    }
    
    return 'Rp $result';
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.of(context).pushNamed('/detail');
      },
      child: Container(
        decoration: BoxDecoration(
          color: LightColor.background,
          borderRadius: const BorderRadius.all(Radius.circular(20)),
          boxShadow: const <BoxShadow>[
            BoxShadow(
              color: Color(0xfff8f8f8),
              blurRadius: 15,
              spreadRadius: 10,
            ),
          ],
        ),
        margin: EdgeInsets.symmetric(vertical: !model.isSelected ? 20 : 0),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Stack(
          alignment: Alignment.center,
          children: <Widget>[
            Positioned(
              left: 0,
              top: 0,
              child: IconButton(
                icon: Icon(
                  model.isliked ? Icons.favorite : Icons.favorite_border,
                  color: model.isliked ? LightColor.red : LightColor.iconColor,
                ),
                onPressed: () {
                  setState(() {
                    model = Product(
                      id: model.id,
                      name: model.name,
                      category: model.category,
                      image: model.image,
                      price: model.price,
                      isliked: !model.isliked,
                      isSelected: model.isSelected,
                    );
                  });
                },
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                SizedBox(height: model.isSelected ? 15 : 0),
                Stack(
                  alignment: Alignment.center,
                  children: <Widget>[
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: LightColor.orange.withAlpha(40),
                    ),
                    if (model.image.isNotEmpty) Image.asset(model.image),
                  ],
                ),
                TitleText(
                  text: model.name,
                  fontSize: model.isSelected ? 16 : 14,
                ),
                TitleText(
                  text: model.category,
                  fontSize: model.isSelected ? 14 : 12,
                  color: LightColor.orange,
                ),
                TitleText(
                  text: _formatPrice(model.price), // DIUBAH: format Rupiah manual
                  fontSize: model.isSelected ? 18 : 16,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}