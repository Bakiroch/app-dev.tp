import 'package:flutter/material.dart';
import '../components/my_buttons.dart';
import '../components/my_textfield.dart';
import '../models/meal.dart';

class AddNewMealScreen extends StatefulWidget {
  const AddNewMealScreen({super.key});

  @override
  State<AddNewMealScreen> createState() => _AddNewMealScreenState();
}

class _AddNewMealScreenState extends State<AddNewMealScreen> {
  // الحقول الأساسية
  final TextEditingController mealNameController = TextEditingController();
  final TextEditingController imagePathController = TextEditingController();
  
  // قائمة المتحكمات للمكونات (Ingredients)
  List<TextEditingController> listOfIngredientControllers = [];

  @override
  void dispose() {
    // تنظيف الذاكرة
    mealNameController.dispose();
    imagePathController.dispose();
    for (var controller in listOfIngredientControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Adding a New Meal')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
            children: [
              // حقل اسم الوجبة
              MyTextField(
                hintText: "Enter Meal name",
                icon: const Icon(Icons.restaurant_menu),
                controller: mealNameController,
              ),
              const SizedBox(height: 20),
              
              // حقل مسار الصورة
              MyTextField(
                hintText: "Enter Image path",
                icon: const Icon(Icons.image),
                controller: imagePathController,
              ),
              const SizedBox(height: 20),

              // قسم المكونات
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const Expanded(child: Text("List of ingredients")),
                          // زر الإضافة
                          IconButton(
                            onPressed: () {
                              setState(() {
                                listOfIngredientControllers.add(TextEditingController());
                              });
                            },
                            icon: const Icon(Icons.add),
                          ),
                          // زر الحذف
                          IconButton(
                            onPressed: () {
                              if (listOfIngredientControllers.isNotEmpty) {
                                setState(() {
                                  listOfIngredientControllers.removeLast();
                                });
                              }
                            },
                            icon: const Icon(Icons.delete),
                          ),
                        ],
                      ),
                      // قائمة حقول المكونات
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: listOfIngredientControllers.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: MyTextField(
                              hintText: "Ingredient ${index + 1}",
                              controller: listOfIngredientControllers[index],
                              icon: const Icon(Icons.abc),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // زر الحفظ
              MyElevatedButton(
                buttonLabel: "Add the meal",
                onPressed: () {
                  // 1. استخراج البيانات والتأكد من مطابقة أسماء الحقول للموديل
                  String mealName = mealNameController.text;
                  String imagePath = imagePathController.text;
                  List<String> ingredients = listOfIngredientControllers
                      .map((c) => c.text)
                      .where((text) => text.isNotEmpty) // تجاهل الحقول الفارغة
                      .toList();

                  // 2. إنشاء الكائن (تأكد من الأسماء: imgPath و listOfIngredients)
                  Meal newMeal = Meal(
                    name: mealName,
                    imgPath: imagePath,
                    listOfIngredients: ingredients,
                  );

                  // 3. العودة وإرسال الكائن
                  Navigator.pop(context, newMeal);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}