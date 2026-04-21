import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/meal.dart';
import '../models/meals_of_a_day.dart';
import '../components/meal_card.dart';

class MealsOfADayScreen extends StatefulWidget {
  const MealsOfADayScreen({super.key});

  @override
  State<MealsOfADayScreen> createState() => _MealsOfADayScreenState();
}

class _MealsOfADayScreenState extends State<MealsOfADayScreen> {
  
  Future<void> _deleteMeal(Meal meal, MealsOfADay dayData) async {
    setState(() {
      dayData.listOfMealsForADay.remove(meal);
    });
    await Hive.box<MealsOfADay>('MealsBDD').put(dayData.day, dayData);
  }

  @override
  Widget build(BuildContext context) {
    final dayData = ModalRoute.of(context)!.settings.arguments as MealsOfADay;

    return Scaffold(
      appBar: AppBar(title: Text("Meals for ${dayData.day}")),
      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
        itemCount: dayData.listOfMealsForADay.length,
        itemBuilder: (context, index) {
          final meal = dayData.listOfMealsForADay[index];
          return MealCard(
            meal: meal,
            onDeleteMeal: () => _deleteMeal(meal, dayData),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newMeal = await Navigator.pushNamed(context, 'AddNewMealScreen') as Meal?;
          if (newMeal != null) {
            setState(() {
              dayData.listOfMealsForADay.add(newMeal);
            });
            await Hive.box<MealsOfADay>('MealsBDD').put(dayData.day, dayData);
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:hive/hive.dart'; // [cite: 70]
// import '../components/meal_card.dart';
// import '../models/meal.dart'; // 
// import '../models/meals_of_a_day.dart'; // [cite: 27]

// class MealsOfADayScreen extends StatefulWidget {
//   const MealsOfADayScreen({super.key});

//   @override
//   State<MealsOfADayScreen> createState() => _MealsOfADayScreenState();
// }

// class _MealsOfADayScreenState extends State<MealsOfADayScreen> {

//   // ميثود حذف الوجبة وتحديث قاعدة البيانات [cite: 62]
//   Future<void> deleteAMeal(Meal mealToRemove, MealsOfADay dayAndItsListOfMeals) async {
//     // 1. تحديث الواجهة الرسومية [cite: 68, 69]
//     setState(() {
//       dayAndItsListOfMeals.listOfMealsForADay.remove(mealToRemove);
//     });

//     // 2. الوصول إلى صندوق Hive [cite: 70]
//     Box<MealsOfADay> dayMealsBox = Hive.box<MealsOfADay>('MealsBDD');

//     // 3. تحديث قاعدة البيانات [cite: 71]
//     await dayMealsBox.put(dayAndItsListOfMeals.day, dayAndItsListOfMeals);
//   }

//   @override
//   Widget build(BuildContext context) {
//     // استخراج البيانات الممرة [cite: 59]
//     final dayAndItsListOfMeals =
//         ModalRoute.of(context)?.settings.arguments as MealsOfADay;

//     return Scaffold(
//       appBar: AppBar(
//         title: Center(
//           child: Text(
//             "Details page for ${dayAndItsListOfMeals.day}",
//           ),
//         ),
//       ),
//       body: GridView.builder(
//         itemCount: dayAndItsListOfMeals.listOfMealsForADay.length,
//         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 3,
//           childAspectRatio: 0.7,
//         ),
//         itemBuilder: (context, index) {
//           final currentMeal = dayAndItsListOfMeals.listOfMealsForADay[index];
          
//           return MealCard(
//             meal: currentMeal,
//             onDeleteMeal: () {
//               // استدعاء دالة الحذف [cite: 78, 79]
//               deleteAMeal(currentMeal, dayAndItsListOfMeals);
//             },
//           );
//         },
//       ),
//     );
//   }
// }