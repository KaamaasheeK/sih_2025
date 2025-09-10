
// // import 'package:flutter/material.dart';
// // import 'package:file_picker/file_picker.dart';
// // import 'package:fluttertoast/fluttertoast.dart';
// // import 'package:flutter_map/flutter_map.dart';
// // import 'package:latlong2/latlong.dart';

// // void main() {
// //   runApp(MyApp());
// // }

// // class MyApp extends StatelessWidget {
// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       title: 'File Upload & Map',
// //       theme: ThemeData(primarySwatch: Colors.blue),
// //       home: HomeScreen(),
// //     );
// //   }
// // }

// // class HomeScreen extends StatefulWidget {
// //   @override
// //   _HomeScreenState createState() => _HomeScreenState();
// // }

// // class _HomeScreenState extends State<HomeScreen> {
// //   String? _fileName;

// //   // File picker
// //   Future<void> _pickFile() async {
// //     FilePickerResult? result = await FilePicker.platform.pickFiles(
// //       type: FileType.custom,
// //       allowedExtensions: ['csv', 'pdf', 'xlsx'],
// //     );

// //     if (result != null) {
// //       setState(() {
// //         _fileName = result.files.single.name;
// //       });
// //       Fluttertoast.showToast(
// //           msg: "Selected: $_fileName",
// //           toastLength: Toast.LENGTH_SHORT,
// //           gravity: ToastGravity.BOTTOM);
// //     } else {
// //       Fluttertoast.showToast(
// //           msg: "No file selected",
// //           toastLength: Toast.LENGTH_SHORT,
// //           gravity: ToastGravity.BOTTOM);
// //     }
// //   }

// //   // Latitude & Longitude input dialog
// //   void _showLatLngDialog() {
// //     double? latitude;
// //     double? longitude;

// //     showDialog(
// //       context: context,
// //       builder: (context) => AlertDialog(
// //         title: Text("Enter Latitude & Longitude"),
// //         content: Column(
// //           mainAxisSize: MainAxisSize.min,
// //           children: [
// //             TextField(
// //               keyboardType:
// //                   TextInputType.numberWithOptions(decimal: true, signed: true),
// //               decoration: InputDecoration(labelText: "Latitude"),
// //               onChanged: (val) => latitude = double.tryParse(val),
// //             ),
// //             TextField(
// //               keyboardType:
// //                   TextInputType.numberWithOptions(decimal: true, signed: true),
// //               decoration: InputDecoration(labelText: "Longitude"),
// //               onChanged: (val) => longitude = double.tryParse(val),
// //             ),
// //           ],
// //         ),
// //         actions: [
// //           TextButton(
// //             onPressed: () {
// //               if (latitude != null && longitude != null) {
// //                 Navigator.pop(context);
// //                 Navigator.push(
// //                   context,
// //                   MaterialPageRoute(
// //                     builder: (context) =>
// //                         MapScreen(lat: latitude!, lng: longitude!),
// //                   ),
// //                 );
// //               } else {
// //                 Fluttertoast.showToast(
// //                   msg: "Please enter valid numbers",
// //                   toastLength: Toast.LENGTH_SHORT,
// //                   gravity: ToastGravity.BOTTOM,
// //                 );
// //               }
// //             },
// //             child: Text("Show Map"),
// //           )
// //         ],
// //       ),
// //     );
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: Text('File Upload & Map')),
// //       body: Padding(
// //         padding: const EdgeInsets.all(20),
// //         child: Column(
// //           mainAxisAlignment: MainAxisAlignment.center,
// //           children: [
// //             // File Upload Section
// //             Text(
// //               'Upload CSV, PDF, or Excel file',
// //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //               textAlign: TextAlign.center,
// //             ),
// //             SizedBox(height: 20),
// //             ElevatedButton.icon(
// //               onPressed: _pickFile,
// //               icon: Icon(Icons.upload_file),
// //               label: Text('Choose File'),
// //               style: ElevatedButton.styleFrom(
// //                   padding: EdgeInsets.symmetric(horizontal: 25, vertical: 15)),
// //             ),
// //             SizedBox(height: 10),
// //             Text(
// //               _fileName ?? 'No file selected',
// //               style: TextStyle(fontSize: 16),
// //             ),
// //             SizedBox(height: 50),

