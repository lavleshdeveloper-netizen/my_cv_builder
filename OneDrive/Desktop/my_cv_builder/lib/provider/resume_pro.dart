import 'package:flutter/material.dart';
import 'package:printing/printing.dart';

class ResumePro extends ChangeNotifier {
  PrintingInfo? printingInfo;
  int selectedColorIndex = 0;
  List<Color> resumeThemeColors = [
    Colors.blue,
    const Color(0xFF1E3A8A), // Deep Navy Blue (Professional)
    const Color(0xFFDC2626), // Rich Red (Bold)
    const Color(0xFF16A34A), // Emerald Green (Fresh)
    const Color(0xFFEA580C), // Vibrant Orange (Energetic)
    const Color(0xFF7C3AED), // Royal Purple (Creative)
    const Color(0xFF0891B2), // Teal Blue (Modern)
    const Color(0xFF7C2D12), // Deep Brown (Executive)
    const Color(0xFF334155), // Slate Gray (Minimalist)
    const Color(0xFFBE185D), // Dark Pink (Creative/Design)
    const Color(0xFF0369A1), // Sky Blue (Trustworthy)
    const Color(0xFF5B21B6), // Indigo (Tech/Modern)
    const Color(0xFF166534), // Forest Green (Eco/Stable)
  ];

  Future<void> init() async {
    final info = await Printing.info();
    printingInfo = info;
    notifyListeners();
  }

  void onColorSelect({required int index}) {
    selectedColorIndex = index;
    notifyListeners();
  }
}
