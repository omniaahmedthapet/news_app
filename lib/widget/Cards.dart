import 'package:flutter/material.dart';
import 'package:news/model/model.dart';
import 'package:news/views/categoryView.dart';

class Cards extends StatelessWidget {
  const Cards({super.key, required this.categre});
  final model categre;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => CategoryView(category: categre.name),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.all(6.0), // 📏 مسافة بسيطة حوالين الكارت
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16), // 🎨 زوايا ناعمة
          child: Stack(
            alignment: Alignment.center,
            children: [
              // 🖼️ خلفية الصورة
              Image.asset(
                categre.image,
                height: 80,
                width: 150,
                fit: BoxFit.cover,
              ),

              // 🌫️ طبقة شفافة خفيفة فوق الصورة
              Container(
                height: 80,
                width: 150,
                color: Colors.black.withOpacity(0.35),
              ),

              // 📝 اسم الكاتيجوري
              Text(
                categre.name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.8,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
