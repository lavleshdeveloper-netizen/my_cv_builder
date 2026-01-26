import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:resume_builder/models/resume_template.dart';
import 'package:resume_builder/pages/pdf_screen.dart';
// import 'package:resume_builder/pages/resume_view.dart';

class TemplateSelectionView extends StatefulWidget {
  const TemplateSelectionView({super.key});

  @override
  State<TemplateSelectionView> createState() => _TemplateSelectionViewState();
}

class _TemplateSelectionViewState extends State<TemplateSelectionView> {
  int _selectedCategory = 0;
  final List<String> _categories = [
    'All',
    'Professional',
    'Modern',
    'Creative',
    'Simple',
  ];

  // Sample templates data
  final List<ResumeTemplate> _templates = [
    ResumeTemplate(
      id: '1',
      name: 'Professional Classic',
      description: 'Clean and traditional design for corporate jobs',
      thumbnail: 'assets/templates/classic.png',
      accentColor: Colors.blue.shade700,
      category: 'Professional',
    ),
    ResumeTemplate(
      id: '2',
      name: 'Modern Tech',
      description: 'Sleek design perfect for tech professionals',
      thumbnail: 'assets/templates/modern.jpg',
      accentColor: Colors.purple.shade600,
      category: 'Modern',
    ),
    ResumeTemplate(
      id: '3',
      name: 'Creative Portfolio',
      description: 'Eye-catching design for creative fields',
      thumbnail: 'assets/templates/creative.png',
      accentColor: Colors.orange.shade600,
      category: 'Creative',
    ),
    ResumeTemplate(
      id: '4',
      name: 'Minimalist',
      description: 'Simple and elegant for all industries',
      thumbnail: 'assets/templates/minimal.png',
      accentColor: Colors.green.shade600,
      category: 'Simple',
    ),
    ResumeTemplate(
      id: '5',
      name: 'Executive',
      description: 'Premium design for senior positions',
      thumbnail: 'assets/templates/executive.png',
      accentColor: Colors.indigo.shade600,
      category: 'Professional',
      isPremium: true,
    ),
    ResumeTemplate(
      id: '6',
      name: 'Startup',
      description: 'Fresh and modern for startup culture',
      thumbnail: 'assets/templates/startup.png',
      accentColor: Colors.teal.shade600,
      category: 'Modern',
    ),
    ResumeTemplate(
      id: '7',
      name: 'Academic',
      description: 'Formal design for academic positions',
      thumbnail: 'assets/templates/academic.png',
      accentColor: Colors.brown.shade600,
      category: 'Professional',
    ),
    ResumeTemplate(
      id: '8',
      name: 'Colorful',
      description: 'Vibrant design to stand out',
      thumbnail: 'assets/templates/colorful.jpg',
      accentColor: Colors.pink.shade600,
      category: 'Creative',
    ),
    ResumeTemplate(
      id: '9',
      name: 'Two Column',
      description: 'Modern two-column layout',
      thumbnail: 'assets/templates/two_column.png',
      accentColor: Colors.blue.shade600,
      category: 'Modern',
    ),
    ResumeTemplate(
      id: '10',
      name: 'Timeline',
      description: 'Chronological experience focus',
      thumbnail: 'assets/templates/timeline.png',
      accentColor: Colors.deepPurple.shade600,
      category: 'Professional',
    ),
  ];

  List<ResumeTemplate> get _filteredTemplates {
    if (_selectedCategory == 0) return _templates;
    return _templates
        .where(
          (template) => template.category == _categories[_selectedCategory],
        )
        .toList();
  }