// //             // HEI Button Section
// //             ElevatedButton(
// //               onPressed: _showLatLngDialog,
// //               child: Text('HEI'),
// //               style: ElevatedButton.styleFrom(
// //                   padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20)),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // Map Screen
// // class MapScreen extends StatelessWidget {
// //   final double lat;
// //   final double lng;

// //   MapScreen({required this.lat, required this.lng});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: Text("Map")),
// //       body: FlutterMap(
// //         options: MapOptions(
// //           center: LatLng(lat, lng),
// //           zoom: 13.0,
// //         ),
// //         children: [
// //           // English-only map tiles
// //           TileLayer(
// //             urlTemplate:
// //                 "https://cartodb-basemaps-a.global.ssl.fastly.net/light_all/{z}/{x}/{y}{r}.png",
// //             subdomains: ['a', 'b', 'c', 'd'],
// //           ),
// //           MarkerLayer(
// //             markers: [
// //               Marker(
// //                 point: LatLng(lat, lng),
// //                 width: 50,
// //                 height: 50,
// //                 child: Icon(
// //                   Icons.location_pin,
// //                   color: Colors.red,
// //                   size: 40,
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
// // import 'dart:io';
// // import 'package:flutter/material.dart';
// // import 'package:file_picker/file_picker.dart';
// // import 'package:fluttertoast/fluttertoast.dart';
// // import 'package:flutter_map/flutter_map.dart';
// // import 'package:latlong2/latlong.dart';
// // import 'package:syncfusion_flutter_pdf/pdf.dart';

// // void main() {
// //   runApp(MyApp());
// // }

// // class MyApp extends StatelessWidget {
// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       title: 'Water Quality Checker',
// //       theme: ThemeData(primarySwatch: Colors.blue),
// //       home: HomeScreen(),
// //     );
// //   }
// // }

// // class HomeScreen extends StatefulWidget {
// //   @override
// //   _HomeScreenState createState() => _HomeScreenState();
// // }

// // class _HomeScreenState extends State<HomeScreen> {
// //   String? _fileName;
// //   Map<String, double> mineralValues = {};
// //   String feedback = "";

// //   // Pick file
// //   Future<void> _pickFile() async {
// //     FilePickerResult? result = await FilePicker.platform.pickFiles(
// //       type: FileType.custom,
// //       allowedExtensions: ['pdf', 'csv', 'xlsx'],
// //     );

// //     if (result != null) {
// //       setState(() {
// //         _fileName = result.files.single.name;
// //         feedback = "";
// //         mineralValues.clear();
// //       });

// //       Fluttertoast.showToast(
// //           msg: "Selected: $_fileName",
// //           toastLength: Toast.LENGTH_SHORT,
// //           gravity: ToastGravity.BOTTOM);

// //       if (_fileName!.endsWith('.pdf')) {
// //         _parsePdf(result.files.single.path!);
// //       }
// //     } else {
// //       Fluttertoast.showToast(
// //           msg: "No file selected",
// //           toastLength: Toast.LENGTH_SHORT,
// //           gravity: ToastGravity.BOTTOM);
// //     }
// //   }

// //   // Parse PDF using Syncfusion
// //   // Future<void> _parsePdf(String path) async {
// //   //   final bytes = File(path).readAsBytesSync();
// //   //   final document = PdfDocument(inputBytes: bytes);
// //   //   String text = '';
// //   //   for (int i = 0; i < document.pages.count; i++) {
// //   //     text += document.pages[i].extractText();
// //   //   }
// //   //   document.dispose();

// //   //   final minerals = [
// //   //     'Calcium',
// //   //     'Magnesium',
// //   //     'Sodium',
// //   //     'Potassium',
// //   //     'Fluoride',
// //   //     'Iron'
// //   //   ];
// //   //   for (var mineral in minerals) {
// //   //     RegExp regex = RegExp(r'$mineral[:\s]*([\d.]+)', caseSensitive: false);
// //   //     var match = regex.firstMatch(text);
// //   //     if (match != null) {
// //   //       mineralValues[mineral] = double.tryParse(match.group(1)!) ?? 0;
// //   //     }
// //   //   }

// //   //   _analyzeWater();
// //   // }

// // Future<void> _parsePdf(String path) async {
// //   final bytes = File(path).readAsBytesSync();
// //   final document = PdfDocument(inputBytes: bytes);

