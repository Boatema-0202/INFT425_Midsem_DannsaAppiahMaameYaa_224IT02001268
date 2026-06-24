import 'package:flutter/material.dart';

import '../constants/app_constants.dart';
import '../models/students.dart';
import '../utils/navigation_helper.dart';
import 'profile_task_list_screen.dart';

class ProfileScreen extends StatelessWidget {
  final Student student;

  const ProfileScreen({super.key, required this.student});

  String get _initial {
    final name = student.name.trim();
    return name.isNotEmpty ? name[0].toUpperCase() : '?';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: Padding(
        padding: AppConstants.screenPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: CircleAvatar(
                radius: 40,
                child: Text(
                  _initial,
                  style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: AppConstants.spacingLG),
            Card(
              elevation: AppConstants.cardElevation,
              shape: AppConstants.cardShape,
              child: Padding(
                padding: AppConstants.screenPadding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      student.name,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: AppConstants.spacingSM),
                    Text('ID: ${student.studentID}'),
                    const SizedBox(height: AppConstants.spacingXS),
                    Text('Programme: ${student.programme}'),
                    const SizedBox(height: AppConstants.spacingXS),
                    Text('Level: ${student.level}'),
                  ],
                ),
              ),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                NavigationHelper.push(
                  context,
                  const ProfileTaskListScreen(),
                );
              },
              child: const Text('View Tasks'),
            ),
            const SizedBox(height: AppConstants.spacingMD),
            ElevatedButton(
              onPressed: () {
                // TODO: Implement edit profile action
              },
              child: const Text('Edit profile'),
            ),
          ],
        ),
      ),
    );
  }
}
