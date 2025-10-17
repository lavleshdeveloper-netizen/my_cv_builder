import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lavlesh_portfolio/firebase_options.dart';
import 'package:lavlesh_portfolio/widgets/cappbar.dart';
import 'package:lavlesh_portfolio/widgets/containerglass.dart';
import 'package:lavlesh_portfolio/widgets/inputFiled.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter_animate/flutter_animate.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyPortfolioApp());
}

class MyPortfolioApp extends StatefulWidget {
  const MyPortfolioApp({super.key});

  @override
  State<MyPortfolioApp> createState() => _MyPortfolioAppState();
}

class _MyPortfolioAppState extends State<MyPortfolioApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LavTechStudio',
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          iconTheme: IconThemeData(color: Colors.white), // White icons app-wide
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        drawerTheme: const DrawerThemeData(
          backgroundColor: Colors.white, // Applies to all drawers
          elevation: 16,
          // Optional: scrimColor: Colors.black54 (overlay when open), shape: RoundedRectangleBorder(...)
        ),
        fontFamily: GoogleFonts.poppins().fontFamily,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blueAccent,
          brightness: Brightness.light,
        ),
        // scaffoldBackgroundColor: Colors.white,
        cardTheme: CardThemeData(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 4,
        ),
        textTheme: TextTheme(
          displayLarge: TextStyle(
            fontSize: 48,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),

          titleLarge: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
          bodyMedium: TextStyle(fontSize: 16, color: Colors.white),
        ),
      ),
      home: PortfolioHomePage(),
    );
  }
}

class PortfolioHomePage extends StatefulWidget {
  const PortfolioHomePage({super.key});

  @override
  State<PortfolioHomePage> createState() => _PortfolioHomePageState();
}

