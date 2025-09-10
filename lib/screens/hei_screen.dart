// import 'package:flutter/material.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:provider/provider.dart';
// import '../models/data_model.dart';

// class HEIScreen extends StatefulWidget {
//   @override
//   _HEIScreenState createState() => _HEIScreenState();
// }

// class _HEIScreenState extends State<HEIScreen> {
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

//   void calculateHEI() {
//     if (latitude == null || longitude == null) {
//       Fluttertoast.showToast(msg: 'Please enter valid coordinates');
//       return;
//     }

//     // Fake calculation
//     double value = (latitude ?? 0) * 0.5 + (longitude ?? 0) * 0.5;

//     Provider.of<DataModel>(context, listen: false).setHEI(value);
//     Fluttertoast.showToast(msg: 'HEI calculated: $value');

//     Navigator.pushNamed(context, '/result');
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('HEI')),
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
//                         // Marker(
//                         //   point: LatLng(latitude!, longitude!),
//                         //   width: 50,
//                         //   height: 50,
//                         //   builder: (ctx) => Icon(
//                         //     Icons.location_on,
//                         //     color: Colors.red,
//                         //     size: 40,
//                         //   ),
//                         //),
//                         Marker(
//   point: LatLng(latitude!, longitude!),
//   width: 50,
//   height: 50,
//   child: Icon(Icons.location_on, color: Colors.red, size: 40),
// )

//                       ],
//                     ),
//                 ],
//               ),
//             ),
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: calculateHEI,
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

class HEIScreen extends StatefulWidget {
  @override
  _HEIScreenState createState() => _HEIScreenState();
}

class _HEIScreenState extends State<HEIScreen> {
  PlatformFile? pickedFile;
  double? latitude;
  double? longitude;
  bool isSubmitted = false;
  double? heiValue;

  final MapController _mapController = MapController();

  void pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'csv', 'xlsx'],
    );

    if (result != null) {
      setState(() {
        pickedFile = result.files.first;
        isSubmitted = false; // Reset feedback when new file is picked
      });
      Fluttertoast.showToast(msg: 'File selected: ${pickedFile!.name}');
    }
  }

  void submitData() {
    if (pickedFile == null) {
      Fluttertoast.showToast(msg: 'Please upload a file first!');
      return;
    }
    if (latitude == null || longitude == null) {
      Fluttertoast.showToast(msg: 'Please enter valid coordinates!');
      return;
    }

    // Fake calculation for demonstration
    double value = (latitude ?? 0) * 0.5 + (longitude ?? 0) * 0.5;
    setState(() {
      heiValue = value;
      isSubmitted = true;
    });

    Provider.of<DataModel>(context, listen: false).setHEI(value);
  }

  /// ✅ Feedback message logic
  String getFeedbackMessage(double value) {
    if (value >= 70) {
      return "The water quality is excellent. ✅ It is safe for drinking, cooking, and all household purposes.";
    } else if (value >= 40) {
      return "The water is not suitable for drinking. ❌ However, it can be used safely for washing clothes, cleaning, and bathing.";
    } else {
      return "The water quality is very poor. ⚠️ It is not suitable for drinking, cooking, or bathing. Use only for non-contact purposes (like gardening or cleaning floors).";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('HEI')),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            ElevatedButton.icon(
              onPressed: pickFile,
              icon: Icon(Icons.upload_file),
              label: Text(pickedFile == null ? 'Upload File' : pickedFile!.name),
            ),
            SizedBox(height: 20),
            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Latitude',
                border: OutlineInputBorder(),
              ),
              onChanged: (val) => setState(() => latitude = double.tryParse(val)),
            ),
            SizedBox(height: 10),
            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Longitude',
                border: OutlineInputBorder(),
              ),
              onChanged: (val) => setState(() => longitude = double.tryParse(val)),
            ),
            SizedBox(height: 20),
            Expanded(
              child: FlutterMap(
                mapController: _mapController,
                options: MapOptions(
                  center: LatLng(latitude ?? 0, longitude ?? 0),
                  zoom: 5.0,
                ),
                children: [
                  TileLayer(
                    urlTemplate: "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                    subdomains: ['a', 'b', 'c'],
                  ),
                  if (latitude != null && longitude != null)
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: LatLng(latitude!, longitude!),
                          width: 50,
                          height: 50,
                          child: Icon(Icons.location_on, color: Colors.red, size: 40),
                        )
                      ],
                    ),
                ],
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: submitData,
              icon: Icon(Icons.check_circle),
              label: Text('Submit'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 20),

            // ✅ Feedback Card
            if (isSubmitted && heiValue != null)
              Card(
                color: heiValue! >= 70
                    ? Colors.teal.shade50
                    : (heiValue! >= 40 ? Colors.orange.shade50 : Colors.red.shade50),
                elevation: 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Text(
                        'HEI Result',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: heiValue! >= 70
                              ? Colors.teal
                              : (heiValue! >= 40 ? Colors.orange : Colors.red),
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Your HEI value is: ${heiValue!.toStringAsFixed(2)}',
                        style: TextStyle(fontSize: 18),
                      ),
                      SizedBox(height: 15),
                      Text(
                        getFeedbackMessage(heiValue!),
                        style: TextStyle(
                          fontSize: 16,
                          height: 1.4,
                          color: heiValue! >= 70
                              ? Colors.teal.shade700
                              : (heiValue! >= 40 ? Colors.orange.shade700 : Colors.red.shade700),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