// //   // Extract all text using PdfTextExtractor(document)
// //   String text = PdfTextExtractor(document).extractText();

// //   document.dispose();

// //   // Parse mineral values
// //   final minerals = ['Calcium', 'Magnesium', 'Sodium', 'Potassium', 'Fluoride', 'Iron'];
// //   mineralValues.clear();

// //   for (var mineral in minerals) {
// //     RegExp regex = RegExp('$mineral[:\\s]*([\\d.]+)', caseSensitive: false);
// //     var match = regex.firstMatch(text);
// //     if (match != null) {
// //       mineralValues[mineral] = double.tryParse(match.group(1)!) ?? 0;
// //     }
// //   }

// //   _analyzeWater();
// // }
// //   // Analyze water quality
// //   void _analyzeWater() {
// //     if (mineralValues.isEmpty) {
// //       setState(() {
// //         feedback = "Could not detect mineral values ❌";
// //       });
// //       return;
// //     }

// //     String result = "Water Analysis:\n";
// //     bool safe = true;

// //     mineralValues.forEach((key, value) {
// //       result += "$key: $value mg/L\n";
// //       // Simple safety ranges
// //       if ((key == 'Fluoride' && value > 1.5) ||
// //           (key == 'Iron' && value > 0.3) ||
// //           (key == 'Calcium' && value > 200)) {
// //         safe = false;
// //       }
// //     });

// //     result += safe ? "\n✅ Safe to drink! 🥤" : "\n⚠️ Not safe to drink! 🚫";

// //     setState(() {
// //       feedback = result;
// //     });
// //   }

// //   // Latitude & Longitude input
// //   void _showLatLngDialog() {
// //     double? latitude;
// //     double? longitude;

// //     showDialog(
// //       context: context,
// //       builder: (context) => AlertDialog(
// //         title: Text("Enter Latitude & Longitude"),
// //         content: Column(
// //           mainAxisSize: MainAxisSize.min,
// //           children: [
// //             TextField(
// //               keyboardType:
// //                   TextInputType.numberWithOptions(decimal: true, signed: true),
// //               decoration: InputDecoration(labelText: "Latitude"),
// //               onChanged: (val) => latitude = double.tryParse(val),
// //             ),
// //             TextField(
// //               keyboardType:
// //                   TextInputType.numberWithOptions(decimal: true, signed: true),
// //               decoration: InputDecoration(labelText: "Longitude"),
// //               onChanged: (val) => longitude = double.tryParse(val),
// //             ),
// //           ],
// //         ),
// //         actions: [
// //           TextButton(
// //             onPressed: () {
// //               if (latitude != null && longitude != null) {
// //                 Navigator.pop(context);
// //                 Navigator.push(
// //                   context,
// //                   MaterialPageRoute(
// //                     builder: (context) =>
// //                         MapScreen(lat: latitude!, lng: longitude!),
// //                   ),
// //                 );
// //               } else {
// //                 Fluttertoast.showToast(
// //                   msg: "Please enter valid numbers",
// //                   toastLength: Toast.LENGTH_SHORT,
// //                   gravity: ToastGravity.BOTTOM,
// //                 );
// //               }
// //             },
// //             child: Text("Show Map"),
// //           )
// //         ],
// //       ),
// //     );
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: Text('Water Quality Checker')),
// //       body: Padding(
// //         padding: const EdgeInsets.all(20),
// //         child: SingleChildScrollView(
// //           child: Column(
// //             children: [
// //               Text(
// //                 'Upload PDF report with mineral content',
// //                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //                 textAlign: TextAlign.center,
// //               ),
// //               SizedBox(height: 20),
// //               ElevatedButton.icon(
// //                 onPressed: _pickFile,
// //                 icon: Icon(Icons.upload_file),
// //                 label: Text('Choose File'),
// //                 style: ElevatedButton.styleFrom(
// //                     padding:
// //                         EdgeInsets.symmetric(horizontal: 25, vertical: 15)),
// //               ),
// //               SizedBox(height: 10),
// //               Text(_fileName ?? 'No file selected',
// //                   style: TextStyle(fontSize: 16)),
// //               SizedBox(height: 20),
// //               if (feedback.isNotEmpty)
// //                 Container(
// //                   padding: EdgeInsets.all(15),
// //                   decoration: BoxDecoration(
// //                       color: Colors.blue[50],
// //                       borderRadius: BorderRadius.circular(10)),
// //                   child: Text(
// //                     feedback,
// //                     style: TextStyle(fontSize: 16),
// //                   ),
// //                 ),
// //               SizedBox(height: 40),
// //               ElevatedButton(
// //                 onPressed: _showLatLngDialog,
// //                 child: Text('Show Map'),
// //                 style: ElevatedButton.styleFrom(
// //                     padding:
// //                         EdgeInsets.symmetric(horizontal: 40, vertical: 20)),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // Map Screen
// // class MapScreen extends StatelessWidget {
// //   final double lat;
// //   final double lng;

