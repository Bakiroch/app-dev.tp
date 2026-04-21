import 'package:flutter/material.dart';
import 'package:hive/hive.dart'; // استيراد Hive
import '../models/meals_of_a_day.dart';
import '../models/meal.dart';
import '../screens/add_new_meal_screen.dart';

class WeekDaysCard extends StatefulWidget {
  final MealsOfADay dayAndItsListOfMeals;

  const WeekDaysCard({super.key, required this.dayAndItsListOfMeals});

  @override
  _WeekDaysCardState createState() => _WeekDaysCardState();
}

class _WeekDaysCardState extends State<WeekDaysCard> {
  late MealsOfADay dayAndItsListOfMeals;

  @override
  void initState() {
    super.initState();
    dayAndItsListOfMeals = widget.dayAndItsListOfMeals;
  }

  // دالة لإضافة الوجبة وحفظها في Hive
  Future<void> _addNewMealAndSave(Meal newMeal) async {
    // 1. تحديث الواجهة (UI)
    setState(() {
      dayAndItsListOfMeals.listOfMealsForADay.add(newMeal);
    });

    // 2. الحفظ في قاعدة البيانات (Hive)
    var box = Hive.box<MealsOfADay>('MealsBDD');
    
    // نستخدم اسم اليوم كمفتاح (Key) للتأكد من تحديث اليوم الصحيح
    await box.put(dayAndItsListOfMeals.day, dayAndItsListOfMeals);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80, // قمت بزيادة الارتفاع قليلاً ليناسب المحتوى
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        color: Colors.amber,
        borderRadius: const BorderRadius.all(Radius.circular(10)),
      ),
      child: Column(
        children: [
          Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                dayAndItsListOfMeals.day,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // زر عرض الوجبات
                IconButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      "MealsOfADayScreen",
                      arguments: dayAndItsListOfMeals,
                    );
                  },
                  icon: const Icon(Icons.visibility),
                  color: Colors.orange,
                ),
                // زر إضافة وجبة جديدة
                IconButton(
                  padding: EdgeInsets.zero,
                  onPressed: () async {
                    // الانتقال لصفحة إضافة وجبة وانتظار النتيجة
                    final newMeal = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AddNewMealScreen(),
                      ),
                    );

                    if (newMeal != null && newMeal is Meal) {
                      // استدعاء دالة الحفظ
                      _addNewMealAndSave(newMeal);
                    }
                  },
                  icon: const Icon(Icons.add),
                  color: Colors.black,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}