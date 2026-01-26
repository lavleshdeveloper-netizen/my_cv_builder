import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:resume_builder/main.dart';
import 'package:resume_builder/models/user_personalData_model.dart';
import 'package:resume_builder/pages/profile_view.dart';
import 'package:resume_builder/pages/template_selection_view.dart';
import 'package:resume_builder/provider/personal_details_pro.dart';
import 'package:resume_builder/utils/customeBtn.dart';
import 'package:resume_builder/utils/user_service.dart';

class ProfileDetailsView extends StatefulWidget {
  const ProfileDetailsView({super.key});

  @override
  State<ProfileDetailsView> createState() => _ProfileDetailsViewState();
}

class _ProfileDetailsViewState extends State<ProfileDetailsView> {
  late final List<Widget Function(PersonalDetailsPro)> _stepWidgets = [
    (provider) => _buildPersonalInfoCard(provider: provider),
    (provider) => _buildProfessionalInfoCard(provider: provider),
    (provider) => _buildSkillsCard(provider: provider),
    (provider) =>
        ObjectiveSection(objectiveController: provider.objectiveController),
    (provider) => EmploymentHistorySection(
      employmentHistory: provider.employmentHistory,
      onHistoryUpdated: provider.onEmploymentHistoryUpdated,
    ),
    (provider) => _buildEducationDetailsCard(provider: provider),
  ];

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
            _buildAppBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Consumer<PersonalDetailsPro>(
                  builder: (context, provider, child) {
                    return Column(
                      spacing: 24,
                      children: [
                        // Profile Header
                        _buildStepIndicator(provider: provider),
                        // Personal Information Card
                        // _buildPersonalInfoCard(provider: provider),
                        _stepWidgets[provider.currentStep](provider),
                        // // Professional Information Card
                        // _buildProfessionalInfoCard(provider: provider),

                        // // Skills Card
                        // _buildSkillsCard(provider: provider),

                        // // After Professional Information Card
                        // ObjectiveSection(
                        //   objectiveController: provider.objectiveController,
                        // ),

                        // EmploymentHistorySection(
                        //   employmentHistory: provider.employmentHistory,
                        //   onHistoryUpdated: provider.onEmploymentHistoryUpdated,
                        // ),

                        // Save Button
                        // _buildSaveButton(provider: provider),
                        // Customebtn(btnText: 'Save & Next', onpressed: () {}),
                        _buildNavigationButtons(provider),
                      ],
                    );
                  },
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
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            spacing: 8,
            children: [
              // Back Button
              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Iconsax.arrow_left, color: Colors.white),
                tooltip: 'Back',
              ),

