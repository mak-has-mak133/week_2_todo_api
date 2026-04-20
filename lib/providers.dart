import 'package:normal_task/providers/auth_provider.dart';
import 'package:normal_task/providers/task_provider.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

List<SingleChildWidget> providers = [
  ChangeNotifierProvider(create: (_) => AuthProvider()),
  ChangeNotifierProvider(create: (_) => TaskProvider()),
];