  void _onTemplateSelected(ResumeTemplate template) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResumeView(selectedTemplate: template),
      ),
    );
  }

  void _showTemplatePreview(ResumeTemplate template) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(20),
        child: TemplatePreviewDialog(template: template),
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

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    // Header Section
                    _buildHeader(),

                    const SizedBox(height: 24),

                    // Category Tabs
                    _buildCategoryTabs(),

                    const SizedBox(height: 24),

                    // Templates Grid
                    _buildTemplatesGrid(),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.blue.shade600,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:0.1),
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
              // Back Button
              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Iconsax.arrow_left, color: Colors.white),
                tooltip: 'Back',
              ),

              const SizedBox(width: 8),

              // Title
              ShaderMask(
                shaderCallback: (bounds) => LinearGradient(
                  colors: [Colors.white, Colors.blue.shade100],
                ).createShader(bounds),
                child: Text(
                  'Choose Template',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const Spacer(),

              // Search Icon
              IconButton(
                onPressed: () {
                  // Implement search functionality
                },
                icon: const Icon(Iconsax.search_normal, color: Colors.white),
                tooltip: 'Search Templates',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue.shade300, Colors.blue.shade600],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.shade300.withValues(alpha:0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          // Icon
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha:0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Iconsax.gallery, color: Colors.white, size: 30),
          ),

          const SizedBox(width: 16),

          // Text Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Choose Your Resume Style',
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Select from ${_templates.length}+ professionally designed templates',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.white.withValues(alpha:0.9),
                  ),
                ),
              ],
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
        padding: const EdgeInsets.symmetric(horizontal: 4),
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(
                _categories[index],
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w500,
                  color: _selectedCategory == index
                      ? Colors.white
                      : Colors.grey.shade700,
                ),
              ),
              selected: _selectedCategory == index,
              selectedColor: Colors.blue.shade600,
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(color: Colors.grey.shade300),
              ),
              onSelected: (selected) {
                setState(() {
                  _selectedCategory = selected ? index : 0;
                });
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildTemplatesGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.75, // Adjust this value if needed
      ),
      itemCount: _filteredTemplates.length,
      itemBuilder: (context, index) {
        final template = _filteredTemplates[index];
        return _buildTemplateCard(template);
      },
    );
  }

  Widget _buildTemplateCard(ResumeTemplate template) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: 320),
      child: GestureDetector(
        onTap: () => _onTemplateSelected(template),
        onLongPress: () => _showTemplatePreview(template),
        child: Container(
          // height: 220, // Fixed total height
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha:0.1),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Template Thumbnail - Fixed height
              Container(
                height: 110,
                decoration: BoxDecoration(
                  color: template.accentColor.withValues(alpha:0.1),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                  border: Border.all(
                    color: template.accentColor.withValues(alpha:0.2),
                  ),
                ),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(16),
                        topRight: Radius.circular(16),
                      ),
                      child: Image.asset(
                        template.thumbnail,
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          // Fallback if image fails to load
                          return Container(
                            color: template.accentColor.withValues(alpha:0.1),
                            child: Center(
                              child: Icon(
                                Iconsax.document,
                                color: template.accentColor,
                                size: 35,
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    if (template.isPremium)
                      Positioned(
                        top: 6,
                        right: 6,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.amber.shade600,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Iconsax.crown, color: Colors.white, size: 9),
                              const SizedBox(width: 2),
                              Text(
                                'PRO',
                                style: GoogleFonts.poppins(
                                  fontSize: 7,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                    Positioned(
                      bottom: 6,
                      right: 6,
                      child: GestureDetector(
                        onTap: () => _showTemplatePreview(template),
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha:0.7),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Iconsax.eye,
                            color: Colors.white,
                            size: 12,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Content Area - Fixed height
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            template.name,
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey.shade800,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            template.description,
                            style: GoogleFonts.poppins(
                              fontSize: 9,
                              color: Colors.grey.shade600,
                              height: 1.1,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),

                      SizedBox(
                        width: double.infinity,
                        height: 28, // Fixed button height
                        child: ElevatedButton(
                          onPressed: () => _onTemplateSelected(template),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: template.accentColor,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                          child: Text(
                            'Use Template',
                            style: GoogleFonts.poppins(
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Template Preview Dialog
class TemplatePreviewDialog extends StatelessWidget {
  final ResumeTemplate template;

  const TemplatePreviewDialog({super.key, required this.template});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 600,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        template.name,
                        style: GoogleFonts.poppins(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey.shade800,
                        ),
                      ),
                      Text(
                        template.description,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Iconsax.close_circle),
                ),
              ],
            ),
          ),

          // Preview Content
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: template.accentColor.withValues(alpha:0.05),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: template.accentColor.withValues(alpha:0.2),
                ),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Iconsax.document_text,
                      color: template.accentColor,
                      size: 60,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Template Preview',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: template.accentColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'This would show an actual preview\nof the resume template',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Action Buttons
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Cancel',
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ResumeView(selectedTemplate: template),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: template.accentColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Use This Template',
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
