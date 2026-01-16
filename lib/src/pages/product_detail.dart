import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/src/model/data.dart';
import 'package:flutter_ecommerce_app/src/themes/light_color.dart';
import 'package:flutter_ecommerce_app/src/themes/theme.dart';
import 'package:flutter_ecommerce_app/src/wigets/title_text.dart';

class ProductDetailPage extends StatefulWidget {
  const ProductDetailPage({Key? key}) : super(key: key);

  @override
  _ProductDetailPageState createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage>
    with TickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> animation;

  bool isLiked = true;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeInToLinear),
    );
    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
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

  Widget _appBar() {
    return Container(
      padding: AppTheme.padding,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          InkWell(
            onTap: () => Navigator.of(context).pop(),
            child: _icon(
              Icons.arrow_back_ios,
              color: Colors.black54,
              size: 15,
              padding: 12,
              isOutLine: true,
            ),
          ),
          InkWell(
            onTap: () => setState(() => isLiked = !isLiked),
            child: _icon(
              isLiked ? Icons.favorite : Icons.favorite_border,
              color: isLiked ? LightColor.red : LightColor.lightGrey,
              size: 15,
              padding: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _icon(
    IconData icon, {
    Color color = LightColor.iconColor,
    double size = 20,
    double padding = 10,
    bool isOutLine = false,
  }) {
    return Container(
      height: 40,
      width: 40,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        border: Border.all(
          color: LightColor.iconColor,
          style: isOutLine ? BorderStyle.solid : BorderStyle.none,
        ),
        borderRadius: const BorderRadius.all(Radius.circular(13)),
        color: isOutLine
            ? Colors.transparent
            : Theme.of(context).scaffoldBackgroundColor,
        boxShadow: const [
          BoxShadow(
            color: Color(0xfff8f8f8),
            blurRadius: 5,
            spreadRadius: 10,
            offset: Offset(5, 5),
          ),
        ],
      ),
      child: Icon(icon, color: color, size: size),
    );
  }

  Widget _productImage() {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) => AnimatedOpacity(
        duration: const Duration(milliseconds: 500),
        opacity: animation.value,
        child: child,
      ),
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: <Widget>[
          TitleText(
            text: "AIP",
            fontSize: 160,
            color: LightColor.lightGrey,
          ),
          Image.asset('assets/show_1.png'),
        ],
      ),
    );
  }

  Widget _categoryWidget() {
    return SizedBox(
      width: AppTheme.fullWidth(context),
      height: 80,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children:
            AppData.showThumbnailList.map((x) => _thumbnail(x)).toList(),
      ),
    );
  }

  Widget _thumbnail(String image) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) => AnimatedOpacity(
        opacity: animation.value,
        duration: const Duration(milliseconds: 500),
        child: child,
      ),
      child: Container(
        height: 40,
        width: 50,
        margin: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: const BorderRadius.all(Radius.circular(13)),
        ),
        child: Image.asset(image),
      ),
    );
  }

  Widget _detailWidget() {
    return DraggableScrollableSheet(
      maxChildSize: .8,
      initialChildSize: .53,
      minChildSize: .53,
      builder: (context, scrollController) {
        return Container(
          padding: AppTheme.padding.copyWith(bottom: 0),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
          ),
          child: SingleChildScrollView(
            controller: scrollController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const SizedBox(height: 10),
                Center(
                  child: Container(
                    width: 50,
                    height: 5,
                    decoration: const BoxDecoration(
                      color: LightColor.iconColor,
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    const Expanded( // TAMBAHKAN: Expanded untuk nama produk
                      child: TitleText(
                        text: "NIKE AIR MAX 200", 
                        fontSize: 22, // DIKURANGI: dari 25 ke 22
                      ),
                    ),
                    const SizedBox(width: 10), // TAMBAHKAN: Spacer
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: <Widget>[
                        FittedBox( // TAMBAHKAN: FittedBox untuk menyesuaikan ukuran
                          fit: BoxFit.scaleDown,
                          child: TitleText(
                            text: _formatPrice(3699000), 
                            fontSize: 22, // DIKURANGI: dari 25 ke 22
                          ),
                        ),
                        const SizedBox(height: 5), // TAMBAHKAN: Spacer kecil
                        Row(
                          children: const [
                            Icon(Icons.star, color: Colors.amber, size: 17),
                            Icon(Icons.star, color: Colors.amber, size: 17),
                            Icon(Icons.star, color: Colors.amber, size: 17),
                            Icon(Icons.star, color: Colors.amber, size: 17),
                            Icon(Icons.star_border, size: 17),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                _availableSize(),
                const SizedBox(height: 20),
                _availableColor(),
                const SizedBox(height: 20),
                _description(),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _availableSize() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const TitleText(text: "Available Size", fontSize: 14),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: const [
            SizeWidget("40"),
            SizeWidget("41"),
            SizeWidget("42", isSelected: true),
            SizeWidget("43"),
          ],
        ),
      ],
    );
  }

  Widget _availableColor() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const TitleText(text: "Available Color", fontSize: 14),
        const SizedBox(height: 20),
        Row(
          children: const [
            ColorWidget(color: Colors.amber, isSelected: true),
            SizedBox(width: 30),
            ColorWidget(color: Colors.lightBlue),
            SizedBox(width: 30),
            ColorWidget(color: Colors.black),
            SizedBox(width: 30),
            ColorWidget(color: Colors.red),
            SizedBox(width: 30),
            ColorWidget(color: Colors.lightBlueAccent),
          ],
        ),
      ],
    );
  }

  Widget _description() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const TitleText(text: "Description", fontSize: 14),
        const SizedBox(height: 20),
        Text(AppData.description),
      ],
    );
  }

  FloatingActionButton _floatingButton() {
    return FloatingActionButton(
      backgroundColor: LightColor.orange,
      onPressed: () {},
      child: Icon(
        Icons.shopping_basket,
        color: Theme.of(context).colorScheme.onSecondary,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: _floatingButton(),
      body: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xfffbfbfb), Color(0xfff7f7f7)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Stack(
            children: <Widget>[
              Column(
                children: <Widget>[
                  _appBar(),
                  _productImage(),
                  _categoryWidget(),
                ],
              ),
              _detailWidget(),
            ],
          ),
        ),
      ),
    );
  }
}

class SizeWidget extends StatelessWidget {
  final String text;
  final bool isSelected;

  const SizeWidget(this.text, {Key? key, this.isSelected = false})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(
          color: LightColor.iconColor,
          style: isSelected ? BorderStyle.none : BorderStyle.solid,
        ),
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        color:
            isSelected ? LightColor.orange : Theme.of(context).scaffoldBackgroundColor,
      ),
      child: TitleText(
        text: text,
        fontSize: 16,
        color:
            isSelected ? LightColor.background : LightColor.titleTextColor,
      ),
    );
  }
}

class ColorWidget extends StatelessWidget {
  final Color color;
  final bool isSelected;

  const ColorWidget({
    Key? key,
    required this.color,
    this.isSelected = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 12,
      backgroundColor: color.withAlpha(150),
      child: isSelected
          ? Icon(Icons.check_circle, color: color, size: 18)
          : CircleAvatar(radius: 7, backgroundColor: color),
    );
  }
}