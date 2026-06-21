import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taskmaster/core/utils/providers/app_provider.dart';
import 'package:taskmaster/task_master.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
);
  runApp(
    MultiProvider(providers: AppProviders.providers, child: const TaskMaster()),
  );
}
