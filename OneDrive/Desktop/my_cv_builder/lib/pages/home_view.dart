// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:resume_builder/pages/login_view.dart';
// import 'package:resume_builder/pages/profile_view.dart';
// import 'package:resume_builder/utils/customeBtn.dart';

// class HomePageView extends StatefulWidget {
//   const HomePageView({super.key});

//   @override
//   State<HomePageView> createState() => _HomePageViewState();
// }

// class _HomePageViewState extends State<HomePageView> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.blue,
//         title: const Text('Home'),
//         actions: [
//           Row(
//             children: [
//               TextButton.icon(
//                 onPressed: () async {
//                   await FirebaseAuth.instance.signOut().then((_) {
//                     if (context.mounted) {
//                       Navigator.pushReplacement(
//                         context,
//                         MaterialPageRoute(builder: (context) => LoginView()),
//                       );
//                     }
//                   });
//                 },
//                 label: Text('Logout',style: TextStyle(color: Colors.white),),
//                 icon: Icon(Icons.logout,color: Colors.white,),
//               ),
//             ],
//           ),
//         ],
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             SizedBox(
//               height: 300,
//               width: double.infinity,
//               child: Image.asset('assets/images/resume_splash_final.png'),
//             ),
//             const SizedBox(height: 250),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Customebtn(
//                 btnText: 'Create Resume',
//                 textColor: Colors.white,
//                 onpressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => const ProfileView()),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';

import 'create_resume_view.dart';

class HomePageView extends StatefulWidget {
  const HomePageView({super.key});

  @override
  State<HomePageView> createState() => _HomePageViewState();
}

class _HomePageViewState extends State<HomePageView> {
  int _selectedIndex = 0;
  final List<String> _categories = ['All', 'PDF Tools', 'Resume', 'Documents'];

  // Feature data
  final List<Map<String, dynamic>> _features = [
    {
      'title': 'Create Resume',
      'icon': Iconsax.document_text,
      'color': Colors.blue,
      'category': 'Resume',
      'description': 'Build professional resumes',
      'gradient': [Colors.blue.shade600, Colors.blue.shade800],
    },
    {
      'title': 'Merge PDF',
      'icon': Iconsax.document_copy,
      'color': Colors.purple,
      'category': 'PDF Tools',
      'description': 'Combine multiple PDF files',
      'gradient': [Colors.purple.shade600, Colors.purple.shade800],
    },
    {
      'title': 'Split PDF',
      'icon': Iconsax.scissor,
      'color': Colors.orange,
      'category': 'PDF Tools',
      'description': 'Split PDF into multiple files',
      'gradient': [Colors.orange.shade600, Colors.orange.shade800],
    },
    {
      'title': 'Compress PDF',
      'icon': Iconsax.archive,
      'color': Colors.green,
      'category': 'PDF Tools',
      'description': 'Reduce PDF file size',
      'gradient': [Colors.green.shade600, Colors.green.shade800],
    },
    {
      'title': 'Image to PDF',
      'icon': Iconsax.image,
      'color': Colors.pink,
      'category': 'PDF Tools',
      'description': 'Convert images to PDF',
      'gradient': [Colors.pink.shade600, Colors.pink.shade800],
    },
    {
      'title': 'Protect PDF',
      'icon': Iconsax.lock,
      'color': Colors.red,
      'category': 'PDF Tools',
      'description': 'Add password protection',
      'gradient': [Colors.red.shade600, Colors.red.shade800],
    },
    {
      'title': 'Unlock PDF',
      'icon': Iconsax.unlock,
      'color': Colors.teal,
      'category': 'PDF Tools',
      'description': 'Remove PDF password',
      'gradient': [Colors.teal.shade600, Colors.teal.shade800],
    },
    {
      'title': 'Edit PDF',
      'icon': Iconsax.edit,
      'color': Colors.indigo,
      'category': 'PDF Tools',
      'description': 'Modify PDF content',
      'gradient': [Colors.indigo.shade600, Colors.indigo.shade800],
    },
  ];

  List<Map<String, dynamic>> get _filteredFeatures {
    if (_selectedIndex == 0) return _features;
    return _features
        .where((feature) => feature['category'] == _categories[_selectedIndex])
        .toList();
  }

  void _onFeatureTap(Map<String, dynamic> feature) {
    if (feature['title'] == 'Create Resume') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const ProfileDetailsView()),
      );
    } else {
      // Show coming soon dialog for other features
      _showComingSoonDialog(feature['title']);
    }
  }

  void _showComingSoonDialog(String featureName) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Iconsax.clock, size: 60, color: Colors.blue.shade600),
              const SizedBox(height: 16),
              Text(
                featureName,
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.blue.shade800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Coming Soon!',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  color: Colors.grey.shade600,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade600,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    'Got It',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.blue.shade50, Colors.purple.shade50, Colors.white],
          ),
        ),
        child: Column(
          children: [
            // Custom App Bar
            _buildAppBar(),

            // Header Section
            _buildHeader(),

            // Categories
            _buildCategoryTabs(),

            // Features Grid
            Expanded(child: _buildFeaturesGrid()),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.blue.shade600, // Single primary color
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // App Logo/Name with small gradient accent
              ShaderMask(
                shaderCallback: (bounds) => LinearGradient(
                  colors: [Colors.white, Colors.blue.shade100],
                ).createShader(bounds),
                child: Text(
                  'PDF Master',
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const Spacer(),

              Row(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Iconsax.profile_circle, color: Colors.white),
                  ),
                  PopupMenuButton<String>(
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        value: 'logout',
                        child: Row(
                          children: [
                            Icon(Iconsax.logout, color: Colors.red.shade600),
                            const SizedBox(width: 8),
                            Text('Logout', style: GoogleFonts.poppins()),
                          ],
                        ),
                      ),
                    ],
                    icon: Icon(Iconsax.more, color: Colors.white),
                    // ... rest of the code
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome Text
          ShaderMask(
            shaderCallback: (bounds) => LinearGradient(
              colors: [Colors.blue.shade700, Colors.purple.shade700],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ).createShader(bounds),
            child: Text(
              'All PDF Tools in One App',
              style: GoogleFonts.poppins(
                fontSize: 28,
                fontWeight: FontWeight.w700,
                height: 1.2,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Create, edit, and manage your PDF documents with ease',
            style: GoogleFonts.poppins(
              fontSize: 16,
              color: Colors.grey.shade600,
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 20),

          // Search Bar
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search tools...',
                hintStyle: GoogleFonts.poppins(color: Colors.grey.shade400),
                prefixIcon: Icon(
                  Iconsax.search_normal,
                  color: Colors.grey.shade400,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 16,
                  horizontal: 20,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryTabs() {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ChoiceChip(
              label: Text(
                _categories[index],
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w500,
                  color: _selectedIndex == index
                      ? Colors.white
                      : Colors.grey.shade700,
                ),
              ),
              selected: _selectedIndex == index,
              selectedColor: Colors.blue.shade600,
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(color: Colors.grey.shade300),
              ),
              onSelected: (selected) {
                setState(() {
                  _selectedIndex = selected ? index : 0;
                });
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildFeaturesGrid() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.85,
        ),
        itemCount: _filteredFeatures.length,
        itemBuilder: (context, index) {
          final feature = _filteredFeatures[index];
          return _buildFeatureCard(feature);
        },
      ),
    );
  }

  Widget _buildFeatureCard(Map<String, dynamic> feature) {
    return GestureDetector(
      onTap: () => _onFeatureTap(feature),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: feature['gradient'] as List<Color>,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: (feature['gradient'][0] as Color).withOpacity(0.3),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Background Pattern
            Positioned(
              top: -10,
              right: -10,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
              ),
            ),

            // Content
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Icon
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      feature['icon'] as IconData,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),

                  const Spacer(),

                  // Title
                  Text(
                    feature['title'],
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 4),

                  // Description
                  Text(
                    feature['description'],
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: Colors.white.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/*
// Primary Colors
Color primaryBlue = Colors.blue.shade700;
Color primaryPurple = Colors.purple.shade700;

// Background Gradients
LinearGradient mainGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Colors.blue.shade50, Colors.purple.shade50, Colors.white],
);

// Button Gradients
LinearGradient buttonGradient = LinearGradient(
  colors: [Colors.blue.shade600, Colors.purple.shade600],
);
 */
