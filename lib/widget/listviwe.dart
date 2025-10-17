import 'package:flutter/material.dart';
import 'package:news/model/model.dart';
import 'package:news/widget/cards.dart';

class Listviwe extends StatelessWidget {
  const Listviwe({super.key});

  final List<model> categres = const [
    model(name: 'Technology', image: 'assets/technology.jpg'),
    model(name: 'Sports', image: 'assets/sport.jpg'),
    model(name: 'Business', image: 'assets/busniess2.jpg'),
    model(name: 'Entertainment', image: 'assets/entertainment.webp'),
    model(name: 'Health', image: 'assets/health.jpg'),
    model(name: 'Science', image: 'assets/science.jpg'),
  ];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: ListView.builder(
        scrollDirection: Axis.horizontal, //* ↔️ الاتجاه الأفقي للـ ListView
        itemCount:
            categres
                .length, //* 🔢 عدد العناصر اللي الـ ListView هتعملها (هنا 10 Cards)
        itemBuilder: (context, index) {
          // !🛠️ دالة مسؤولة عن بناء كل عنصر حسب الـ index
          return  Cards(categre: categres[index]);//* 🃏 هنا بيرجع Widget اسمه Cards يتكرر 10 مرات*/


          // return Padding(
          //   padding: const EdgeInsets.only(right: 8.0),
          //   child: Cards(),
          // ); //* 🃏 هنا بيرجع Widget اسمه Cards يتكرر 10 مرات
        },
      ),
    );
  }
}
