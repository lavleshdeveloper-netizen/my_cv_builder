import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resume_builder/provider/objective_pro.dart';
import 'package:resume_builder/utils/appColors.dart';
import 'package:resume_builder/utils/appSize.dart';
import 'package:resume_builder/utils/ctextfield.dart';
import 'package:resume_builder/utils/customeBtn.dart';

class ObjectiveView extends StatefulWidget {
  const ObjectiveView({super.key});

  @override
  State<ObjectiveView> createState() => _ObjectiveViewState();
}

class _ObjectiveViewState extends State<ObjectiveView> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ObjectivePro>().loadStoredData();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(title: const Text('Objective')),
      body: ListView(
        children: [
          Consumer<ObjectivePro>(
            builder: (context, provider, child) {
              return Column(
                spacing: AppSize.height(context: context, fraction: 0.03),
                children: [
                  SizedBox(
                    height: AppSize.height(context: context, fraction: 0.02),
                  ),
                  CustomeTextfield(
                    controller: provider.objectiveController,
                    labelText: 'Objective',
                    hintText: 'Objective',
                    maxLines: 5,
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
