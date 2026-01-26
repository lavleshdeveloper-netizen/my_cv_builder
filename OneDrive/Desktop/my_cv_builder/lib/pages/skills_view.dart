import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resume_builder/provider/skills_pro.dart';
import 'package:resume_builder/utils/appColors.dart';
import 'package:resume_builder/utils/appSize.dart';
import 'package:resume_builder/utils/ctextfield.dart';
import 'package:resume_builder/utils/customeBtn.dart';

class Skills extends StatefulWidget {
  const Skills({super.key});

  @override
  State<Skills> createState() => _SkillsState();
}

class _SkillsState extends State<Skills> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SkillsPro>().loadStoredData();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(title: const Text('Skills')),
      body: ListView(
        children: [
          Consumer<SkillsPro>(
            builder: (context, provider, child) {
              return Column(
                children: [
                  const SizedBox(height: 60),
                  CustomeTextfield(
                    controller: provider.skillsController,
                    labelText: 'Skills',
                    hintText: 'Skills',
                    maxLines: 5,
                    textInputType: TextInputType.text,
                  ),
                  SizedBox(
                    height: AppSize.height(context: context, fraction: 0.04),
                  ),
                  Customebtn(
                    btnText: 'Save',
                    onpressed: () {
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
