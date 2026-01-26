import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:resume_builder/pages/splash_view.dart';
import 'package:resume_builder/provider/education_pro.dart';
import 'package:resume_builder/provider/experience_pro.dart';
import 'package:resume_builder/provider/objective_pro.dart';
import 'package:resume_builder/provider/personal_details_pro.dart';
import 'package:resume_builder/provider/resume_pro.dart';
import 'package:resume_builder/provider/skills_pro.dart';
import 'package:resume_builder/utils/appColors.dart';
import 'package:resume_builder/utils/user_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PersonalDetailsPro()),
        ChangeNotifierProvider(create: (_) => EducationPro()),
        ChangeNotifierProvider(create: (_) => ExperiencePro()),
        ChangeNotifierProvider(create: (_) => SkillsPro()),
        ChangeNotifierProvider(create: (_) => ObjectivePro()),
        ChangeNotifierProvider(create: (_) => ResumePro()),
      ],
      child: MaterialApp(
        color: AppColors.blue,
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          bottomSheetTheme: BottomSheetThemeData(
            backgroundColor: Colors.blue.shade100,
          ),
          listTileTheme: ListTileThemeData(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
            tileColor: Colors.blue.shade50,
            iconColor: Colors.blue.shade800,
            textColor: Colors.blue.shade800,
          ),
          appBarTheme: AppBarTheme(
            iconTheme: IconThemeData(color: Colors.white),
            actionsIconTheme: IconThemeData(color: Colors.white),
            backgroundColor: Colors.blue,
            titleTextStyle: TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          scaffoldBackgroundColor: AppColors.blue,
          useSystemColors: true,
          fontFamily: GoogleFonts.aBeeZee().fontFamily,
          primarySwatch: Colors.blue,
        ),
        home: const SplashView(),
      ),
    );
  }
}

// id, name, email addres, phone number, address, profession, experiance lavel , education, skills & expertise, career objective, employment history
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final userService = UserService();

  @override
  void initState() {
    super.initState();
    _loadUsers();
  }

  List<Map<String, dynamic>> users = [];

  Future<void> _loadUsers() async {
    final data = await userService.getAllUsers(
      table: TableSelecter.personalInfo,
    );
    setState(() {
      users = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('SQFlite Demo')),
      body: ListView.builder(
        itemCount: users.length,
        itemBuilder: (context, index) {
          final user = users[index];
          return Column(
            children: [
              Text(user['name']),
              Text(user['email'] ?? 'No email'),
              Text('Age: ${user['age'] ?? 'N/A'}'),
              Text('number: ${user['number'] ?? 'N/A'}'),
              Text('address: ${user['address'] ?? 'N/A'}'),
              Text('profession: ${user['profession'] ?? 'N/A'}'),
              Text('experiancelavle: ${user['experiancelavle'] ?? 'N/A'}'),
              Text('education: ${user['education'] ?? 'N/A'}'),
              Text('skills: ${user['skills'] ?? 'N/A'}'),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await userService.insertUserData(
            user: {
              'name': 'New User ${DateTime.now().millisecondsSinceEpoch}',
              'email': 'user${DateTime.now().millisecondsSinceEpoch}@test.com',
              'age': 25,
            },
            table: TableSelecter.personalInfo,
          );
          _loadUsers();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
