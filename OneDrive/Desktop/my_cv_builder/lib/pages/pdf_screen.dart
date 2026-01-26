import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:provider/provider.dart';
import 'package:resume_builder/models/resume_template.dart';
import 'package:resume_builder/provider/resume_pro.dart';
import 'package:resume_builder/utils/pdf_utils.dart';

class ResumeView extends StatefulWidget {
   final ResumeTemplate? selectedTemplate;
  
  const ResumeView({super.key, this.selectedTemplate});

  @override
  State<ResumeView> createState() => _ResumeViewState();
}

class _ResumeViewState extends State<ResumeView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ResumePro>().init();
    });
  }

  // Convert Material Color to PDF Color
  PdfColor _convertColorToPdf(Color color) {
    return PdfColor.fromInt(color.value);
  }

  @override
  Widget build(BuildContext context) {
    pw.RichText.debug = true;
    final actions = <PdfPreviewAction>[
      if (!kIsWeb)
        const PdfPreviewAction(icon: Icon(Icons.save), onPressed: saveAsFile),
    ];

    return Scaffold(
      body: Consumer<ResumePro>(
        builder: (context, provider, child) {
          return CustomScrollView(
            physics: BouncingScrollPhysics(),
            slivers: [
              SliverAppBar(stretch: true, title: Text('Resume')),
              SliverToBoxAdapter(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Select Theme Color:',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 60,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: provider.resumeThemeColors.length,
                          itemBuilder: (BuildContext context, int index) {
                            return GestureDetector(
                              onTap: () {
                                provider.onColorSelect(index: index);
                              },
                              child: Container(
                                margin: const EdgeInsets.all(4),
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: provider.resumeThemeColors[index],
                                  border: Border.all(
                                    color: provider.selectedColorIndex == index
                                        ? Colors.black
                                        : Colors.grey,
                                    width: 3,
                                  ),
                                ),
                                child: provider.selectedColorIndex == index
                                    ? const Icon(
                                        Icons.check,
                                        color: Colors.white,
                                      )
                                    : null,
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Divider(height: 1, color: Colors.black),
              ),
              // PDF Preview
              SliverFillRemaining(
                child: PdfPreview(
                  maxPageWidth: 600,
                  canChangePageFormat: false,
                  canChangeOrientation: false,
                  canDebug: false,
                  actions: actions,
                  onPrinted: showPrintedToast,
                  actionBarTheme: PdfActionBarTheme(
                    backgroundColor: Colors.blue,
                  ),
                  enableScrollToPage: true,
                  onShared: showSharedToast,
                  build: (format) => generatePdf(
                    format,
                    primaryColor: _convertColorToPdf(
                      provider.resumeThemeColors[provider.selectedColorIndex],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
