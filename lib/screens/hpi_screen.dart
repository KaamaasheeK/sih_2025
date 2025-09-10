// import 'package:flutter/material.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:provider/provider.dart';
// import '../models/data_model.dart';

// class HPIScreen extends StatefulWidget {
//   @override
//   _HPIScreenState createState() => _HPIScreenState();
// }

// class _HPIScreenState extends State<HPIScreen> {
//   PlatformFile? pickedFile;
//   double? latitude;
//   double? longitude;
//   final MapController _mapController = MapController();

//   void pickFile() async {
//     FilePickerResult? result = await FilePicker.platform.pickFiles(
//       type: FileType.custom,
//       allowedExtensions: ['pdf', 'csv', 'xlsx'],
//     );

//     if (result != null) {
//       setState(() {
//         pickedFile = result.files.first;
//       });
//       Fluttertoast.showToast(msg: 'File selected: ${pickedFile!.name}');
//     }
//   }

//   void calculateHPI() {
//     if (latitude == null || longitude == null) {
//       Fluttertoast.showToast(msg: 'Please enter valid coordinates');
//       return;
//     }

//     // Fake calculation
//     double value = (latitude ?? 0) * 0.7 + (longitude ?? 0) * 0.3;

//     Provider.of<DataModel>(context, listen: false).setHPI(value);
//     Fluttertoast.showToast(msg: 'HPI calculated: $value');

//     Navigator.pushNamed(context, '/result');
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('HPI')),
//       body: Padding(
//         padding: EdgeInsets.all(20),
//         child: Column(
//           children: [
//             ElevatedButton(
//               onPressed: pickFile,
//               child: Text(pickedFile == null ? 'Upload File' : pickedFile!.name),
//             ),
//             SizedBox(height: 20),
//             TextField(
//               keyboardType: TextInputType.number,
//               decoration: InputDecoration(labelText: 'Latitude'),
//               onChanged: (val) => setState(() => latitude = double.tryParse(val)),
//             ),
//             TextField(
//               keyboardType: TextInputType.number,
//               decoration: InputDecoration(labelText: 'Longitude'),
//               onChanged: (val) => setState(() => longitude = double.tryParse(val)),
//             ),
//             SizedBox(height: 20),
//             Expanded(
//               child: FlutterMap(
//                 mapController: _mapController,
//                 options: MapOptions(
//                   center: LatLng(latitude ?? 0, longitude ?? 0),
//                   zoom: 5.0,
//                 ),
//                 children: [
//                   TileLayer(
//                     urlTemplate: "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
//                     subdomains: ['a', 'b', 'c'],
//                   ),
//                   if (latitude != null && longitude != null)
//                     MarkerLayer(
//                       markers: [
//                         Marker(
//                           point: LatLng(latitude!, longitude!),
//                           width: 50,
//                           height: 50,
//                           child: Icon(
//                             Icons.location_on,
//                             color: Colors.blue,
//                             size: 40,
//                           ),
//                         ),
//                       ],
//                     ),
//                 ],
//               ),
//             ),
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: calculateHPI,
//               child: Text('Calculate & Show Result'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import '../models/data_model.dart';

class HPIScreen extends StatefulWidget {
  @override
  _HPIScreenState createState() => _HPIScreenState();
}

class _HPIScreenState extends State<HPIScreen> {
  PlatformFile? pickedFile;
  double? latitude;
  double? longitude;
  final MapController _mapController = MapController();

  String feedback = "";

  // Simulate file processing and HPI calculation
  void processFile() async {
    if (pickedFile == null) return;

    // Here, you would parse CSV/XLSX/PDF and calculate HPI
    // For demo, we will generate a random HPI value
    double hpiValue = 50; // Replace this with real calculation

    String result = hpiValue > 50 ? "Not Drinkable" : "Drinkable";

    setState(() {
      feedback = result;
    });

    Provider.of<DataModel>(context, listen: false).setHPI(hpiValue);

    Fluttertoast.showToast(msg: 'HPI calculated: $hpiValue');
  }

  void pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'csv', 'xlsx'],
    );

    if (result != null) {
      setState(() {
        pickedFile = result.files.first;
      });

      Fluttertoast.showToast(msg: 'File selected: ${pickedFile!.name}');
      processFile(); // Calculate feedback immediately
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('HPI')),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            // File picker
            ElevatedButton(
              onPressed: pickFile,
              child: Text(pickedFile == null ? 'Upload File' : pickedFile!.name),
            ),
            SizedBox(height: 10),

            // Feedback widget
            if (feedback.isNotEmpty)
              Card(
                color: feedback == "Drinkable" ? Colors.green[200] : Colors.red[200],
                child: Padding(
                  padding: EdgeInsets.all(10),
                  child: Text(
                    "Water Feedback: $feedback",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            SizedBox(height: 20),

            // Latitude & Longitude input
            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: 'Latitude'),
              onChanged: (val) => setState(() => latitude = double.tryParse(val)),
            ),
            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: 'Longitude'),
              onChanged: (val) => setState(() => longitude = double.tryParse(val)),
            ),
            SizedBox(height: 20),

            // Map display
            Expanded(
              child: FlutterMap(
                mapController: _mapController,
                options: MapOptions(
                  center: LatLng(latitude ?? 0, longitude ?? 0),
                  zoom: 5.0,
                ),
                children: [
                  // TileLayer(
                  //   urlTemplate: "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                  //   subdomains: ['a', 'b', 'c'],
                  // ),
TileLayer(
  urlTemplate: "https://{s}.tile.openstreetmap.fr/osmfr/{z}/{x}/{y}.png",
  subdomains: ['a', 'b', 'c'],
),



                  if (latitude != null && longitude != null)
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: LatLng(latitude!, longitude!),
                          width: 50,
                          height: 50,
                          child: Icon(
                            Icons.location_on,
                            color: Colors.blue,
                            size: 40,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
