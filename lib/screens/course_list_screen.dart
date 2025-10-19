import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/course.dart';

class CourseListScreen extends StatefulWidget {
  const CourseListScreen({super.key});

  @override
  State<CourseListScreen> createState() => _CourseListScreenState();
}

class _CourseListScreenState extends State<CourseListScreen> {
  List<Course> courses = [];

  Future<void> loadCourses() async {
    final data = await DatabaseHelper.instance.getAllCourses();
    if (!mounted) return;
    setState(() {
      courses = data;
    });
  }

  @override
  void initState() {
    super.initState();
    loadCourses();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Liste des cours')),
      body: ListView.builder(
        itemCount: courses.length,
        itemBuilder: (context, index) {
          final course = courses[index];
          return ListTile(
            title: Text(course.name),
            subtitle: Text(course.description),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () {
              Navigator.pushNamed(
                context,
                '/course_detail',
                arguments: course.id,
              );
            },
          );
        },
      ),
    );
  }
}
