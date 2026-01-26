import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
// import 'package:resume_builder/pages/education_view.dart';
// import 'package:resume_builder/pages/experience_view.dart';
// import 'package:resume_builder/pages/personal_details_view.dart';
// import 'package:resume_builder/pages/skills_view.dart';
// import 'package:resume_builder/pages/pdf_screen.dart';
// import 'package:resume_builder/utils/appSize.dart';
// import 'package:resume_builder/utils/customeBtn.dart';
// import 'package:resume_builder/utils/list.dart';
// import 'objective_view.dart';

// class ProfileView extends StatefulWidget {
//   const ProfileView({super.key});

//   @override
//   State<ProfileView> createState() => _ProfileViewState();
// }

// class _ProfileViewState extends State<ProfileView> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(title: const Text('Profile')),
//       body: Column(
//         children: [
//           const SizedBox(height: 20),
//           Expanded(
//             child: ListView(
//               padding: const EdgeInsets.symmetric(horizontal: 20),
//               children: [
//                 Itemlist(
//                   listName: 'Personal Details',
//                   icon: Icons.person,
//                   onpressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => ProfileDetailsView(),
//                       ),
//                     );
//                   },
//                 ),
//                 const SizedBox(height: 16),
//                 Itemlist(
//                   listName: 'Education',
//                   icon: Icons.school,
//                   onpressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => EducationView()),
//                     );
//                   },
//                 ),
//                 const SizedBox(height: 16),
//                 Itemlist(
//                   listName: 'Experience',
//                   icon: Icons.work,
//                   onpressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => ExperienceView()),
//                     );
//                   },
//                 ),
//                 const SizedBox(height: 16),
//                 Itemlist(
//                   listName: 'Skills',
//                   icon: Icons.star,
//                   onpressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => Skills()),
//                     );
//                   },
//                 ),
//                 const SizedBox(height: 16),
//                 Itemlist(
//                   listName: 'Objective',
//                   icon: Icons.description,
//                   onpressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => ObjectiveView()),
//                     );
//                   },
//                 ),
//                 SizedBox(
//                   height: AppSize.height(context: context, fraction: 0.1),
//                 ),

//                 Customebtn(
//                   btnText: 'View PDF',
//                   textColor: Colors.white,
//                   onpressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => const ResumeView()),
//                     );
//                   },
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

class EmploymentHistorySection extends StatefulWidget {
  final List<Map<String, dynamic>> employmentHistory;
  final Function(List<Map<String, dynamic>>) onHistoryUpdated;

  const EmploymentHistorySection({
    super.key,
    required this.employmentHistory,
    required this.onHistoryUpdated,
  });

  @override
  State<EmploymentHistorySection> createState() => _EmploymentHistorySectionState();
}

class _EmploymentHistorySectionState extends State<EmploymentHistorySection> {
  void _addEmployment() {
    setState(() {
      widget.employmentHistory.add({
        'id': DateTime.now().millisecondsSinceEpoch,
        'organization': '',
        'role': '',
        'startDate': '',
        'endDate': '',
        'isCurrent': false,
        'description': '',
      });
    });
    widget.onHistoryUpdated(widget.employmentHistory);
  }

  void _removeEmployment(int index) {
    setState(() {
      widget.employmentHistory.removeAt(index);
    });
    widget.onHistoryUpdated(widget.employmentHistory);
  }

  void _updateEmployment(int index, String field, dynamic value) {
    setState(() {
      widget.employmentHistory[index][field] = value;
    });
    widget.onHistoryUpdated(widget.employmentHistory);
  }