              // Title
              ShaderMask(
                shaderCallback: (bounds) => LinearGradient(
                  colors: [Colors.white, Colors.blue.shade100],
                ).createShader(bounds),
                child: Text(
                  'Create Resume',
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const Spacer(),

              // Help Icon
              IconButton(
                onPressed: () {
                  _showHelpDialog();
                },
                icon: const Icon(Iconsax.info_circle, color: Colors.white),
                tooltip: 'Help',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavigationButtons(PersonalDetailsPro provider) {
    return Row(
      children: [
        // Back Button
        if (provider.currentStep > 0)
          Expanded(
            child: ElevatedButton(
              onPressed: provider.previousStep,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey.shade300,
                foregroundColor: Colors.grey.shade700,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Text('Back'),
            ),
          ),

        if (provider.currentStep > 0) const SizedBox(width: 10),

        // Next/Save Button
        Expanded(
          child: Customebtn(
            btnText: provider.currentStep == _stepWidgets.length - 1
                ? 'Complete Profile'
                : 'Save & Next',
            onpressed: () {
              if (provider.currentStep == _stepWidgets.length - 1) {
                saveProfile();
              } else {
                debugPrint('next ${provider.currentStep}');
                provider.nextStep();
              }
            },
          ),
        ),
      ],
    );
  }

  Widget _buildProfileHeader({required PersonalDetailsPro provider}) {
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
            color: Colors.blue.shade300.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        spacing: 16,
        children: [
          // Profile Avatar
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 3),
              gradient: LinearGradient(
                colors: [
                  Colors.white.withValues(alpha: 0.2),
                  Colors.white.withValues(alpha: 0.1),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Stack(
              children: [
                const Icon(
                  Iconsax.profile_circle,
                  color: Colors.white,
                  size: 70,
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: InkWell(
                    onTap: () {
                      provider.imagePicker(imageSource: ImageSource.camera);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Iconsax.camera,
                        color: Colors.blue.shade600,
                        size: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Welcome Text
          Expanded(
            child: Column(
              spacing: 4,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Build Your Professional Profile',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'Fill in your details to create an impressive resume',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.white.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepIndicator({required PersonalDetailsPro provider}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_stepWidgets.length, (index) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: provider.currentStep == index
                ? Colors.blue.shade600
                : Colors.grey.shade300,
            border: Border.all(
              color: provider.currentStep == index
                  ? Colors.blue.shade800
                  : Colors.grey.shade400,
              width: 1,
            ),
          ),
        );
      }),
    );
  }

  Widget _buildPersonalInfoCard({required PersonalDetailsPro provider}) {
    return Column(
      spacing: 14,
      children: [
        _buildProfileHeader(provider: provider),

        _buildCard(
          title: 'Personal Information',
          icon: Iconsax.profile_circle,
          child: Column(
            spacing: 16,
            children: [
              _buildTextField(
                controller: provider.nameController,
                label: 'Full Name',
                icon: Iconsax.user,
                isRequired: true,
              ),
              _buildTextField(
                controller: provider.emailController,
                label: 'Email Address',
                icon: Iconsax.sms,
                keyboardType: TextInputType.emailAddress,
                isRequired: true,
              ),
              _buildTextField(
                controller: provider.numberController,
                label: 'Phone Number',
                icon: Iconsax.call,
                keyboardType: TextInputType.phone,
              ),
              _buildTextField(
                controller: provider.addressController,
                label: 'Address',
                icon: Iconsax.location,
                maxLines: 2,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildEducationDetailsCard({required PersonalDetailsPro provider}) {
    return _buildCard(
      title: 'Education Details',
      icon: Iconsax.book_1,
      child: Column(
        spacing: 16,
        children: [
          // High School (Basic mandatory education)
          _buildEducationSection(
            title: 'High School',
            passingYearController: provider.highSchoolPassingYearController,
            marksController: provider.highSchoolMarksController,
            isRequired: true,
          ),

          // Intermediate (Basic mandatory education)
          _buildEducationSection(
            title: 'Intermediate',
            passingYearController: provider.intermediatePassingYearController,
            marksController: provider.intermediateMarksController,
            isRequired: true,
          ),

          // Higher Education - Dynamic Sections
          Column(
            spacing: 16,
            children: [
              // Bachelor's Degree Section (Conditional)
              if (provider.hasBachelorDegree)
                _buildDegreeSection(
                  title: 'Bachelor\'s Degree',
                  degree: provider.bachelorDegree,
                  onRemove: () => provider.removeBachelorDegree(),
                ),

              // Master's Degree Section (Conditional)
              if (provider.hasMasterDegree)
                _buildDegreeSection(
                  title: 'Master\'s Degree',
                  degree: provider.masterDegree,
                  onRemove: () => provider.removeMasterDegree(),
                ),

              // Add Degree Buttons
              Row(
                children: [
                  if (!provider.hasBachelorDegree)
                    Expanded(
                      child: _buildAddDegreeButton(
                        title: 'Add Bachelor\'s Degree',
                        onTap: provider.addBachelorDegree,
                      ),
                    ),
                  if (!provider.hasBachelorDegree && !provider.hasMasterDegree)
                    SizedBox(width: 12),
                  if (!provider.hasMasterDegree)
                    Expanded(
                      child: _buildAddDegreeButton(
                        title: 'Add Master\'s Degree',
                        onTap: provider.addMasterDegree,
                      ),
                    ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Add Degree Button
  Widget _buildAddDegreeButton({
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.blue.shade200, width: 1.5),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Iconsax.add, color: Colors.blue.shade600, size: 20),
            SizedBox(width: 8),
            Flexible(
              child: Text(
                overflow:TextOverflow.clip,
                softWrap: true,
                maxLines: 2,
                title,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.blue.shade700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Degree Section with Remove option
  Widget _buildDegreeSection({
    required String title,
    required Degree degree,
    required VoidCallback onRemove,
  }) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        spacing: 12,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade800,
                ),
              ),
              GestureDetector(
                onTap: onRemove,
                child: Container(
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Icon(
                    Iconsax.trash,
                    color: Colors.red.shade600,
                    size: 16,
                  ),
                ),
              ),
            ],
          ),

          _buildTextField(
            controller: degree.degreeNameController,
            label: 'Degree Name',
            icon: Iconsax.book,
            isRequired: false,
          ),
          _buildTextField(
            controller: degree.instituteController,
            label: 'Institute Name',
            icon: Iconsax.building,
            isRequired: false,
          ),
          Row(
            spacing: 12,
            children: [
              Expanded(
                child: _buildTextField(
                  controller: degree.admissionYearController,
                  label: 'Admission Year',
                  icon: Iconsax.calendar_1,
                  keyboardType: TextInputType.number,
                  isRequired: false,
                ),
              ),
              Expanded(
                child: _buildTextField(
                  controller: degree.passingYearController,
                  label: 'Passing Year',
                  icon: Iconsax.calendar,
                  keyboardType: TextInputType.number,
                  isRequired: false,
                ),
              ),
            ],
          ),
          _buildTextField(
            controller: degree.marksController,
            label: 'Marks/CGPA (%)',
            icon: Iconsax.percentage_square,
            keyboardType: TextInputType.number,
            isRequired: false,
          ),
        ],
      ),
    );
  }

  // Helper widget for school level education
  Widget _buildEducationSection({
    required String title,
    required TextEditingController passingYearController,
    required TextEditingController marksController,
    bool isRequired = false,
  }) {
    return Column(
      spacing: 12,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.grey.shade800,
          ),
        ),
        Row(
          spacing: 12,
          children: [
            Expanded(
              child: _buildTextField(
                controller: passingYearController,
                label: 'Passing Year',
                icon: Iconsax.calendar,
                keyboardType: TextInputType.number,
                isRequired: isRequired,
              ),
            ),
            Expanded(
              child: _buildTextField(
                controller: marksController,
                label: 'Marks (%)',
                icon: Iconsax.percentage_square,
                keyboardType: TextInputType.number,
                isRequired: isRequired,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildProfessionalInfoCard({required PersonalDetailsPro provider}) {
    return _buildCard(
      title: 'Professional Information',
      icon: Iconsax.briefcase,
      child: Column(
        spacing: 16,
        children: [
          _buildTextField(
            controller: provider.professionController,
            label: 'Profession/Title',
            icon: Iconsax.briefcase,
            isRequired: true,
          ),

          // Experience Dropdown
          Column(
            spacing: 8,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                spacing: 8,
                children: [
                  Icon(Iconsax.clock, color: Colors.blue.shade600, size: 20),
                  Text(
                    'Experience Level *',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey.shade700,
                    ),
                  ),
                ],
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: provider.selectedExperience,
                    icon: Icon(
                      Iconsax.arrow_down_1,
                      color: Colors.grey.shade500,
                    ),
                    isExpanded: true,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey.shade800,
                    ),
                    items: ['0-2 Years', '2-5 Years', '5-10 Years', '10+ Years']
                        .map((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        })
                        .toList(),

                    onChanged: provider.onChangedExperianceDropDown,
                  ),
                ),
              ),
            ],
          ),

          // Education Dropdown
          Column(
            spacing: 8,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                spacing: 8,
                children: [
                  Icon(Iconsax.book, color: Colors.blue.shade600, size: 20),
                  Text(
                    'Education Level',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey.shade700,
                    ),
                  ),
                ],
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: provider.selectedEducation,
                    icon: Icon(
                      Iconsax.arrow_down_1,
                      color: Colors.grey.shade500,
                    ),
                    isExpanded: true,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey.shade800,
                    ),
                    items:
                        [
                          'High School',
                          'Associate Degree',
                          'Bachelor\'s Degree',
                          'Master\'s Degree',
                          'PhD',
                        ].map((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        }).toList(),

                    onChanged: provider.onChangedEducationDropDown,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSkillsCard({required PersonalDetailsPro provider}) {
    return _buildCard(
      title: 'Skills & Expertise',
      icon: Iconsax.code,
      child: Column(
        spacing: 16,
        children: [
          // Add Skill Input
          Row(
            spacing: 12,
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: TextField(
                    controller: provider.skillController,
                    decoration: InputDecoration(
                      hintText: 'Add a skill...',
                      hintStyle: GoogleFonts.poppins(
                        color: Colors.grey.shade400,
                      ),
                      border: InputBorder.none,
                      icon: Icon(
                        Iconsax.add,
                        color: Colors.blue.shade600,
                        size: 20,
                      ),
                    ),
                    style: GoogleFonts.poppins(fontSize: 14),
                    // onSubmitted: (_) => provider.addSkill(),
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.blue.shade600,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  onPressed: () {
                    //provider.addSkill
                  },
                  icon: const Icon(Iconsax.add, color: Colors.white),
                  tooltip: 'Add Skill',
                ),
              ),
            ],
          ),

          // Skills List
          if (provider.skills.isNotEmpty) ...[
            ...provider.skills.asMap().entries.map((entry) {
              int index = entry.key;
              Map<String, dynamic> skill = entry.value;

              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Column(
                  spacing: 8,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            skill['name'],
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.grey.shade800,
                            ),
                          ),
                        ),
                        Text(
                          '${skill['level']}%',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Colors.blue.shade600,
                          ),
                        ),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: () => provider.removeSkill(index),
                          child: Icon(
                            Iconsax.trash,
                            color: Colors.red.shade400,
                            size: 16,
                          ),
                        ),
                      ],
                    ),
                    Slider(
                      value: skill['level'].toDouble(),
                      min: 0,
                      max: 100,
                      divisions: 10,
                      activeColor: Colors.blue.shade600,
                      inactiveColor: Colors.grey.shade300,
                      onChanged: (value) =>
                          provider.updateSkillLevel(index, value),
                    ),
                  ],
                ),
              );
            }),
          ] else ...[
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                children: [
                  Icon(
                    Iconsax.note_remove,
                    color: Colors.grey.shade400,
                    size: 40,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'No skills added yet',
                    style: GoogleFonts.poppins(
                      color: Colors.grey.shade500,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    'Add your first skill to get started',
                    style: GoogleFonts.poppins(
                      color: Colors.grey.shade400,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCard({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 20,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        spacing: 16,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Card Header
          Row(
            spacing: 12,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: Colors.blue.shade600, size: 20),
              ),
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade800,
                ),
              ),
            ],
          ),

          // Card Content
          child,
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool isRequired = false,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Column(
      spacing: 8,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          spacing: 8,
          children: [
            Icon(icon, color: Colors.blue.shade600, size: 20),
            Flexible(
              child: Text(
                '$label ${isRequired ? '*' : ''}',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade700,
                ),
              ),
            ),
          ],
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            maxLines: maxLines,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.grey.shade800,
            ),
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              border: InputBorder.none,
              hintText: 'Enter your $label',
              hintStyle: GoogleFonts.poppins(color: Colors.grey.shade400),
            ),
          ),
        ),
      ],
    );
  }

  void saveProfile() {
    // Save profile data first
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'All data saved successfully!',
          style: GoogleFonts.poppins(),
        ),
        backgroundColor: Colors.green.shade600,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );

    // Navigate to template selection
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => TemplateSelectionView()),
    );
  }

  void _showHelpDialog() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Iconsax.info_circle, size: 60, color: Colors.blue.shade600),
              const SizedBox(height: 16),
              Text(
                'Profile Tips',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.blue.shade800,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                '• Fill all required fields (*)\n• Add relevant skills with accurate proficiency levels\n• Use a professional email address\n• Keep your information up to date',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                  height: 1.5,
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
}
