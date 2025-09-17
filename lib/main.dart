import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'bloc/meal_analysis_bloc.dart';
import 'features/meal_analysis/presentation/pages/meal_camera_page.dart';
import 'injection_container.dart' as di;
import 'core/theme/app_theme.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env", mergeWith: {
    'GEMINI_API_KEY': 'AIzaSyD_BTaW-EHAGYWmfO2tpvvlLTOmWtdLJDk',
    'BASE_URL': 'https://api.gemini.ai',
  });

  await Hive.initFlutter();
  await di.init();
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<MealAnalysisBloc>(
          create: (_) => di.sl['mealAnalysisBloc'],
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'AI Meal Planner',
        theme: AppTheme.light(),
        home: MainShell(),
      ),
    );
  }
}
class MainShell extends StatefulWidget {
  @override
  _MainShellState createState() => _MainShellState();
}
class _MainShellState extends State<MainShell> {
  int _index = 0;
  final List<Widget> _pages = [
    MealCameraPage(),
    // MealPlannerPage(),
    // HistoryPage(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.camera_alt), label: 'Analyze'),
          NavigationDestination(icon: Icon(Icons.restaurant_menu), label:
          'Planner'),
          NavigationDestination(icon: Icon(Icons.history), label: 'History'),
        ],
      ),
    );
  }
}
