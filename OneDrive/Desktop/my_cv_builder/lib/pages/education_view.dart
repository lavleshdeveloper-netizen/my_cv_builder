import 'package:flutter/material.dart';
import 'package:resume_builder/provider/education_pro.dart';
import 'package:resume_builder/utils/appColors.dart';
import 'package:resume_builder/utils/appSize.dart';
import 'package:resume_builder/utils/ctextfield.dart';
import 'package:resume_builder/utils/customeBtn.dart';
import 'package:provider/provider.dart';

class EducationView extends StatefulWidget {
  const EducationView({super.key});

  @override
  State<EducationView> createState() => _EducationViewState();
}

class _EducationViewState extends State<EducationView> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<EducationPro>().loadStoredData();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(title: const Text('Education')),
      body: ListView(
        children: [
          Consumer<EducationPro>(
            builder: (context, provider, child) {
              return Column(
                spacing: AppSize.height(context: context, fraction: 0.02),
                children: [
                  SizedBox(
                    height: AppSize.height(context: context, fraction: 0.02),
                  ),

                  CustomeTextfield(
                    controller: provider.degreeController,
                    labelText: 'Enter name of degree',
                    hintText: 'Enter name of degree',
                  ),
                  CustomeTextfield(
                    textInputType: TextInputType.number,
                    controller: provider.degreeMarksController,
                    labelText: 'Enter the marks of graduation out of 100',
                    hintText: 'Enter the marks of graduation out of 100',
                  ),
                  CustomeTextfield(
                    textInputType: TextInputType.datetime,
                    controller: provider.degreePassingYearController,
                    labelText: 'Enter starting and ending year of graduation',
                    hintText: 'Enter starting and ending year of graduation',
                  ),
                  CustomeTextfield(
                    textInputType: TextInputType.number,
                    controller: provider.twelfthMarksController,
                    labelText: 'Enter the marks of 12th out of 100',
                    hintText: 'Enter the marks of 12th out of 100',
                  ),
                  CustomeTextfield(
                    textInputType: TextInputType.datetime,
                    controller: provider.twelfthPassingYearController,
                    labelText: 'Enter starting and ending year of 12th',
                    hintText: 'Enter starting and ending year of 12th',
                  ),
                  CustomeTextfield(
                    textInputType: TextInputType.number,
                    controller: provider.highSchoolMarksController,
                    labelText: 'Enter the marks of 10th out of 100',
                    hintText: 'Enter the marks of 10th out of 100',
                  ),
                  CustomeTextfield(
                    textInputType: TextInputType.datetime,
                    controller: provider.highSchoolPassingYearController,
                    labelText: 'Enter starting and ending year of 10th',
                    hintText: 'Enter starting and ending year of 10th',
                  ),

                  Customebtn(
                    btnText: 'Save',
                    onpressed: () async {
                      provider.onSave().then((_) {
                        if (context.mounted) {
                          Navigator.pop(context);
                        }
                      });
                    },
                  ),
                  SizedBox(
                    height: AppSize.height(context: context, fraction: 0.1),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