// //   MapScreen({required this.lat, required this.lng});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: Text("Map")),
// //       body: FlutterMap(
// //         options: MapOptions(center: LatLng(lat, lng), zoom: 13.0),
// //         children: [
// //           TileLayer(
// //             urlTemplate:
// //                 "https://cartodb-basemaps-a.global.ssl.fastly.net/light_all/{z}/{x}/{y}{r}.png",
// //             subdomains: ['a', 'b', 'c', 'd'],
// //           ),
// //           MarkerLayer(
// //             markers: [
// //               Marker(
// //                 point: LatLng(lat, lng),
// //                 width: 50,
// //                 height: 50,
// //                 child: Icon(Icons.location_pin, color: Colors.red, size: 40),
// //               ),
// //             ],
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:syncfusion_flutter_pdf/pdf.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Water Quality Checker',
//       theme: ThemeData(primarySwatch: Colors.blue),
//       home: HomeScreen(),
//     );
//   }
// }

// class HomeScreen extends StatefulWidget {
//   @override
//   _HomeScreenState createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   String? _fileName;
//   Map<String, double> mineralValues = {};
//   String feedback = "";

//  Future<void> _pickFile() async {
//   FilePickerResult? result = await FilePicker.platform.pickFiles(
//     type: FileType.custom,
//     allowedExtensions: ['pdf', 'csv', 'xlsx'],
//     withData: true, // important for web
//   );

//   if (result != null) {
//     PlatformFile file = result.files.single;

//     setState(() {
//       _fileName = file.name;
//       feedback = "";
//       mineralValues.clear();
//     });

//     Fluttertoast.showToast(
//         msg: "Selected: $_fileName",
//         toastLength: Toast.LENGTH_SHORT,
//         gravity: ToastGravity.BOTTOM);

//     if (_fileName!.endsWith('.pdf')) {
//       await _parsePdfFile(file);
//     } else {
//       Fluttertoast.showToast(
//           msg: "Only PDF parsing is supported",
//           toastLength: Toast.LENGTH_SHORT,
//           gravity: ToastGravity.BOTTOM);
//     }
//   } else {
//     Fluttertoast.showToast(
//         msg: "No file selected",
//         toastLength: Toast.LENGTH_SHORT,
//         gravity: ToastGravity.BOTTOM);
//   }
// }

// // Parse PDF (works on web & mobile)
// Future<void> _parsePdfFile(PlatformFile file) async {
//   Uint8List? bytes = file.bytes;

//   if (bytes == null) {
//     Fluttertoast.showToast(
//         msg: "Cannot read PDF bytes",
//         toastLength: Toast.LENGTH_SHORT,
//         gravity: ToastGravity.BOTTOM);
//     return;
//   }

//   final document = PdfDocument(inputBytes: bytes);

//   String text = PdfTextExtractor(document).extractText();
//   document.dispose();

//   final minerals = [
//     'Calcium',
//     'Magnesium',
//     'Sodium',
//     'Potassium',
//     'Fluoride',
//     'Iron'
//   ];

//   mineralValues.clear();

//   for (var mineral in minerals) {
//     RegExp regex = RegExp('$mineral[:\\s]*([\\d.]+)', caseSensitive: false);
//     var match = regex.firstMatch(text);
//     if (match != null) {
//       mineralValues[mineral] = double.tryParse(match.group(1)!) ?? 0;
//     }
//   }

//   _analyzeWater(); // feedback calculation
// }


//   // Analyze water quality
//   void _analyzeWater() {
//     if (mineralValues.isEmpty) {
//       setState(() {
//         feedback = "Could not detect mineral values ❌";
//       });
//       return;
//     }