  Future<void> _selectDate(BuildContext context, int index, bool isStartDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      final formattedDate = "${picked.day}/${picked.month}/${picked.year}";
      _updateEmployment(
        index, 
        isStartDate ? 'startDate' : 'endDate', 
        formattedDate
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return _buildCard(
      title: 'Employment History',
      icon: Iconsax.briefcase,
      child: Column(
        children: [
          // Add Employment Button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: _addEmployment,
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                side: BorderSide(color: Colors.blue.shade400),
              ),
              icon: Icon(Iconsax.add, color: Colors.blue.shade600),
              label: Text(
                'Add Employment',
                style: GoogleFonts.poppins(
                  color: Colors.blue.shade600,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Employment List
          if (widget.employmentHistory.isNotEmpty) ...[
            ...widget.employmentHistory.asMap().entries.map((entry) {
              int index = entry.key;
              Map<String, dynamic> employment = entry.value;
              
              return _buildEmploymentCard(index, employment);
            }).toList(),
          ] else ...[
            _buildEmptyState(),
          ],
        ],
      ),
    );
  }

  Widget _buildEmploymentCard(int index, Map<String, dynamic> employment) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          // Header with Remove button
          Row(
            children: [
              Text(
                'Experience ${index + 1}',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade800,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () => _removeEmployment(index),
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Iconsax.trash,
                    color: Colors.red.shade400,
                    size: 16,
                  ),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 12),
          
          // Organization Name
          _buildEmploymentTextField(
            label: 'Organization Name *',
            hint: 'Enter company name',
            value: employment['organization'],
            onChanged: (value) => _updateEmployment(index, 'organization', value),
            icon: Iconsax.building,
          ),
          
          const SizedBox(height: 12),
          
          // Role/Position
          _buildEmploymentTextField(
            label: 'Your Role/Position *',
            hint: 'e.g., Senior Flutter Developer',
            value: employment['role'],
            onChanged: (value) => _updateEmployment(index, 'role', value),
            icon: Iconsax.user,
          ),
          
          const SizedBox(height: 12),
          
          // Date Range
          Row(
            children: [
              Expanded(
                child: _buildDateField(
                  label: 'Start Date *',
                  value: employment['startDate'],
                  onTap: () => _selectDate(context, index, true),
                  icon: Iconsax.calendar,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildDateField(
                  label: employment['isCurrent'] ? 'Present' : 'End Date',
                  value: employment['isCurrent'] ? 'Present' : employment['endDate'],
                  onTap: employment['isCurrent'] ? null : () => _selectDate(context, index, false),
                  icon: Iconsax.calendar_1,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 8),
          
          // Current Job Checkbox
          Row(
            children: [
              Checkbox(
                value: employment['isCurrent'],
                onChanged: (value) {
                  _updateEmployment(index, 'isCurrent', value ?? false);
                  if (value == true) {
                    _updateEmployment(index, 'endDate', '');
                  }
                },
                activeColor: Colors.blue.shade600,
              ),
              Text(
                'I currently work here',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.grey.shade700,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 12),
          
          // Job Description
          _buildEmploymentTextField(
            label: 'Job Description',
            hint: 'Describe your responsibilities and achievements...',
            value: employment['description'],
            onChanged: (value) => _updateEmployment(index, 'description', value),
            icon: Iconsax.note_text,
            maxLines: 3,
          ),
        ],
      ),
    );
  }

  Widget _buildEmploymentTextField({
    required String label,
    required String hint,
    required String value,
    required Function(String) onChanged,
    required IconData icon,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: Colors.blue.shade600, size: 16),
            const SizedBox(width: 6),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.grey.shade700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: TextField(
            onChanged: onChanged,
            controller: TextEditingController(text: value),
            maxLines: maxLines,
            style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey.shade800),
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              border: InputBorder.none,
              hintText: hint,
              hintStyle: GoogleFonts.poppins(
                fontSize: 12,
                color: Colors.grey.shade400,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDateField({
    required String label,
    required String value,
    required VoidCallback? onTap,
    required IconData icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: Colors.blue.shade600, size: 16),
            const SizedBox(width: 6),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.grey.shade700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    value.isEmpty ? 'Select Date' : value,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: value.isEmpty ? Colors.grey.shade400 : Colors.grey.shade800,
                    ),
                  ),
                ),
                Icon(
                  Iconsax.calendar,
                  color: Colors.grey.shade400,
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Icon(Iconsax.briefcase, color: Colors.grey.shade400, size: 40),
          const SizedBox(height: 12),
          Text(
            'No employment history added',
            style: GoogleFonts.poppins(
              color: Colors.grey.shade600,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Add your work experience to make your resume stronger',
            style: GoogleFonts.poppins(
              color: Colors.grey.shade400,
              fontSize: 12,
            ),
            textAlign: TextAlign.center,
          ),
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
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: Colors.blue.shade600, size: 20),
              ),
              const SizedBox(width: 12),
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
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}

class ObjectiveSection extends StatefulWidget {
  final TextEditingController objectiveController;

  const ObjectiveSection({super.key, required this.objectiveController});

  @override
  State<ObjectiveSection> createState() => _ObjectiveSectionState();
}

class _ObjectiveSectionState extends State<ObjectiveSection> {
  @override
  Widget build(BuildContext context) {
    return _buildCard(
      title: 'Career Objective',
      icon: Iconsax.tag,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Iconsax.edit, color: Colors.blue.shade600, size: 20),
              const SizedBox(width: 8),
              Text(
                'Professional Summary *',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: TextField(
              controller: widget.objectiveController,
              maxLines: 4,
              style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey.shade800),
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.all(16),
                border: InputBorder.none,
                hintText: 'Write a brief summary of your career goals, skills, and what you bring to the table...',
                hintStyle: GoogleFonts.poppins(color: Colors.grey.shade400),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${widget.objectiveController.text.length}/500 characters',
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: widget.objectiveController.text.length > 500 
                  ? Colors.red.shade600 
                  : Colors.grey.shade500,
            ),
          ),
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
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: Colors.blue.shade600, size: 20),
              ),
              const SizedBox(width: 12),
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
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}