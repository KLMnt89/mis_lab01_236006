import 'package:material_ui/material_ui.dart';

import 'screens/details.dart';
import 'screens/home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Распоред за испити',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      initialRoute: "/",
      routes: {
        "/": (context) =>
            const MyHomePage(title: 'Распоред за испити - 236006'),
        "/details": (context) => const DetailsPage(),
      },
    );
  }
}
