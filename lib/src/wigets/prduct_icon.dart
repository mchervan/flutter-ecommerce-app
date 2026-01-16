import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/src/model/category.dart';
import 'package:flutter_ecommerce_app/src/themes/light_color.dart';
import 'package:flutter_ecommerce_app/src/themes/theme.dart';
import 'package:flutter_ecommerce_app/src/wigets/title_text.dart';

class ProducIcon extends StatelessWidget {
  final Category? model;
  
  const ProducIcon({
    Key? key,
    this.model,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (model == null) {
      return const SizedBox(width: 5);
    }
    
    final category = model!;
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      padding: AppTheme.hPadding,
      alignment: Alignment.center,
      height: 40,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        color: category.isSelected ? LightColor.background : Colors.transparent,
        border: Border.all(
          color: category.isSelected ? LightColor.orange : Colors.grey,
          width: category.isSelected ? 2 : 1,
        ),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: category.isSelected ? const Color(0xfffbf2ef) : Colors.white,
            blurRadius: 10,
            spreadRadius: 5,
            offset: const Offset(5, 5),
          ),
        ],
      ),
      child: Row(
        children: <Widget>[
          if (category.image.isNotEmpty)
            Image.asset(category.image),
          if (category.name.isNotEmpty)
            Container(
              padding: const EdgeInsets.only(left: 5),
              child: TitleText(
                text: category.name,
                fontWeight: FontWeight.w700,
                fontSize: 15,
              ),
            ),
        ],
      ),
    );
  }
}