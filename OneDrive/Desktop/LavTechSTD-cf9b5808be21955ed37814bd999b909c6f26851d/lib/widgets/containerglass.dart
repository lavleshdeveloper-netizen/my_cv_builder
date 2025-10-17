import 'dart:ui';

import 'package:flutter/material.dart';

class ContainerGlasso extends StatelessWidget {
  final double width;
  final double height;
  final Widget? child;
  final double borderRadius;
  final double blurStrength;
  final Color baseColor;
  
  const ContainerGlasso({
    super.key,
    this.width = 150,
    this.height = 50,
    this.child,
    this.borderRadius = 20,
    this.blurStrength = 10,
    this.baseColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        // Glassmorphism effect
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            baseColor.withOpacity(0.2),
            baseColor.withOpacity(0.1),
            baseColor.withOpacity(0.05),
          ],
        ),
        border: Border.all(
          color: baseColor.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: blurStrength,
            sigmaY: blurStrength,
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(borderRadius),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  baseColor.withOpacity(0.15),
                  baseColor.withOpacity(0.05),
                ],
              ),
            ),
            child: child ?? const SizedBox(),
          ),
        ),
      ),
    );
  }
}

class GlassmorphismExample extends StatelessWidget {
  const GlassmorphismExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(  // Added this to enable the menu button
        title: const Text('Glassmorphism Demo'),
        backgroundColor: Colors.transparent,  // Matches your gradient theme
        elevation: 0,  // Optional: Removes shadow for glassmorphic feel
      ),
      drawer: Drawer(  // Populated with content
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,  // Or match your gradient
              ),
              child: Text(
                'Menu Header',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              onTap: () {
                // Handle navigation or close drawer
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.contact_mail),
              title: const Text('Contact'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: Container(
        // ... (rest of your code remains unchanged)
        width: double.infinity,
        height: double.infinity,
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
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Your ContainerGlasso widgets...
            ],
          ),
        ),
      ),
    );
  }
}