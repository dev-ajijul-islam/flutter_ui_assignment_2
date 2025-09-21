import 'package:flutter/material.dart';
import 'package:flutter_ui_assignment_2/custom_widgets/course_card.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
   const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<Map<String, dynamic>> courses = [
    {
      "title": "App Development with Flutter",
      "image": "assets/images/flutter.jpg",
      "batch": "ব্যাচ ১৩",
      "seatsLeft": "৩ সিট বাকি",
      "daysLeft": "৮ দিন বাকি",
    },
    {
      "title": "App Development with React Native",
      "image": "assets/images/react-native.jpg",
      "batch": "ব্যাচ ২১",
      "seatsLeft": "৫ সিট বাকি",
      "daysLeft": "১২ দিন বাকি",
    },
    {
      "title": "Web Development with Typescript",
      "image": "assets/images/typescript.jpg",
      "batch": "ব্যাচ ৯",
      "seatsLeft": "২ সিট বাকি",
      "daysLeft": "৬ দিন বাকি",
    },
    {
      "title": "Flutter Workspace Launchpad",
      "image": "assets/images/flutter_launchpad.jpg",
      "batch": "ব্যাচ ৭",
      "seatsLeft": "৪ সিট বাকি",
      "daysLeft": "১৫ দিন বাকি",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Courses"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding:  EdgeInsets.all(5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("All Courses", style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.670,
                ),
                itemCount: courses.length,
                itemBuilder: (context, index) {
                  return CourseCard(
                    title: courses[index]["title"],
                    seatLeft: courses[index]["seatsLeft"],
                    daysLeft: courses[index]["daysLeft"],
                    batch: courses[index]["batch"],
                    image: courses[index]["image"],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
