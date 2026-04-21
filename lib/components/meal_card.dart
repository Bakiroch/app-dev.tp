import 'package:flutter/material.dart';
import '../models/meal.dart'; // [cite: 13]

class MealCard extends StatelessWidget {
  final Meal meal;
  // المعامل المطلوب لتنفيذ عملية الحذف من الصفحة الأب [cite: 73]
  final VoidCallback onDeleteMeal; 

  const MealCard({
    super.key, 
    required this.meal, 
    required this.onDeleteMeal, // [cite: 78]
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        color: Colors.orange,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              SizedBox(
                height: 40, 
                width: 90, 
                child: Image.asset(
                  meal.imgPath, // تم التصحيح من imagePath إلى imgPath 
                  fit: BoxFit.cover,
                ),
              ),
              Expanded(
                child: Center(
                  child: Text(
                    meal.name, // [cite: 18]
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              Expanded(
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          "IngredientsOfAMealScreen",
                          arguments: meal,
                        );
                      },
                      icon: const Icon(Icons.visibility),
                    ),
                    Expanded(
                      child: IconButton(
                        onPressed: () {
                          // استدعاء وظيفة الحذف الممرة من الـ MealsOfADayScreen [cite: 74, 76]
                          onDeleteMeal();
                        }, 
                        icon: const Icon(Icons.delete),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}