import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resume_builder/provider/experience_pro.dart';
import 'package:resume_builder/utils/appColors.dart';
import 'package:resume_builder/utils/appSize.dart';
import 'package:resume_builder/utils/ctextfield.dart';
import 'package:resume_builder/utils/customeBtn.dart';

class ExperienceView extends StatefulWidget {
  const ExperienceView({super.key});

  @override
  State<ExperienceView> createState() => _ExperienceViewState();
}

class _ExperienceViewState extends State<ExperienceView> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ExperiencePro>().loadStoredData();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(title: const Text('Experience')),
      body: ListView(
        children: [
          Consumer<ExperiencePro>(
            builder: (BuildContext context, provider, Widget? child) {
              return Column(
                spacing: AppSize.height(context: context, fraction: 0.02),
                children: [
                  SizedBox(
                    height: AppSize.height(context: context, fraction: 0.02),
                  ),
                  CustomeTextfield(
                    controller: provider.companyNameController,
                    labelText: 'Company Name',
                    hintText: 'Company Name',

                    focusNode: provider.companyName,
                  ),
                  CustomeTextfield(
                    controller: provider.jobTitlesController,
                    labelText: 'Job Title',
                    hintText: 'Job Title',

                    focusNode: provider.jobTitles,
                  ),
                  CustomeTextfield(
                    controller: provider.startDateController,
                    labelText: 'Start Date',
                    hintText: 'Start Date',
                    textInputType: TextInputType.datetime,
                    focusNode: provider.startDate,
                  ),
                  CustomeTextfield(
                    controller: provider.endDateController,
                    labelText: 'End Date',
                    hintText: 'End Date',
                    textInputType: TextInputType.datetime,
                    focusNode: provider.endDate,
                  ),
                  CustomeTextfield(
                    controller: provider.detailsController,
                    labelText: 'Details',
                    hintText: 'Details',
                    textInputType: TextInputType.text,
                    focusNode: provider.details,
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
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
