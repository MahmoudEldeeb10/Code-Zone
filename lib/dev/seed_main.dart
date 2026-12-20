// DEV TOOL (not part of the app): copies the sample courses into Firestore.
// You can delete this file when the teacher panel is ready.
//
// Run it with:
//   flutter run -d chrome -t lib/dev/seed_main.dart --web-port=5051
//
// Then sign in with the ADMIN account and press the button.

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:code_zone/core/storage/local_storage.dart';
import 'package:code_zone/features/courses/data/models/course_details_model.dart';
import 'package:code_zone/features/courses/data/models/course_model.dart';
import 'package:code_zone/features/courses/data/repositories/mock_course_repository.dart';
import 'package:code_zone/firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: SeedPage()),
  );
}

class SeedPage extends StatefulWidget {
  const SeedPage({super.key});

  @override
  State<SeedPage> createState() => _SeedPageState();
}

class _SeedPageState extends State<SeedPage> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();

  String _log = 'Sign in with the admin account, then press the button.';
  bool _busy = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _seed() async {
    setState(() {
      _busy = true;
      _log = 'Working...';
    });

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _email.text.trim(),
        password: _password.text,
      );

      // Our sample courses (the same ones the mock repository uses).
      final prefs = await SharedPreferences.getInstance();
      final mock = MockCourseRepository(
        LocalStorage(prefs),
        delay: Duration.zero,
      );
      final List<CourseModel> courses = await mock.getCourses();

      // One batch = all the writes succeed together or none of them.
      final db = FirebaseFirestore.instance;
      final batch = db.batch();

      for (int i = 0; i < courses.length; i++) {
        final CourseModel course = courses[i];
        final CourseDetailsModel details = await mock.getCourseDetails(
          course.id,
        );

        batch.set(db.collection('courses').doc(course.id), {
          ...course.toJson(),
          'lessons': [for (final lesson in details.lessons) lesson.toJson()],
          'published': true,
          'order': i,
        });
      }
      await batch.commit();

      if (!mounted) return;
      setState(() => _log = 'Done: ${courses.length} courses were written.');
    } catch (error) {
      if (!mounted) return;
      setState(() => _log = 'Failed: $error');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Seed Firestore (dev)')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: _email,
                  decoration: const InputDecoration(labelText: 'Admin email'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _password,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: 'Password'),
                ),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: _busy ? null : _seed,
                  child: const Text('Sign in and write the courses'),
                ),
                const SizedBox(height: 20),
                Text(_log),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