class _PortfolioHomePageState extends State<PortfolioHomePage> {
  final _scrollController = ScrollController();
  final _aboutKey = GlobalKey();
  //  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final _projectsKey = GlobalKey();
  final _skillsKey = GlobalKey();
  final _contactKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        // final isMobile = width < 600;
        final isTablet = width >= 600 && width < 1000;
        final isDesktop = width >= 1000;
        return Scaffold(
          extendBodyBehindAppBar: true,
          appBar: CAppbar(
            title: 'LavTechStudio',
            actions: [
              if (isDesktop) ...[
                _buildNavButton('About', () => _scrollTo(_aboutKey)),
                _buildNavButton('Projects', () => _scrollTo(_projectsKey)),
                _buildNavButton('Skills', () => _scrollTo(_skillsKey)),
                _buildNavButton('Contact', () => _scrollTo(_contactKey)),
              ],
            ],
          ),

          drawer: isDesktop
              ? null
              : Drawer(
                  child: ListView(
                    children: [
                      const DrawerHeader(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                          ),
                        ),
                        child: Text(
                          'Menu',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      _buildNavTile('About', () => _scrollTo(_aboutKey)),
                      _buildNavTile('Projects', () => _scrollTo(_projectsKey)),
                      _buildNavTile('Skills', () => _scrollTo(_skillsKey)),
                      _buildNavTile('Contact', () => _scrollTo(_contactKey)),
                    ],
                  ),
                ),
          body: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF667eea),
                  Color(0xFF764ba2),
                  Color(0xFFf093fb),
                ],
              ),
            ),
            child: CustomScrollView(
              controller: _scrollController,
              slivers: [
                SliverToBoxAdapter(
                  child: Column(
                    children: [
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.1,
                      ),
                      _buildHeroSection(projectsKey: _projectsKey),
                      _buildSection(
                        'About Me',
                        _aboutKey,
                        _buildAboutContent(isDesktop),
                      ),
                      _buildSection(
                        'Projects',
                        _projectsKey,
                        _buildProjectsContent(isDesktop, isTablet),
                      ),
                      _buildSection(
                        'Skills',
                        _skillsKey,
                        _buildSkillsContent(isDesktop),
                      ),
                      _buildSection(
                        'Contact',
                        _contactKey,
                        _buildContactContent(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildNavButton(String title, VoidCallback onPressed) {
    return MouseRegion(
      cursor: SystemMouseCursors.click, // Custom cursor on hover
      child: Padding(
        padding: const EdgeInsets.only(left: 8.0, right: 8.0),
        child: ContainerGlasso(
          width: 100,
          height: 40,
          child: TextButton(
            onPressed: onPressed,
            child: Text(title, style: const TextStyle(color: Colors.white)),
          ),
        ),
      ),
    );
  }

  ListTile _buildNavTile(String title, VoidCallback onPressed) {
    return ListTile(
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        onPressed();
      },
    );
  }

  void _scrollTo(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 500),
      );
    }
  }

  Widget _buildHeroSection({required GlobalKey projectsKey}) {
    // List of skill icons with their asset paths and labels
    final skills = [
      {'name': 'Flutter', 'asset': 'assets/images/flutter.png'},
      {'name': 'Firebase', 'asset': 'assets/images/firebase.png'},
      {
        'name': 'Firebase Messaging',
        'asset': 'assets/images/firebase_messaging.png',
      },
      {'name': 'GitHub', 'asset': 'assets/images/githubb.png'},
      {'name': 'RESTful API', 'asset': 'assets/images/rest_api.png'},
      {'name': 'Git', 'asset': 'assets/images/git.png'},
      {'name': 'GetX', 'asset': 'assets/images/getx.png'},
      {'name': 'BLoC', 'asset': 'assets/images/bloc.png'},
      {'name': 'MVVM', 'asset': 'assets/images/mvvm.jpg'},
      {'name': 'MVC', 'asset': 'assets/images/mvc.png'},
    ];

    return Center(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth > 800;
          final iconSize = isDesktop ? 60.0 : 40.0; // Responsive icon size
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Hero(
                tag: 'profile',
                child:
                    Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.2),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: CircleAvatar(
                            radius: isDesktop ? 80 : 60,
                            backgroundImage: AssetImage('assets/images/lavlesh_photo.jpg')
                          ),
                        )
                        .animate()
                        .fadeIn(duration: 1000.ms)
                        .scale(delay: 300.ms, curve: Curves.easeOutCubic),
              ),
              const SizedBox(height: 16),
              // Skill Icons
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Wrap(
                  spacing: isDesktop ? 16 : 12,
                  runSpacing: isDesktop ? 16 : 12,
                  alignment: WrapAlignment.center,
                  children: skills.asMap().entries.map((entry) {
                    final index = entry.key;
                    final skill = entry.value;
                    return Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.2),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              skill['asset']!,
                              width: iconSize,
                              height: iconSize,
                              fit: BoxFit.cover,
                            ),
                          ),
                        )
                        .animate()
                        .fadeIn(duration: 800.ms, delay: (500 + index * 100).ms)
                        .scale(
                          delay: (500 + index * 100).ms,
                          curve: Curves.easeOutCubic,
                        );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 24),
              // Name
              const Text(
                'Lavlesh',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 1.2,
                ),
              ).animate().slideY(
                begin: 0.3,
                end: 0,
                duration: 800.ms,
                curve: Curves.easeOut,
              ),
              const SizedBox(height: 16),
              // Animated Title
              AnimatedTextKit(
                animatedTexts: [
                  TypewriterAnimatedText(
                    'Flutter Developer | Cross-Platform Expert | App Innovator',
                    textStyle: const TextStyle(
                      fontSize: 20,
                      color: Colors.white70,
                    ),
                    speed: const Duration(milliseconds: 80),
                  ),
                ],
                totalRepeatCount: 1,
              ).animate().fadeIn(delay: 500.ms),
              const SizedBox(height: 16),
              // Description
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 32.0),
                child: Text(
                  'I create sleek, user-friendly Flutter apps with modern, responsive designs. Whether you need a dynamic mobile app or a scalable cross-platform solution, I bring ideas to life with precision and creativity. Discover my innovative portfolio below!',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.white70),
                ),
              ).animate().fadeIn(delay: 700.ms),
              const SizedBox(height: 24),
              // Social Media Links
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: InkWell(
                      onTap: () {
                        launchUrl(Uri.parse('https://github.com/Lavlesh-123'));
                      },
                      child: SizedBox(
                        height: 50,
                        width: 50,
                        child: Image.asset('assets/images/github.png'),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: InkWell(
                      onTap: () {
                        launchUrl(
                          Uri.parse(
                            'https://www.linkedin.com/in/lavlesh-kumar-8950b0238',
                          ),
                        );
                      },
                      child: SizedBox(
                        height: 50,
                        width: 50,
                        child: Image.asset('assets/images/linkedin.png'),
                      ),
                    ),
                  ),
                ],
              ).animate().slideY(
                begin: 0.3,
                end: 0,
                delay: 900.ms,
                curve: Curves.easeOut,
              ),
              const SizedBox(height: 24),
              // View Projects Button
              ContainerGlasso(
                height: 50,
                child: Center(child: Text('View My Projects')),
              ),
              // ElevatedButton(
              //   onPressed: () => _scrollTo(projectsKey),
              //   style: ElevatedButton.styleFrom(
              //     backgroundColor: Colors.white.withValues(alpha: 0.9),
              //     foregroundColor: Colors.indigo[900],
              //     padding: const EdgeInsets.symmetric(
              //       horizontal: 24,
              //       vertical: 12,
              //     ),
              //     shape: RoundedRectangleBorder(
              //       borderRadius: BorderRadius.circular(12),
              //     ),
              //     elevation: 2,
              //   ),
              //   child: const Text(
              //     'View My Projects',
              //     style: TextStyle(fontWeight: FontWeight.w600),
              //   ),
              // ).animate().scale(delay: 1100.ms, curve: Curves.easeOutCubic),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSection(String title, GlobalKey key, Widget content) {
    return VisibilityDetector(
      key: Key(title),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.1) {
          // Trigger animations or load content
        }
      },
      child: Padding(
        key: key,
        padding: const EdgeInsets.all(32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.displayLarge),
            const SizedBox(height: 16),
            content,
          ],
        ),
      ),
    );
  }

  Widget _buildAboutContent(bool isDesktop) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return isDesktop
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      '''Flutter Developer with 2 years of experience building high-performance mobile apps for health, betting, and education domains. Skilled in Dart, GetX, Bloc, Firebase, and MVVM and MVC
architecture, with a proven track record of reducing app crashes by up to 60% and enhancing
user experience through responsive UI design. Passionate about creating scalable, user-friendly
apps that drive engagement and innovation.''',
                    ),
                  ),
                  const SizedBox(width: 32),
                  const Expanded(child: FlutterLogo(size: 200)),
                ],
              )
            : Column(
                children: [
                  const FlutterLogo(size: 150),
                  const SizedBox(height: 16),
                  Text(
                    '''Flutter Developer with 2 years of experience building high-performance mobile apps for health, betting, and education domains. Skilled in Dart, GetX, Bloc, Firebase, and MVVM and MVC architecture, with a proven track record of reducing app crashes by up to 60% and enhancing user experience through responsive UI design. Passionate about creating scalable, user-friendly apps that drive engagement and innovation. ''',
                  ),
                ],
              );
      },
    );
  }

  Widget _buildProjectsContent(bool isDesktop, bool isTablet) {
    final projects = [
      {
        'name': 'Wishyo',
        'desc': '''
Spearheaded Wishyo, a dynamic betting app, in collaboration with Optivishyo, delivering a seamless user experience across platforms.
Leveraged Flutter for responsive UI and Firebase for real-time updates, boosting user engagement by 30%.
Built intuitive admin and user interfaces with secure authentication and bank API integration for streamlined transactions.
Ensured cross-platform compatibility, optimizing performance for both Android and iOS devices.''',
      },
      {
        'name': 'W Task',
        'desc': '''
Developed W Task, a cross-platform betting app using Flutter, focusing on intuitive design and robust functionality.
Integrated Firebase for secure authentication and real-time data syncing, enhancing user interaction.
Designed responsive admin and user interfaces, ensuring accessibility across devices.
Implemented bank API integration for secure, efficient transactions, improving user trust and operational efficiency.''',
      },
      {
        'name': 'MendZone',
        'desc': '''
Built MendZone, a diagnostic app for home blood checkup services, using Flutter and GetX for efficient state management.
Integrated 20+ APIs for real-time data and push notifications, enabling seamless booking and updates.
Designed a responsive, user-friendly UI, ensuring smooth navigation on all devices.
Optimized performance, reducing load times by 25% for enhanced user satisfaction.''',
      },
      {
        'name': 'TPA',
        'desc': '''
Developed TPA, a Flutter-based app streamlining insurance claim processing for third-party administrators.
Integrated Firebase for secure authentication and real-time claim tracking, improving processing efficiency.
Designed responsive admin and user interfaces, enabling seamless claim submissions and status updates.
Incorporated API-driven document verification, enhancing accuracy and user trust across platforms.''',
      },
      {
        'name': 'My CV Builder',
        'desc': '''
Created My CV Builder, a Flutter app empowering users to craft professional resumes with ease.
Utilized Provider for efficient state management and Material Design for an intuitive UI.
Enabled resume saving, editing, and PDF export/share functionalities, enhancing user flexibility.
Optimized for cross-platform use, ensuring a consistent experience on Android and iOS.''',
      },
      {
        'name': 'News App',
        'desc': '''
Engineered a Flutter-based News App delivering real-time news updates with a modern, responsive design.
Integrated APIs for dynamic content fetching, ensuring up-to-date information across categories.
Designed an intuitive UI with smooth navigation, enhancing user engagement.
Leveraged Firebase for user authentication and personalized content recommendations.''',
      },
      {
        'name': 'Chat Me App',
        'desc': '''
Developed a real-time Chat App using Flutter and BLoC for robust state management (work in progress).
Integrated Firebase Authentication and Realtime Database for secure, instant messaging.
Designed a sleek, responsive UI, ensuring seamless communication across devices.
Planned features include image and video sharing to enhance functionality (under development).''',
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: isDesktop
            ? 3
            : isTablet
            ? 2
            : 1,
        childAspectRatio: isDesktop ? 1.5 : 1.3,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: projects.length,
      itemBuilder: (context, index) {
        final project = projects[index];
        return ContainerGlasso(
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.work_outline,
                          color: Colors.green[700],
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            project['name']!,
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(
                                  color: Colors.green[700],
                                  fontWeight: FontWeight.bold,
                                ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Project description with better formatting
                    Expanded(
                      child: SingleChildScrollView(
                        child: RichText(
                          text: TextSpan(
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: Colors.white, height: 1.5),
                            children: _formatDescription(project['desc']!),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Align(
                  alignment: Alignment.bottomRight,
                  child: InkWell(
                    onTap: () {
                      if (projects[index]['name'] == 'MendZone') {
                        debugPrint('coming in if conditjio');
                        if (kIsWeb) {
                          openUrl(
                            'https://play.google.com/store/apps/details?id=com.adinid.mend.zone',
                          );
                        } else if (Platform.isIOS) {
                          openUrl(
                            'https://apps.apple.com/us/app/adinid/6504436815',
                          );
                        } else {
                          openUrl(
                            'https://play.google.com/store/apps/details?id=com.adinid.mend.zone',
                          );
                        }
                      }
                    },
                    child: ContainerGlasso(
                      // baseColor: Colors.black,
                      // width: 150,
                      height: 45,
                      child: Center(child: Text('Learn More')),
                    ),
                  ),
                ),
              ),
            ],
          ),
          // ),
        );
      },
    );
  }

  // Helper function to format the description with bullet points
  List<TextSpan> _formatDescription(String desc) {
    final lines = desc.split('\n');
    final textSpans = <TextSpan>[];

    for (final line in lines) {
      if (line.trim().isNotEmpty) {
        textSpans.add(
          TextSpan(
            text: '• ${line.trim()}\n',
            style: TextStyle(
              fontWeight:
                  line.contains('- Spearheaded') ||
                      line.contains('- Developed') ||
                      line.contains('- Built') ||
                      line.contains('- Created') ||
                      line.contains('- Engineered')
                  ? FontWeight.w600
                  : FontWeight.normal,
            ),
          ),
        );
      }
    }

    return textSpans;
  }

  Widget _buildSkillsContent(bool isDesktop) {
    final skills = [
      'Flutter',
      'Dart',
      'Firebase',
      'REST APIs',
      'UI/UX Design',
      'GetX',
      'Bloc',
      'MVVM Archetucher',
      'MVC Archetucher',
      'Github',
      'Git',
      'Health Connect',
    ];
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: skills
          .map(
            (skill) => ContainerGlasso(
              height: 40,
              width: 200,
              child: Center(child: Text(skill)),
            ),
          )
          .toList(),
    );
  }

  Widget _buildContactContent() {
    final formKey = GlobalKey<FormState>();
    final emailController = TextEditingController();
    final messageController = TextEditingController();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PopupMenuButton<String>(
          onSelected: (value) {
            if (value == 'copy the mail') {
              Clipboard.setData(
                ClipboardData(text: 'lavleshflutterdev@gmail.com'),
              );
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: Colors.black,
                  content: Text(
                    'Email copied to clipboard',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              );
            } else if (value == 'open the mail') {
              openUrl('mailto:lavleshflutterdev@gmail.com');
            }
          },
          itemBuilder: (BuildContext context) => [
            PopupMenuItem<String>(
              value: 'copy the mail',
              child: Text('Copy the mail'),
            ),
            PopupMenuItem<String>(
              value: 'open the mail',
              child: Text('Open the mail'),
            ),
          ],
          child: Text('Email: lavleshflutterdev@gmail.com'),
        ),
        PopupMenuButton(
          onSelected: (value) {
            if (value == 'Copy LinkedIn URL') {
              Clipboard.setData(
                ClipboardData(
                  text: 'https://www.linkedin.com/in/lavlesh-kumar-8950b0238',
                ),
              );
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: Colors.black,
                  content: Text(
                    'LinkedIn URL copied to clipboard',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              );
            } else if (value == 'Open LinkedIn') {
              openUrl('https://www.linkedin.com/in/lavlesh-kumar-8950b0238');
            }
          },
          itemBuilder: (BuildContext context) => [
            PopupMenuItem<String>(
              value: 'Copy LinkedIn URL',
              child: Text('Copy LinkedIn URL'),
            ),
            PopupMenuItem<String>(
              value: 'Open LinkedIn',
              child: Text('Open LinkedIn'),
            ),
          ],
          child: const Text(
            'LinkedIn: https://www.linkedin.com/in/lavlesh-kumar-8950b0238',
          ),
        ),
        PopupMenuButton(
          onSelected: (value) {
            if (value == 'Copy Github URL') {
              Clipboard.setData(ClipboardData(text: 'text'));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Github URL copied to clipboard',
                    style: TextStyle(color: Colors.white),
                  ),
                  backgroundColor: Colors.black,
                ),
              );
            } else if (value == 'Open Github') {
              openUrl('https://github.com/Lavlesh-123');
            }
          },
          itemBuilder: (BuildContext context) => [
            PopupMenuItem<String>(
              value: 'Copy Github URL',
              child: Text('Copy Github URL'),
            ),
            PopupMenuItem<String>(
              value: 'Open Github',
              child: Text('Open Github'),
            ),
          ],
          child: const Text('GitHub: https://github.com/Lavlesh-123'),
        ),
        const SizedBox(height: 16),
        Form(
          key: formKey,
          child: Column(
            children: [
              InputFiled(
                controller: emailController,
                labelText: 'Your Email',
                validator: (value) {
                  value!.isEmpty ? 'Enter an email' : null;
                  return null;
                },
              ),
              const SizedBox(height: 16),
              InputFiled(
                maxLines: 5,
                controller: messageController,
                labelText: 'Your Message',
                validator: (value) {
                  value!.isEmpty ? 'Enter a message' : null;
                  return null;
                },
              ),

              const SizedBox(height: 16),
              InkWell(
                onTap: () async {
                  if (formKey.currentState!.validate()) {
                    await FirebaseFirestore.instance
                        .collection('contacts')
                        .add({
                          'email': emailController.text,
                          'message': messageController.text,
                          'timestamp': FieldValue.serverTimestamp(),
                        })
                        .then((_) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: Colors.black,
                              content: Text(
                                'Message sent successfully!',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          );
                          emailController.clear();
                          messageController.clear();
                        })
                        .catchError((error) {
                          debugPrint("Failed to send message: $error");
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: Colors.red,
                              content: Text(
                                'Failed to send message: $error',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          );
                        });
                  }
                },
                child: ContainerGlasso(
                  height: 50,
                  child: Center(child: Text('Send Message')),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void openUrl(String url) async {
    final Uri linkedInUri = Uri.parse(url);
    await launchUrl(linkedInUri);
  }
}
