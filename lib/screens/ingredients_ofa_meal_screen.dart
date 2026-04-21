import 'package:flutter/material.dart';
import '../models/meal.dart'; // [cite: 13]

class IngredientsOfAMealScreen extends StatelessWidget {
  const IngredientsOfAMealScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // استخراج الوجبة الممرة عبر المعاملات (Arguments) 
    final currentMeal = ModalRoute.of(context)?.settings.arguments as Meal;

    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              // العودة لصفحة تسجيل الدخول وتصفير المسارات [cite: 112]
              Navigator.pushNamedAndRemoveUntil(context, "LoginScreen", (route) => false);
            }, 
            icon: const Icon(Icons.exit_to_app)
          )
        ],
        title: Center(
          child: Text(
            "Ingredient list of meal ${currentMeal.name}",
            style: const TextStyle(),
          ),
        ),
      ),
      body: ListView.builder(
        shrinkWrap: true,
        // تم التصحيح إلى listOfIngredients (بالجمع) لتطابق الموديل 
        itemCount: currentMeal.listOfIngredients.length, 
        itemBuilder: (context, index) {
          return Card(
            color: Colors.amber,
            child: ListTile(
              title: Text(
                currentMeal.listOfIngredients[index], // 
                style: const TextStyle(),
              )
            ),
          );
        },
      ),
    );
  }
}