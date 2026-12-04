import 'package:material_ui/material_ui.dart';
import 'package:our_story/core/theme/app_theme.dart';
import 'package:our_story/features/home/home_screen.dart';
import 'package:our_story/features/progress/progress_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ProgressService.init();
  runApp(const OurStoryApp());
}

class OurStoryApp extends StatelessWidget {
  const OurStoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Our Story · Deepak & Nikku',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const HomeScreen(),
    );
  }
}
