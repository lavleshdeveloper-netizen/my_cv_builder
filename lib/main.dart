// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:intl/intl.dart';

// void main() => runApp(MyApp());

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         primaryColor: Colors.teal,
//         scaffoldBackgroundColor: Colors.grey[100],
//         fontFamily: 'Roboto',
//         appBarTheme: AppBarTheme(
//           backgroundColor: Colors.teal,
//           iconTheme: IconThemeData(color: Colors.white),
//           titleTextStyle: TextStyle(
//             color: Colors.white,
//             fontSize: 22,
//             fontWeight: FontWeight.bold,
//           ),
//           elevation: 3,
//         ),
//         elevatedButtonTheme: ElevatedButtonThemeData(
//           style: ElevatedButton.styleFrom(
//             padding: EdgeInsets.symmetric(vertical: 16),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(12),
//             ),
//           ),
//         ),
//       ),
//       home: DashboardScreen(),
//     );
//   }
// }

// class DashboardScreen extends StatelessWidget {
//   final List<DashboardItem> items = [
//     DashboardItem('View Profile', Icons.person, Colors.blue),
//     DashboardItem('View E-Card', Icons.credit_card, Colors.green),
//     DashboardItem('Claim Intimation', Icons.notifications, Colors.orange),
//     DashboardItem('Hospital Search', Icons.local_hospital, Colors.red),
//     DashboardItem('Track Claim', Icons.track_changes, Colors.purple),
//     DashboardItem('Contact Us', Icons.contact_support, Colors.teal),
//     DashboardItem('Download', Icons.download, Colors.indigo),
//     DashboardItem('Document', Icons.description, Colors.brown),
//   ];

//   DashboardScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Image.asset(
//           'assets/images/logo.png',
//           height: 120,
//           width: 120,
//         ),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.logout),
//             onPressed: () {
//               // Logout logic
//             },
//           ),
//         ],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: GridView.builder(
//           gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//             crossAxisCount: MediaQuery.of(context).size.width > 600 ? 4 : 2,
//             crossAxisSpacing: 16,
//             mainAxisSpacing: 16,
//             childAspectRatio: 1,
//           ),
//           itemCount: items.length,
//           itemBuilder: (context, index) {
//             return _buildDashboardItem(
//               items[index],
//               onPressed: () {
//                 if (items[index].title == 'Claim Intimation') {
//                   Get.to(() => ClaimIntimationScreen(),
//                       transition: Transition.rightToLeft);
//                 } else if (items[index].title == 'View Profile') {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => ViewProfile(),
//                     ),
//                   );
//                 } else {
//                   // Placeholder for other screens
//                   Get.snackbar(
//                     'Navigation',
//                     'Navigating to ${items[index].title}',
//                     snackPosition: SnackPosition.BOTTOM,
//                   );
//                   // Add navigation logic for other items as needed
//                 }
//               },
//             );
//           },
//         ),
//       ),
//     );
//   }

