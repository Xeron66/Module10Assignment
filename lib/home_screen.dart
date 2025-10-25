import 'package:flutter/material.dart';// Make sure this import path is correct for your project
import 'package:module10_assignment/widgets/course_cards.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Module 10 Assignment')),
      body: GridView.count(

        padding: const EdgeInsets.all(10),
        crossAxisCount: 2,
        crossAxisSpacing: 5,
        mainAxisSpacing: 5,
        childAspectRatio: 0.45,

        children: const [
          CourseCards(
            img:
                'https://cdn.ostad.app/course/cover/2024-12-17T11-35-19.890Z-Course%20Thumbnail%2012.jpg',
            label: 'Full Stack Web Development with JavaScript (MERN)',
            batch: 'Batch 10',
            seats: '50 seats',
            days: '30 days',
          ),
          CourseCards(
            img:
                'https://cdn.ostad.app/course/cover/2024-12-19T15-48-52.487Z-Full-Stack-Web-Development-with-Python,-Django-&-React.jpg',
            label: 'Full Stack Web Development with Python, Django & React',
            batch: 'Batch 9',
            seats: '75 seats',
            days: '35 days',
          ),
          CourseCards(
            img:
                'https://cdn.ostad.app/course/cover/2024-12-18T15-29-34.261Z-Untitled-1%20(23).jpg',
            label: 'Full Stack Web Development with ASP.Net Core',
            batch: 'Batch 9',
            seats: '75 seats',
            days: '35 days',
          ),
          CourseCards(
            img:
                'https://cdn.ostad.app/course/cover/2024-12-18T15-24-44.114Z-Untitled-1%20(21).jpg',
            label: 'SQA: Manual & Automated Testing',
            batch: 'Batch 9',
            seats: '75 seats',
            days: '35 days',
          ),
        ],
      ),
    );
  }
}