//     String result = "Water Analysis:\n";
//     bool safe = true;

//     mineralValues.forEach((key, value) {
//       result += "$key: $value mg/L\n";
//       if ((key == 'Fluoride' && value > 1.5) ||
//           (key == 'Iron' && value > 0.3) ||
//           (key == 'Calcium' && value > 200)) {
//         safe = false;
//       }
//     });

//     result += safe ? "\n✅ Safe to drink! 🥤" : "\n⚠️ Not safe to drink! 🚫";

//     setState(() {
//       feedback = result;
//     });
//   }

//   // Latitude & Longitude input
//   void _showLatLngDialog() {
//     double? latitude;
//     double? longitude;

//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text("Enter Latitude & Longitude"),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             TextField(
//               keyboardType:
//                   TextInputType.numberWithOptions(decimal: true, signed: true),
//               decoration: InputDecoration(labelText: "Latitude"),
//               onChanged: (val) => latitude = double.tryParse(val),
//             ),
//             TextField(
//               keyboardType:
//                   TextInputType.numberWithOptions(decimal: true, signed: true),
//               decoration: InputDecoration(labelText: "Longitude"),
//               onChanged: (val) => longitude = double.tryParse(val),
//             ),
//           ],
//         ),
//         actions: [
//           TextButton(
//             onPressed: () {
//               if (latitude != null && longitude != null) {
//                 Navigator.pop(context);
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) =>
//                         MapScreen(lat: latitude!, lng: longitude!),
//                   ),
//                 );
//               } else {
//                 Fluttertoast.showToast(
//                   msg: "Please enter valid numbers",
//                   toastLength: Toast.LENGTH_SHORT,
//                   gravity: ToastGravity.BOTTOM,
//                 );
//               }
//             },
//             child: Text("Show Map"),
//           )
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Water Quality Checker')),
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               Text(
//                 'Upload PDF report with mineral content',
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 textAlign: TextAlign.center,
//               ),
//               SizedBox(height: 20),
//               ElevatedButton.icon(
//                 onPressed: _pickFile,
//                 icon: Icon(Icons.upload_file),
//                 label: Text('Choose File'),
//                 style: ElevatedButton.styleFrom(
//                     padding:
//                         EdgeInsets.symmetric(horizontal: 25, vertical: 15)),
//               ),
//               SizedBox(height: 10),
//               Text(_fileName ?? 'No file selected',
//                   style: TextStyle(fontSize: 16)),
//               SizedBox(height: 20),
//               if (feedback.isNotEmpty)
//                 Container(
//                   padding: EdgeInsets.all(15),
//                   decoration: BoxDecoration(
//                       color: Colors.blue[50],
//                       borderRadius: BorderRadius.circular(10)),
//                   child: Text(
//                     feedback,
//                     style: TextStyle(fontSize: 16),
//                   ),
//                 ),
//               SizedBox(height: 40),
//               ElevatedButton(
//                 onPressed: _showLatLngDialog,
//                 child: Text('Show Map'),
//                 style: ElevatedButton.styleFrom(
//                     padding:
//                         EdgeInsets.symmetric(horizontal: 40, vertical: 20)),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // Map Screen
// class MapScreen extends StatelessWidget {
//   final double lat;
//   final double lng;

//   MapScreen({required this.lat, required this.lng});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Map")),
//       body: FlutterMap(
//         options: MapOptions(center: LatLng(lat, lng), zoom: 13.0),
//         children: [
//           TileLayer(
//             urlTemplate:
//                 "https://cartodb-basemaps-a.global.ssl.fastly.net/light_all/{z}/{x}/{y}{r}.png",
//             subdomains: ['a', 'b', 'c', 'd'],
//           ),
//           MarkerLayer(
//             markers: [
//               Marker(
//                 point: LatLng(lat, lng),
//                 width: 50,
//                 height: 50,
//                 child: Icon(Icons.location_pin, color: Colors.red, size: 40),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/welcome_screen.dart';
import 'screens/result_screen.dart';
import 'models/data_model.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DataModel()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HPI & HEI App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: WelcomeScreen(),
      routes: {
        '/result': (_) => ResultScreen(),
      },
    );
  }
}
hey hii