//   Widget _buildDashboardItem(DashboardItem item,
//       {required VoidCallback onPressed}) {
//     return InkWell(
//       onTap: onPressed, // Use the provided onPressed callback
//       borderRadius: BorderRadius.circular(20),
//       splashColor: item.color.withOpacity(0.2),
//       child: Card(
//         elevation: 6,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(20),
//         ),
//         shadowColor: item.color.withOpacity(0.4),
//         child: Padding(
//           padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Container(
//                 padding: EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [
//                       item.color.withOpacity(0.8),
//                       item.color.withOpacity(0.5),
//                     ],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//                   shape: BoxShape.circle,
//                 ),
//                 child: Icon(item.icon, size: 30, color: Colors.white),
//               ),
//               SizedBox(height: 12),
//               Text(
//                 item.title,
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   fontSize: 15,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.grey[800],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class DashboardItem {
//   final String title;
//   final IconData icon;
//   final Color color;

//   DashboardItem(this.title, this.icon, this.color);
// }

// class ClaimController extends GetxController {
//   var selectedPatient = ''.obs;
//   var claimType = 'Reimbursement'.obs;
//   var selectedCategory = ''.obs;
//   var sumInsured = ''.obs;
//   final isLoading = false.obs;

//   var selectedState = ''.obs;
//   var selectedCity = ''.obs;
//   var selectedHospital = ''.obs;
//   var hospitalAddress = ''.obs;

//   var intimationDate = DateTime.now().obs;
//   var mobileNumber = ''.obs;
//   var email = ''.obs;

//   void setDate(DateTime date) {
//     intimationDate.value = date;
//   }
// }

// class ClaimIntimationScreen extends StatelessWidget {
//   final ClaimController controller = Get.put(ClaimController());

//   ClaimIntimationScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[50],
//       appBar: AppBar(
//         centerTitle: true,
//         title: Text('Claim Intimation',
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.w600,
//               color: Colors.white,
//             )),
//         elevation: 2,
//         shadowColor: Colors.teal.withOpacity(0.2),
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             _buildCard(
//               title: 'Patient Information',
//               icon: Icons.personal_injury,
//               children: [
//                 _buildDropdown('Patient Name*', ['John', 'Jane', 'Bob'],
//                     controller.selectedPatient),
//                 SizedBox(height: 16),
//                 _buildToggleButtons(),
//               ],
//             ),
//             SizedBox(height: 20),
//             _buildCard(
//               title: 'Claim Details',
//               icon: Icons.description,
//               children: [
//                 _buildDropdown('Claim Category*', ['General', 'Emergency'],
//                     controller.selectedCategory),
//                 SizedBox(height: 16),
//                 _buildTextField('Sum Insured', controller.sumInsured,
//                     prefixText: '₹'),
//               ],
//             ),
//             SizedBox(height: 20),
//             _buildCard(
//               title: 'Hospital Search',
//               icon: Icons.local_hospital,
//               children: [
//                 Row(
//                   children: [
//                     Expanded(
//                       child: _buildDropdown('State*', ['State1', 'State2'],
//                           controller.selectedState),
//                     ),
//                     SizedBox(width: 16),
//                     Expanded(
//                       child: _buildDropdown(
//                           'City*', ['City1', 'City2'], controller.selectedCity),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 16),
//                 _buildDropdown('Hospital Name*', ['Apollo', 'Fortis'],
//                     controller.selectedHospital),
//                 SizedBox(height: 16),
//                 _buildTextField('Hospital Address*', controller.hospitalAddress,
//                     maxLines: 3, icon: Icons.location_on),
//               ],
//             ),
//             SizedBox(height: 20),
//             _buildCard(
//               title: 'Contact Information',
//               icon: Icons.contact_page,
//               children: [
//                 _buildDatePicker(context),
//                 SizedBox(height: 16),
//                 _buildTextField('Mobile Number*', controller.mobileNumber,
//                     keyboardType: TextInputType.phone, icon: Icons.phone),
//                 SizedBox(height: 16),
//                 _buildTextField('Email Id*', controller.email,
//                     keyboardType: TextInputType.emailAddress,
//                     icon: Icons.email),
//               ],
//             ),
//             SizedBox(height: 30),
//             Obx(() => AnimatedContainer(
//                   duration: Duration(milliseconds: 300),
//                   height: 50,
//                   margin: EdgeInsets.symmetric(horizontal: 40),
//                   child: controller.isLoading.value
//                       ? Center(
//                           child: CircularProgressIndicator(color: Colors.white))
//                       : ElevatedButton(
//                           onPressed: () {},
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Colors.teal[700],
//                             shadowColor: Colors.teal.withOpacity(0.3),
//                             elevation: 5,
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                           ),
//                           child: Text('SUBMIT CLAIM',
//                               style: TextStyle(
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.w600,
//                                 letterSpacing: 0.8,
//                                 color: Colors.white,
//                               )),
//                         ),
//                 )),
//             SizedBox(height: 20),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildCard(
//       {required String title, required List<Widget> children, IconData? icon}) {
//     return Card(
//       margin: EdgeInsets.zero,
//       elevation: 2,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(16),
//         side: BorderSide(color: Colors.grey[200]!, width: 1),
//       ),
//       child: Padding(
//         padding: EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Icon(icon, size: 22, color: Colors.teal[700]),
//                 SizedBox(width: 12),
//                 Text(title,
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.w600,
//                       color: Colors.grey[800],
//                     )),
//               ],
//             ),
//             Divider(color: Colors.grey[300], height: 24),
//             ...children,
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildDropdown(
//       String label, List<String> items, RxString selectedItem) {
//     return Obx(() => DropdownButtonFormField<String>(
//           decoration: InputDecoration(
//             labelText: label,
//             floatingLabelStyle: TextStyle(color: Colors.teal[700]),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(10),
//               borderSide: BorderSide(color: Colors.grey[300]!),
//             ),
//             filled: true,
//             fillColor: Colors.grey[50],
//             // prefixIcon: Icon(Icons.arrow_drop_down, color: Colors.grey[600]),
//           ),
//           dropdownColor: Colors.white,
//           borderRadius: BorderRadius.circular(12),
//           value: selectedItem.value.isEmpty ? null : selectedItem.value,
//           items: items
//               .map((e) => DropdownMenuItem(
//                     value: e,
//                     child: Text(e, style: TextStyle(fontSize: 15)),
//                   ))
//               .toList(),
//           onChanged: (val) => selectedItem.value = val!,
//         ));
//   }

//   Widget _buildTextField(String label, RxString value,
//       {int maxLines = 1,
//       TextInputType? keyboardType,
//       String? prefixText,
//       IconData? icon}) {
//     return Obx(() => TextFormField(
//           initialValue: value.value,
//           maxLines: maxLines,
//           keyboardType: keyboardType,
//           decoration: InputDecoration(
//             labelText: label,
//             prefixText: prefixText,
//             prefixIcon:
//                 icon != null ? Icon(icon, color: Colors.grey[600]) : null,
//             floatingLabelStyle: TextStyle(color: Colors.teal[700]),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(10),
//               borderSide: BorderSide(color: Colors.grey[300]!),
//             ),
//             filled: true,
//             fillColor: Colors.grey[50],
//           ),
//           style: TextStyle(fontSize: 15),
//           onChanged: (val) => value.value = val,
//         ));
//   }

//   Widget _buildToggleButtons() {
//     return Obx(() => ToggleButtons(
//           direction: Axis.horizontal,
//           onPressed: (index) =>
//               controller.claimType.value = ['Reimbursement', 'Cashless'][index],
//           borderRadius: BorderRadius.circular(10),
//           selectedColor: Colors.white,
//           fillColor: WidgetStateColor.resolveWith((states) =>
//               states.contains(WidgetState.selected)
//                   ? Colors.teal[700]!
//                   : Colors.transparent),
//           color: Colors.teal[700],
//           constraints: BoxConstraints.expand(width: 138, height: 48),
//           isSelected: [
//             controller.claimType.value == 'Reimbursement',
//             controller.claimType.value == 'Cashless'
//           ],
//           children: [
//             Text('Reimbursement',
//                 style: TextStyle(fontWeight: FontWeight.w500)),
//             Text('Cashless', style: TextStyle(fontWeight: FontWeight.w500)),
//           ],
//         ));
//   }

//   Widget _buildDatePicker(BuildContext context) {
//     return Obx(() => TextFormField(
//           readOnly: true,
//           decoration: InputDecoration(
//             labelText: 'Intimation Date',
//             prefixIcon: Icon(Icons.calendar_today, color: Colors.grey[600]),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(10),
//               borderSide: BorderSide(color: Colors.grey[300]!),
//             ),
//             filled: true,
//             fillColor: Colors.grey[50],
//           ),
//           controller: TextEditingController(
//             text: DateFormat('dd MMM yyyy')
//                 .format(controller.intimationDate.value),
//           ),
//           style: TextStyle(fontSize: 15),
//           onTap: () async {
//             final pickedDate = await showDatePicker(
//               context: context,
//               initialDate: controller.intimationDate.value,
//               firstDate: DateTime.now().subtract(Duration(days: 365)),
//               lastDate: DateTime(2100),
//               builder: (context, child) => Theme(
//                 data: ThemeData.light().copyWith(
//                   colorScheme: ColorScheme.light(
//                     primary: Colors.teal[700]!,
//                     onPrimary: Colors.white,
//                   ),
//                 ),
//                 child: child!,
//               ),
//             );
//             if (pickedDate != null) controller.setDate(pickedDate);
//           },
//         ));
//   }
// }

// class ViewProfile extends StatelessWidget {
//   const ViewProfile({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('View Profile')),
//       body: Center(
//         child: Icon(Icons.person, size: 100),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'You have pushed the button this many times:',
            ),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
