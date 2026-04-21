// import 'package:appdev/screens/ingredients_ofa_meal_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:hive_flutter/hive_flutter.dart';
// import 'models/meal.dart';
// import 'models/meals_of_a_day.dart';
// import 'screens/home_screen.dart';
// import 'screens/meals_of_a_day_screen.dart';
// import 'screens/add_new_meal_screen.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
  
//   // تهيئة Hive
//   await Hive.initFlutter();
  
//   // تسجيل الـ Adapters
//   Hive.registerAdapter(MealAdapter());
//   Hive.registerAdapter(MealsOfADayAdapter());
  
//   // فتح الصندوق الرئيسي
//   await Hive.openBox<MealsOfADay>('MealsBDD');

//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       initialRoute: '/',
//       routes: {
//         '/': (context) => const HomeScreen(),
//         'MealsOfADayScreen': (context) => const MealsOfADayScreen(),
//         'IngredientsOfAMealScreen': (context) => const IngredientsOfAMealScreen(),
//         'AddNewMealScreen': (context) => const AddNewMealScreen(),
//       },
//     );
//   }
// }

import 'package:appdev/firebase_options.dart';
import 'package:appdev/models/meal.dart';
import 'package:appdev/models/meals_of_a_day.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'screens/home_screen.dart';
import './screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/meals_of_a_day_screen.dart';
import 'screens/add_new_meal_screen.dart';
import 'screens/ingredients_ofa_meal_screen.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
);
  // تهيئة Hive
  await Hive.initFlutter();
  
  // تسجيل الـ Adapters
  Hive.registerAdapter(MealAdapter());
  Hive.registerAdapter(MealsOfADayAdapter());
  
  // فتح الصندوق الرئيسي
  await Hive.openBox<MealsOfADay>('MealsBDD');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        "HomeScreen": (context) => HomeScreen(),
        "LoginScreen": (context) => LoginScreen(),
        "SignupScreen": (context) => SignupScreen(),
        "MealsOfADayScreen": (context) => MealsOfADayScreen(),
        "AddNewMealScreen": (context) => AddNewMealScreen(),
        "IngredientsOfAMealScreen": (context) => IngredientsOfAMealScreen()
        } ,
      debugShowCheckedModeBanner: false,
      title: 'My Meal Planner',
      theme: ThemeData(
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.black,
    titleTextStyle: TextStyle(
      color: Colors.orange,
      fontSize: 17,
      fontWeight: FontWeight.bold,
    ),
    iconTheme: IconThemeData(color: Colors.orange),
  ),
),
      // home: SignupScreen()
      // home: HomeScreen(),
      home: LoginScreen(),
      // home: MealsOfADayScreen(),
      // home: AddNewMealScreen(),
      // home: IngredientsOfAMealScreen(),
    );
  }
}