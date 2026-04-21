import 'package:flutter/material.dart';
import '../components/week_days_card.dart';
import '../models/meals_of_a_day.dart';
import '../models/meal.dart';

class HomeScreen extends StatelessWidget {
final List<MealsOfADay> week_days_list = [
  MealsOfADay(
    day: "Saturday",
    listOfMealsForADay: [
      Meal(
        name: "Scrambled Eggs with Toast",
        imgPath: "assets/scrambled_eggs.jpg",
        listOfIngredients: ["Eggs", "Milk", "Butter", "Bread", "Salt", "Pepper"]
      ),
      Meal(
        name: "Grilled Chicken Salad",
        imgPath: "assets/grilled_chicken_salad.jpg",
        listOfIngredients: ["Chicken breast", "Lettuce", "Tomatoes", "Cucumber", "Olive oil", "Lemon juice", "Salt", "Pepper"]
      ),
      Meal(
        name: "Spaghetti Bolognese",
        imgPath: "assets/spaghetti_bolognese.jpg",
        listOfIngredients: ["Spaghetti", "Ground beef", "Tomato sauce", "Onion", "Garlic", "Olive oil", "Parmesan cheese", "Salt", "Pepper"]
      ),
    ],
  ),
  MealsOfADay(
    day: "Sunday",
    listOfMealsForADay: [
      Meal(
        name: "Oatmeal with Fruits",
        imgPath: "assets/oatmeal.jpg",
        listOfIngredients: ["Oats", "Milk", "Banana", "Strawberries", "Honey"]
      ),
      Meal(
        name: "Fish and Chips",
        imgPath: "assets/fish_and_chips.jpg",
        listOfIngredients: ["Fish fillet", "Potatoes", "Flour", "Eggs", "Breadcrumbs", "Oil", "Salt", "Lemon"]
      ),
      Meal(
        name: "Vegetable Stir-Fry with Rice",
        imgPath: "assets/vegetable_stir_fry.jpg",
        listOfIngredients: ["Rice", "Carrots", "Broccoli", "Bell peppers", "Soy sauce", "Garlic", "Ginger", "Oil"]
      ),
    ],
  ),
  MealsOfADay(
    day: "Monday",
    listOfMealsForADay: [
      Meal(
        name: "Pancakes with Maple Syrup",
        imgPath: "assets/pancakes.jpg",
        listOfIngredients: ["Flour", "Eggs", "Milk", "Baking powder", "Maple syrup", "Butter"]
      ),
      Meal(
        name: "Beef Burger with Fries",
        imgPath: "assets/beef_burger.jpg",
        listOfIngredients: ["Beef patty", "Burger bun", "Lettuce", "Tomatoes", "Cheese", "Potatoes", "Oil", "Salt"]
      ),
      Meal(
        name: "Chicken Curry with Rice",
        imgPath: "assets/chicken_curry.jpg",
        listOfIngredients: ["Chicken breast", "Rice", "Curry powder", "Coconut milk", "Onion", "Garlic", "Oil", "Salt"]
      ),
    ],
  ),
  MealsOfADay(
    day: "Tuesday",
    listOfMealsForADay: [
      Meal(
        name: "Yogurt with Granola",
        imgPath: "assets/yogurt_granola.jpg",
        listOfIngredients: ["Yogurt", "Granola", "Honey", "Berries"]
      ),
      Meal(
        name: "Caesar Salad with Grilled Chicken",
        imgPath: "assets/caesar_salad.jpg",
        listOfIngredients: ["Chicken breast", "Lettuce", "Croûtons", "Parmesan cheese", "Caesar dressing", "Olive oil"]
      ),
      Meal(
        name: "Beef Tacos",
        imgPath: "assets/beef_tacos.jpg",
        listOfIngredients: ["Ground beef", "Taco shells", "Lettuce", "Tomatoes", "Cheese", "Sour cream", "Taco seasoning"]
      ),
    ],
  ),
  MealsOfADay(
    day: "Wednesday",
    listOfMealsForADay: [
      Meal(
        name: "Avocado Toast",
        imgPath: "assets/avocado_toast.jpg",
        listOfIngredients: ["Bread", "Avocado", "Lemon juice", "Salt", "Pepper", "Olive oil"]
      ),
      Meal(
        name: "Sushi Rolls",
        imgPath: "assets/sushi_rolls.jpg",
        listOfIngredients: ["Rice", "Nori sheets", "Fish (salmon/tuna)", "Cucumber", "Avocado", "Soy sauce", "Wasabi"]
      ),
      Meal(
        name: "Lamb Chops with Mashed Potatoes",
        imgPath: "assets/lamb_chops.jpg",
        listOfIngredients: ["Lamb chops", "Potatoes", "Butter", "Milk", "Garlic", "Rosemary", "Salt", "Pepper"]
      ),
    ],
  ),
  MealsOfADay(
    day: "Thursday",
    listOfMealsForADay: [
      Meal(
        name: "Smoothie Bowl",
        imgPath: "assets/smoothie_bowl.jpg",
        listOfIngredients: ["Banana", "Berries", "Yogurt", "Granola", "Honey"]
      ),
      Meal(
        name: "Pizza Margherita",
        imgPath: "assets/pizza_margherita.jpg",
        listOfIngredients: ["Pizza dough", "Tomato sauce", "Mozzarella cheese", "Basil", "Olive oil", "Salt"]
      ),
      Meal(
        name: "Shrimp Fried Rice",
        imgPath: "assets/shrimp_fried_rice.jpg",
        listOfIngredients: ["Rice", "Shrimp", "Eggs", "Carrots", "Peas", "Soy sauce", "Garlic", "Oil"]
      ),
    ],
  ),
  MealsOfADay(
    day: "Friday",
    listOfMealsForADay: [
      Meal(
        name: "French Toast",
        imgPath: "assets/french_toast.jpg",
        listOfIngredients: ["Bread", "Eggs", "Milk", "Cinnamon", "Maple syrup", "Butter"]
      ),
      Meal(
        name: "Grilled Salmon with Asparagus",
        imgPath: "assets/grilled_salmon.jpg",
        listOfIngredients: ["Salmon fillet", "Asparagus", "Lemon", "Olive oil", "Salt", "Pepper"]
      ),
      Meal(
        name: "Beef Stew",
        imgPath: "assets/beef_stew.jpg",
        listOfIngredients: ["Beef", "Potatoes", "Carrots", "Onion", "Garlic", "Tomato paste", "Beef broth", "Oil"]
      ),
    ],
  ),
];
  // final List<String> week_days_list = [
  //   "Saturday","Sanday","Monday","Thuesday","Wednesday","Thursday","Friday"
  // ];

  @override
  Widget build(BuildContext context) {
        return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(onPressed: (){
            Navigator.pushNamedAndRemoveUntil(context, "LoginScreen", (route) => false);
          }, icon: Icon(Icons.exit_to_app))
        ],
        title: const Center(child: Text("Home page",style: TextStyle(),),),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.separated(
  itemCount: week_days_list.length,
  separatorBuilder: (context, index) => SizedBox(height: 12),
  itemBuilder: (context, index) =>
      WeekDaysCard(dayAndItsListOfMeals: week_days_list[index]),
),
      ),
    );

  }
}