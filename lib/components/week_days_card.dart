import 'package:flutter/material.dart';
import '../models/meals_of_a_day.dart';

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

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      width: 150,
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        color: Colors.amber,
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      child: Column(
        children: [
          Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                dayAndItsListOfMeals.day,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      "MealsOfADayScreen",
                      arguments: dayAndItsListOfMeals,
                    );
                  },
                  icon: Icon(Icons.visibility),
                  color: Colors.orange,
                ),
                IconButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AddNewMealScreen(),
                      ),
                    ).then((newMeal) {
                      if (newMeal != null) {
                        setState(() {
                          dayAndItsListOfMeals.listOfMealsForADay.add(newMeal);
                        });
                      }
                    });
                  },
                  icon: Icon(Icons.add),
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

// import 'package:flutter/material.dart';
// import '../models/meals_of_a_day.dart';

// class WeekDaysCard extends StatelessWidget {
//   final MealsOfADay dayAndItsListOfMeals;
//   const WeekDaysCard({required this.dayAndItsListOfMeals});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 60,
//       width: 150,
//       padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.black),
//         color: Colors.amber,
//         borderRadius: BorderRadius.all(Radius.circular(10)),
//       ),
//       child: Column(
//         children: [
//           Expanded(
//             child: Align(
//               alignment: Alignment.centerLeft,
//               child: Text(dayAndItsListOfMeals.day, style: TextStyle(fontWeight: FontWeight.bold)),
//             ),
//           ),
//           Expanded(
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.end,
//               children: [
//                 IconButton(
//                   padding: EdgeInsets.zero,
//                   onPressed: () {
//                     Navigator.pushNamed(context, "MealsOfADayScreen", arguments: dayAndItsListOfMeals);
//                   },
//                   icon: Icon(Icons.visibility),
//                   color: Colors.orange,
//                 ),
//                 IconButton(
//                   padding: EdgeInsets.zero,
//                   onPressed: () {
//                     Navigator.pushNamed(context, "AddNewMealScreen");
//                   },
//                   icon: Icon(Icons.add),
//                   color: Colors.black,
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
